// 图 23.4：George Paget Thomson 的电子衍射实验（(a) 肖像，(b) 衍射斑，(c) 实验管示意图，(d) 环状衍射图）
// 原图 1458×1005 px；照片与衍射图为灰阶示意近似。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1458
#let H = 1005
#let w-cm = 15
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let g1 = rgb("#d8d8d8")
#let g2 = rgb("#b4b4b4")
#let g3 = rgb("#8c8c8c")
#let g4 = rgb("#5e5e5e")
#let g5 = rgb("#2e2e2e")

#context canvas({
  // 椭圆辅助（CeTZ 0.5.3 无 draw.ellipse；以 48 边折线逼近，坐标均为 Canvas 单位）
  let ell(c, rx, ry, fill: none, stroke: none) = {
    let pts = ()
    for k in range(0, 49) {
      let t = 2 * calc.pi * k / 48
      pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
    }
    draw.line(..pts, close: true, fill: fill, stroke: stroke)
  }
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) G. P. Thomson 肖像 ============
  let ax = 138
  let ay = 18
  let aw = 350
  let ah = 450
  draw.rect(P(ax + 8, ay + 8), P(ax + aw + 8, ay + ah + 8), fill: rgb("#e6e6e6"), stroke: none)
  draw.rect(P(ax, ay), P(ax + aw, ay + ah), fill: rgb("#222222"), stroke: 2.5pt + rgb("#444444"))
  // 背景
  draw.rect(P(ax + 6, ay + 6), P(ax + aw - 6, ay + ah - 6), fill: g1, stroke: none)
  // 肩部西装
  ell(P(ax + aw / 2, ay + ah * 1.02), aw * 0.44 * u, ah * 0.3 * u, fill: g4, stroke: none)
  // 白衬衫领
  draw.line(P(ax + aw * 0.41, ay + ah * 0.68), P(ax + aw * 0.5, ay + ah * 0.98), stroke: 26pt + g1)
  draw.line(P(ax + aw * 0.59, ay + ah * 0.68), P(ax + aw * 0.5, ay + ah * 0.98), stroke: 26pt + g1)
  draw.line(P(ax + aw * 0.5, ay + ah * 0.72), P(ax + aw * 0.52, ay + ah * 0.98), stroke: 10pt + g4)
  // 颈部
  draw.rect(P(ax + aw * 0.4, ay + ah * 0.55), P(ax + aw * 0.6, ay + ah * 0.74), fill: g3, stroke: none)
  // 头部
  ell(P(ax + aw * 0.5, ay + ah * 0.4), aw * 0.235 * u, ah * 0.255 * u, fill: g2, stroke: none)
  // 头发（侧分）
  ell(P(ax + aw * 0.5, ay + ah * 0.20), aw * 0.25 * u, ah * 0.115 * u, fill: g4, stroke: none)
  ell(P(ax + aw * 0.28, ay + ah * 0.30), aw * 0.08 * u, ah * 0.1 * u, fill: g4, stroke: none)
  // 眉眼
  draw.line(P(ax + aw * 0.36, ay + ah * 0.35), P(ax + aw * 0.45, ay + ah * 0.345), stroke: 2pt + g5)
  draw.line(P(ax + aw * 0.55, ay + ah * 0.345), P(ax + aw * 0.64, ay + ah * 0.35), stroke: 2pt + g5)
  ell(P(ax + aw * 0.41, ay + ah * 0.40), aw * 0.026 * u, ah * 0.014 * u, fill: g5, stroke: none)
  ell(P(ax + aw * 0.59, ay + ah * 0.40), aw * 0.026 * u, ah * 0.014 * u, fill: g5, stroke: none)
  // 鼻与嘴
  draw.line(P(ax + aw * 0.5, ay + ah * 0.41), P(ax + aw * 0.49, ay + ah * 0.52), stroke: 2pt + g4)
  draw.line(P(ax + aw * 0.44, ay + ah * 0.57), P(ax + aw * 0.56, ay + ah * 0.57), stroke: 2.4pt + g5)
  // 姓名
  draw.content(P(ax + aw / 2, ay + ah + 46), text(size: 15pt)[George Paget Thomson])
  draw.content(P(ax + aw / 2 + 20, ay + ah + 98), text(size: 14pt)[1892-1975])
  draw.content(P(ax + aw + 60, ay + ah + 70), text(size: 15pt)[(a)])

  // ============ (c) 实验管示意图 ============
  let cx0 = 20
  let cy0 = 600
  // 主横管（左细右粗）
  draw.line(P(cx0 + 30, cy0 + 120), P(cx0 + 110, cy0 + 120), P(cx0 + 130, cy0 + 82), P(cx0 + 620, cy0 + 82), P(cx0 + 680, cy0 + 105), P(cx0 + 680, cy0 + 140), P(cx0 + 620, cy0 + 162), P(cx0 + 130, cy0 + 162), P(cx0 + 110, cy0 + 124), P(cx0 + 30, cy0 + 124), close: true, stroke: 1.8pt + black, fill: none)
  // 左端放电管 D 与 E
  draw.rect(P(cx0 + 4, cy0 + 18), P(cx0 + 34, cy0 + 122), stroke: 1.4pt + black, fill: none)
  draw.content(P(cx0 + 38, cy0 + 58), text(size: 10pt)[D])
  draw.content(P(cx0 + 40, cy0 + 130), text(size: 10pt)[E])
  // 右端小管
  draw.rect(P(cx0 + 660, cy0 + 106), P(cx0 + 740, cy0 + 134), stroke: 1.5pt + black, fill: none)
  draw.circle(P(cx0 + 700, cy0 + 120), radius: 10 * u, fill: g4, stroke: none)
  draw.line(P(cx0 + 680, cy0 + 120), P(cx0 + 740, cy0 + 120), stroke: 2pt + black)
  // 中间样品室 C
  draw.rect(P(cx0 + 204, cy0 + 72), P(cx0 + 330, cy0 + 100), stroke: 1.4pt + black, fill: none)
  draw.rect(P(cx0 + 204, cy0 + 144), P(cx0 + 330, cy0 + 172), stroke: 1.4pt + black, fill: none)
  draw.line(P(cx0 + 230, cy0 + 100), P(cx0 + 230, cy0 + 144), stroke: 1.4pt + black)
  draw.line(P(cx0 + 260, cy0 + 100), P(cx0 + 260, cy0 + 144), stroke: 1.4pt + black)
  draw.line(P(cx0 + 290, cy0 + 100), P(cx0 + 290, cy0 + 144), stroke: 1.4pt + black)
  draw.content(P(cx0 + 190, cy0 + 150), text(size: 10pt)[C])
  draw.content(P(cx0 + 330, cy0 + 120), text(size: 10pt)[B])
  // 上方抽气通道（两竖管 -> 横管 -> TO PUMPS）
  draw.line(P(cx0 + 120, cy0 + 82), P(cx0 + 120, cy0 + 20), P(cx0 + 420, cy0 + 20), stroke: 1.6pt + black)
  draw.line(P(cx0 + 136, cy0 + 82), P(cx0 + 136, cy0 + 32), P(cx0 + 420, cy0 + 32), stroke: 1.4pt + black)
  draw.line(P(cx0 + 430, cy0 + 26), P(cx0 + 470, cy0 + 26), stroke: 1.5pt + black)
  draw.line(P(cx0 + 460, cy0 + 26), P(cx0 + 470, cy0 + 18), stroke: 1.5pt + black)
  draw.content(P(cx0 + 430, cy0 + 52), text(size: 9pt)[TO PUMPS])
  // 两竖管上的法兰
  for bx in (cx0 + 120, cx0 + 300) {
    ell(P(bx + 8, cy0 + 62), 24 * u, 5 * u, stroke: 1.2pt + black, fill: none)
  }
  // 第二竖管
  draw.line(P(cx0 + 280, cy0 + 100), P(cx0 + 280, cy0 + 20), stroke: 1.6pt + black)
  draw.line(P(cx0 + 296, cy0 + 100), P(cx0 + 296, cy0 + 32), stroke: 1.4pt + black)
  // 下方进气管 GAS INLET
  draw.line(P(cx0 + 280, cy0 + 172), P(cx0 + 280, cy0 + 232), P(cx0 + 420, cy0 + 232), stroke: 1.6pt + black)
  draw.line(P(cx0 + 296, cy0 + 172), P(cx0 + 296, cy0 + 220), P(cx0 + 420, cy0 + 220), stroke: 1.4pt + black)
  draw.content(P(cx0 + 350, cy0 + 262), text(size: 9pt)[GAS INLET])
  draw.line(P(cx0 + 430, cy0 + 252), P(cx0 + 390, cy0 + 252), stroke: 1.5pt + black)
  draw.content(P(cx0 + 470, cy0 + 70), text(size: 10pt)[A])
  draw.content(P(ax + aw / 2 + 100, cy0 + 310), text(size: 15pt)[(c)])

  // ============ (b) 右上衍射斑 ============
  let bx0 = 900
  let by0 = 36
  let bw = 420
  let bh = 400
  draw.rect(P(bx0, by0), P(bx0 + bw, by0 + bh), fill: g1, stroke: none)
  // 底噪点
  for k in range(0, 900) {
    let px = bx0 + 6 + calc.rem(k * 137 + 13, bw - 12)
    let py = by0 + 6 + calc.rem(k * 211 + 29, bh - 12)
    let v = 0.82 + 0.16 * calc.rem(k * 7, 100) / 100
    draw.circle(P(px, py), radius: 1.6 * u, fill: luma(v), stroke: none)
  }
  // 中央暗圆斑与外围亮环
  draw.circle(P(bx0 + bw / 2, by0 + bh / 2), radius: 122 * u, fill: rgb("#c0c0c0"), stroke: none)
  draw.circle(P(bx0 + bw / 2, by0 + bh / 2), radius: 100 * u, fill: rgb("#9a9a9a"), stroke: none)
  draw.circle(P(bx0 + bw / 2, by0 + bh / 2), radius: 78 * u, fill: rgb("#5a5a5a"), stroke: none)
  draw.circle(P(bx0 + bw / 2, by0 + bh / 2), radius: 58 * u, fill: rgb("#3a3a3a"), stroke: none)
  draw.content(P(bx0 + bw + 18, by0 + bh - 20), text(size: 15pt)[(b)])

  // ============ (d) 右下两幅环状衍射图 ============
  let dx = 860
  let dy = 500
  let dw = 300
  let dh = 380
  // 左图：清晰同心环
  draw.rect(P(dx, dy + 40), P(dx + dw, dy + dh), fill: g1, stroke: none)
  let lcx = dx + dw / 2
  let lcy = dy + 40 + dh / 2
  for r in (42, 62, 88, 112, 146) {
    draw.circle(P(lcx, lcy), radius: r * u, stroke: 3.4pt + rgb("#3a3a3a"), fill: none)
  }
  draw.circle(P(lcx, lcy), radius: 30 * u, fill: rgb("#555555"), stroke: none)
  // 顶点被斜切（原图多边形视场）
  draw.line(P(dx, dy + 40), P(dx + 60, dy + 4), P(dx + dw - 50, dy + 4), P(dx + dw, dy + 40), stroke: 1.0pt + rgb("#888888"))
  // 右图：较漫散的宽环
  let dx2 = dx + 330
  draw.rect(P(dx2, dy + 40), P(dx2 + dw, dy + dh), fill: g1, stroke: none)
  let rcx = dx2 + dw / 2
  let rcy = dy + 40 + dh / 2
  for r in (56, 96, 132) {
    draw.circle(P(rcx, rcy), radius: r * u, stroke: 20pt + rgb("#6e6e6e"), fill: none)
  }
  draw.circle(P(rcx, rcy), radius: 74 * u, fill: rgb("#6a6a6a"), stroke: none)
  draw.circle(P(rcx, rcy), radius: 38 * u, fill: rgb("#4a4a4a"), stroke: none)
  draw.line(P(dx2, dy + 40), P(dx2 + 50, dy + 2), P(dx2 + dw - 40, dy + 2), P(dx2 + dw, dy + 40), stroke: 1.0pt + rgb("#888888"))
  // 两图之间竖直分隔线与标注
  draw.line(P(dx + dw + 12, dy), P(dx + dw + 12, dy + dh + 50), stroke: 1.5pt + black)
  draw.content(P(dx + 2 * dw + 20, dy + dh + 20), text(size: 15pt)[(d)])
})
