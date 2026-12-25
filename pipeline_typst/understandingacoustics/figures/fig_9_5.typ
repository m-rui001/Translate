// =====================================================================
// 图 9.5 —— 控制体内热流率 q̇_in 与 q̇_out（虚线为微元边界）
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_5.png（542×124 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 542
#let Hp = 124
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 控制体边框
  draw.rect(P(8, 6), P(538, 118), stroke: 1.0pt + ink, fill: white)
  // 两条竖直虚线
  draw.line(P(190, 6), P(190, 118), stroke: (paint: ink, thickness: 0.9pt, dash: (5pt, 4pt)))
  draw.line(P(365, 6), P(365, 118), stroke: (paint: ink, thickness: 0.9pt, dash: (5pt, 4pt)))

  // q_in 箭头（左段，向右）
  draw.line(P(214, 66), P(290, 66), stroke: 2.6pt + ink)
  draw.line(P(304, 66), P(278, 52), stroke: 2.6pt + ink)
  draw.line(P(304, 66), P(278, 80), stroke: 2.6pt + ink)
  draw.content(P(146, 64), text(size: 16pt)[$dot(q)_"in"$], anchor: "center")

  // q_out 箭头（右段，向右）
  draw.line(P(392, 66), P(454, 66), stroke: 2.6pt + ink)
  draw.line(P(470, 66), P(444, 52), stroke: 2.6pt + ink)
  draw.line(P(470, 66), P(444, 80), stroke: 2.6pt + ink)
  draw.content(P(500, 64), text(size: 16pt)[$dot(q)_"out"$], anchor: "center")
})
