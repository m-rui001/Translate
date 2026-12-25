// =====================================================================
//  图 ch17_fig06 —— 基于相似度度量的视觉目标识别性能
//  (a) 两幅灰度纹理图像（矢量噪声斑块示意）；
//  (b) 识别率随目标相关分位数 ρ² 的变化（数据/模型/理想/方差曲线）；
//  (c) 归一化相似度随 ρ² 的上升关系（learning / final satisfaction）
//  原图：figures/ch17_fig06.png（685×261）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 261, wcm: 14.0)
#let (P, rect, circle, txt, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.pl, kit.u)
#set page(width: 14.0cm, height: 261 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647
#let bluec = rgb("#2f6fb0")
#let redc = rgb("#c04040")
#let greenc = rgb("#2f9a4a")

// 灰度噪声斑块
#let patch(x0, y0, w, h, nx, ny) = {
  for i in range(nx) {
    for j in range(ny) {
      let v = int(70 + 150 * rf(i * 31 + j * 57 + int(x0)))
      draw.rect(P(x0 + i * w / nx, y0 + j * h / ny), P(x0 + (i + 1) * w / nx + 0.4, y0 + (j + 1) * h / ny + 0.4), fill: rgb(v, v, v), stroke: none)
    }
  }
  rect(x0, y0, x0 + w, y0 + h, fill: none, stroke: st(ink, 0.7pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 261), fill: white, stroke: none)

  // ================= (a) 两幅纹理图 =================
  txt(4, 14, [(a)], size: 8pt)
  patch(8, 22, 56, 56, 14, 14)
  patch(8, 92, 56, 56, 14, 14)
  txt(36, 154, [测试图像], size: 5.5pt)

  // ================= (b) 识别率 vs 分位数相关 =================
  txt(110, 14, [(b)], size: 8pt)
  let bx0 = 100
  let by0 = 34
  let bw = 160
  let bh = 150
  draw.line(P(bx0, by0), P(bx0, by0 + bh), stroke: st(ink, 0.7pt))
  draw.line(P(bx0, by0 + bh), P(bx0 + bw, by0 + bh), stroke: st(ink, 0.7pt))
  for v in (0, 20, 40, 60, 80, 100) {
    let y = by0 + bh - v / 100 * bh
    draw.line(P(bx0, y), P(bx0 - 3, y), stroke: st(ink, 0.5pt))
    txt(bx0 - 4, y, [#v], size: 5.5pt, anchor: "east")
  }
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let x = bx0 + v / 1.0 * bw
    draw.line(P(x, by0 + bh), P(x, by0 + bh + 3), stroke: st(ink, 0.5pt))
    txt(x, by0 + bh + 10, [#(calc.round(v, digits: 1))], size: 5.5pt)
  }
  txt(bx0 + bw / 2, by0 + bh + 22, [与目标的斯皮尔曼相关 ρ²], size: 6pt)
  txt(bx0 - 24, by0 + bh / 2, [识别率 [%]], size: 6pt, angle: 90deg)

  // 数据点（大致趋势：开阔隆起，最终上升）
  let data = ((0.08, 22), (0.18, 44), (0.28, 58), (0.38, 65), (0.48, 62), (0.58, 60), (0.68, 56), (0.78, 50), (0.88, 42), (0.98, 28))
  let dpts = data.map(p => (bx0 + p.at(0) * bw, by0 + bh - p.at(1) / 100 * bh))
  pl(dpts, stroke: st(ink, 0.8pt))
  for p in dpts { circle(p.at(0), p.at(1), 2.2, fill: ink, stroke: none) }
  // 理论/模型曲线
  let model = ()
  for i in range(20) {
    let v = i / 19
    let y = 64 - 26 * v + 10 * calc.sin(v * 6)
    model.push((bx0 + v * bw, by0 + bh - y / 100 * bh))
  }
  pl(model, stroke: st(bluec, 0.8pt))
  // 理想线（上方缓慢下降）
  draw.line(P(bx0 + 0.02 * bw, by0 + bh - 0.84 * bh), P(bx0 + 0.98 * bw, by0 + bh - 0.66 * bh), stroke: st(greenc, 0.8pt, dash: (3pt, 2pt)))
  // 图例
  txt(bx0 + 10, by0 + 6, [数据], size: 5pt)
  txt(bx0 + 10, by0 + 16, [模型], size: 5pt, fill: bluec)
  txt(bx0 + 50, by0 + 6, [理想值], size: 5pt, fill: greenc)
  txt(bx0 + 50, by0 + 16, [方差], size: 5pt)

  // ================= (c) 归一化相似度 =================
  txt(300, 14, [(c)], size: 8pt)
  let cx0 = 300
  let cy0 = 34
  let cw = 150
  let ch = 150
  draw.line(P(cx0, cy0), P(cx0, cy0 + ch), stroke: st(ink, 0.7pt))
  draw.line(P(cx0, cy0 + ch), P(cx0 + cw, cy0 + ch), stroke: st(ink, 0.7pt))
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let y = cy0 + ch - v * ch
    draw.line(P(cx0, y), P(cx0 - 3, y), stroke: st(ink, 0.5pt))
    txt(cx0 - 4, y, [#(calc.round(v, digits: 1))], size: 5.5pt, anchor: "east")
    let x = cx0 + v * cw
    draw.line(P(x, cy0 + ch), P(x, cy0 + ch + 3), stroke: st(ink, 0.5pt))
    txt(x, cy0 + ch + 10, [#(calc.round(v, digits: 1))], size: 5.5pt)
  }
  txt(cx0 + cw / 2, cy0 + ch + 22, [与目标的斯皮尔曼相关 ρ²], size: 6pt)
  txt(cx0 - 22, cy0 + ch / 2, [归一化相似度], size: 6pt, angle: 90deg)

  // 两条上升曲线
  let c1 = ()
  let c2 = ()
  for i in range(20) {
    let v = i / 19
    c1.push((cx0 + v * cw, cy0 + ch - (0.08 + 1.05 * v) * ch))
    c2.push((cx0 + v * cw, cy0 + ch - (0.04 + 0.85 * v * v + 0.15 * v) * ch))
  }
  pl(c1, stroke: st(redc, 0.9pt))
  pl(c2, stroke: st(ink, 0.9pt))
  // 图例
  draw.line(P(cx0 + 30, cy0 + 12), P(cx0 + 50, cy0 + 12), stroke: st(redc, 0.8pt))
  txt(cx0 + 54, cy0 + 12, [学习], size: 5.5pt, anchor: "west")
  draw.line(P(cx0 + 30, cy0 + 24), P(cx0 + 50, cy0 + 24), stroke: st(ink, 0.8pt))
  txt(cx0 + 54, cy0 + 24, [最终满意度], size: 5.5pt, anchor: "west")
})