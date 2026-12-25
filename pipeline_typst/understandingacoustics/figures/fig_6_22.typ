// =====================================================================
// 图 6.22 —— 三角形膜（板）的两种基本模态：左右反对称与上下反对称
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_22.png（543×219 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 543
#let Hp = 219
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(20)
#let dash-stroke = (paint: ink, thickness: 1.1pt, dash: (6pt, 4pt))

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 左三角形：顶点 (122,6)，底边 (6,212)-(238,212)
  draw.line(P(122, 6), P(6, 212), P(238, 212), close: true, stroke: 1.4pt + ink)
  draw.line(P(122, 6), P(122, 212), stroke: dash-stroke)
  draw.content(P(78, 158), text(size: 22pt)[$-$], anchor: "center")
  draw.content(P(166, 158), text(size: 22pt)[$+$], anchor: "center")

  // 右三角形：顶点 (410,6)，底边 (292,212)-(528,212)
  draw.line(P(410, 6), P(292, 212), P(528, 212), close: true, stroke: 1.4pt + ink)
  draw.line(P(350, 118), P(470, 118), stroke: dash-stroke)
  draw.content(P(410, 86), text(size: 22pt)[$+$], anchor: "center")
  draw.content(P(410, 166), text(size: 22pt)[$-$], anchor: "center")
})
