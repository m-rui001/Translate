// 图 8.11 检测性能 ROC 曲线：(a) 机遇线与操作区划分 (b) 三种特征检测器的 ROC 曲线
#set page(width: 13.5cm, height: 6.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 949
#let H = 477
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(220)

// 单幅 ROC 面板
#let rocpanel(ox, oy, size, label) = {
  // 绘图区
  draw.rect(P(ox, oy), P(ox + size, oy + size), fill: white, stroke: 0.9pt + ink)
  // 网格
  for i in range(0, 6) {
    draw.line(P(ox + i / 5 * size, oy), P(ox + i / 5 * size, oy + size), stroke: 0.35pt + gl)
    draw.line(P(ox, oy + i / 5 * size), P(ox + size, oy + i / 5 * size), stroke: 0.35pt + gl)
  }
  // 刻度数字
  for i in range(0, 6) {
    let f = i / 5
    draw.content(P(ox + f * size, oy + size + 18), anchor: "center", text(size: 11pt, fill: ink)[#f])
    draw.content(P(ox - 12, oy + size - f * size), anchor: "east", text(size: 11pt, fill: ink)[#f])
  }
  draw.content(P(ox + size / 2, oy + size + 48), anchor: "center", text(size: 13pt, fill: ink)[P(FP)])
  draw.content(P(ox - 48, oy + size / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[P(TP)]))
  draw.content(P(ox - 34, oy - 6), anchor: "west", text(size: 14pt, fill: ink)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== a) 机遇线与区域含义 =====
  let ax = 80
  let ay = 22
  let sz = 390
  rocpanel(ax, ay, sz, "a)")
  // 机遇线：左下到右上
  draw.line(P(ax, ay + sz), P(ax + sz, ay), stroke: 1.6pt + ink)
  // 保守/自由/故意错误与另一条反对角线？原图还有一条从左上到右下的分界线
  draw.line(P(ax + sz * 0.62, ay + sz * 0.38), P(ax + sz, ay), stroke: 1.6pt + ink)
  draw.content(P(ax + sz * 0.40, ay + sz * 0.62), anchor: "east", text(size: 13pt, fill: ink)[保守])
  draw.content(P(ax + sz * 0.28, ay + sz * 0.14), anchor: "center", text(size: 13pt, fill: ink)[自由])
  draw.content(P(ax + sz * 0.72, ay + sz * 0.55), anchor: "center", text(size: 13pt, fill: ink, rotate(-45deg, reflow: true)[机遇线]))
  draw.content(P(ax + sz * 0.58, ay + sz * 0.90), anchor: "center", text(size: 13pt, fill: ink)[故意错误])

  // ===== b) 三条 ROC 曲线 =====
  let bx = 530
  let by = 22
  let bs = 390
  rocpanel(bx, by, bs, "b)")
  // 三个检测器曲线（点坐标按原图趋势）
  let c1 = ((0.0, 0.05), (0.02, 0.35), (0.05, 0.60), (0.10, 0.80), (0.14, 0.85), (0.22, 0.90), (0.30, 0.93), (0.42, 0.95), (0.55, 0.97), (0.70, 0.985), (0.85, 0.995), (1.0, 1.0))
  let c2 = ((0.0, 0.02), (0.04, 0.20), (0.10, 0.45), (0.16, 0.60), (0.20, 0.80), (0.30, 0.85), (0.42, 0.89), (0.55, 0.93), (0.70, 0.97), (0.85, 0.99), (1.0, 1.0))
  let c3 = ((0.0, 0.02), (0.06, 0.18), (0.12, 0.38), (0.20, 0.56), (0.30, 0.65), (0.42, 0.76), (0.55, 0.83), (0.70, 0.90), (0.85, 0.96), (1.0, 1.0))
  let path(c) = c.map(((x, y)) => P(bx + x * bs, by + bs - y * bs))
  draw.line(..path(c1), stroke: 1.7pt + ink)
  draw.line(..path(c2), stroke: (paint: ink, thickness: 1.5pt, dash: (2pt, 3pt)))
  draw.line(..path(c3), stroke: (paint: ink, thickness: 1.6pt, dash: (10pt, 5pt)))
  // 图例
  draw.rect(P(bx + 140, by + 210), P(bx + 372, by + 300), fill: white, stroke: 0.7pt + ink)
  let leg = (("谱熵", 1.7pt + ink, none), ("带通能量", 1.5pt + ink, (2pt, 3pt)), ("波形能量", 1.6pt + ink, (10pt, 5pt)))
  for (i, (txt, stroke, dash)) in leg.enumerate() {
    let y = by + 232 + i * 26
    draw.line(P(bx + 152, y), P(bx + 212, y), stroke: if dash == none { stroke } else { (paint: ink, thickness: if i == 1 { 1.5pt } else { 1.6pt }, dash: dash) })
    draw.content(P(bx + 220, y), anchor: "west", text(size: 11pt, fill: ink)[#txt])
  }
})
