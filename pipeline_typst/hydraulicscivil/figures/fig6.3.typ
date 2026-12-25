// =====================================================================
// 图 6.3 —— 带底部斜坡的二维计算网格（结构化网格）
// 原图：figures/fig6.3.png（589×225）
// 矩形区域 35×165 像素尺度网格，底部左右各一个黑色三角形斜坡（底床）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 589
#let H = 225
#let k = kit(W, H, wcm: 12.0)
#let (P, u) = (k.P, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格线（细黑）：纵向约 9.2 px、横向约 10.4 px 等距
  let x0 = 21
  let x1 = 567
  let y0 = 22
  let y1 = 198
  let x = x0
  while x <= x1 + 0.5 {
    draw.line(P(x, y0), P(x, y1), stroke: st(ink, 0.55pt))
    x += 9.2
  }
  let y = y0
  while y <= y1 + 0.5 {
    draw.line(P(x0, y), P(x1, y), stroke: st(ink, 0.55pt))
    y += 10.4
  }
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), stroke: st(ink, 1.2pt))

  // 底部左右黑色三角形斜坡（底床）
  draw.line(P(x0, 124), P(106, 198), P(x0, 198), close: true, fill: ink, stroke: st(ink, 1.2pt))
  draw.line(P(478, 198), P(x1, 138), P(x1, 198), close: true, fill: ink, stroke: st(ink, 1.2pt))
})
