// =====================================================================
// 图 9.4 —— 长方体声学材料：入射/透射热流率与温度 T_in、T_out
// 原图：pipeline_typst/understandingacoustics/figures/fig_9_4.png（796×260 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 260
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 3D 长方体（浅灰）
  draw.line(P(150, 76), P(560, 76), P(560, 188), P(150, 188), close: true, stroke: 1.0pt + ink, fill: luma(225))
  draw.line(P(150, 76), P(188, 50), P(598, 50), P(560, 76), stroke: 1.0pt + ink)
  draw.line(P(598, 50), P(598, 162), P(560, 188), stroke: 1.0pt + ink)

  // 入射热流箭头
  draw.line(P(16, 134), P(146, 134), stroke: 2.2pt + ink)
  draw.line(P(146, 134), P(122, 118), stroke: 2.2pt + ink)
  draw.line(P(146, 134), P(122, 150), stroke: 2.2pt + ink)
  draw.content(P(74, 112), text(size: 13pt)[$dot(Q)_"in"$], anchor: "center")
  draw.content(P(112, 170), text(size: 13pt)[$T_"in"$], anchor: "center")

  // 透射热流箭头
  draw.line(P(566, 134), P(704, 134), stroke: 2.2pt + ink)
  draw.line(P(704, 134), P(680, 118), stroke: 2.2pt + ink)
  draw.line(P(704, 134), P(680, 150), stroke: 2.2pt + ink)
  draw.content(P(636, 112), text(size: 13pt)[$dot(Q)_"out"$], anchor: "center")
  draw.content(P(642, 170), text(size: 13pt)[$T_"out"$], anchor: "center")
})
