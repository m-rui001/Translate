// =====================================================================
// 图 22.3 —— ḃ 的 U 形曲线与两个均衡点
// 原图：pipeline_typst/macro/figures/fig22_3.png（1334×596 px）
// 上方分式标出左侧零值点，下方分式标出右侧零值点；箭头表示动态方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 596 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)

#let curve = ((458,343),(480,355),(510,375),(540,395),(570,412),(600,421),(618,422),(640,419),(670,410),(700,398),(730,382),(760,363),(790,342),(810,322),(835,305),(860,295))

// 水平箭头
#let h-arrow(x, dir) = {
  draw.line(P(x - dir * 10, 343), P(x + dir * 6, 343), stroke: 1pt)
  draw.line(P(x + dir * 6, 338), P(x + dir * 14, 343), P(x + dir * 6, 348), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 596), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(458, 500), P(458, 35), stroke: 0.8pt)
  draw.line(P(452, 47), P(458, 33), P(464, 47), close: true, fill: black, stroke: none)
  draw.line(P(458, 343), P(935, 343), stroke: 0.8pt)
  draw.line(P(923, 338), P(936, 343), P(923, 348), close: true, fill: black, stroke: none)
  draw.content(P(440, 45), text(size: 13pt, style: "italic")[ḃ], anchor: "center")
  draw.content(P(922, 365), text(size: 13pt, style: "italic")[b], anchor: "center")

  // 红色 U 形曲线
  draw.hobby(..curve.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  // 最小值处的竖直虚线
  draw.line(P(636, 343), P(636, 422), stroke: 0.7pt, dash: (4pt, 3pt))

  // 方向箭头
  h-arrow(490, -1)
  h-arrow(526, -1)
  h-arrow(740, -1)
  h-arrow(765, -1)
  h-arrow(790, -1)
  h-arrow(828, 1)
  h-arrow(850, 1)
  h-arrow(872, 1)

  // 均衡点
  draw.circle(P(812, 343), radius: 3.6 * u, fill: black, stroke: none)

  // 上方分式：(n − ρ + γ − δ)y / [2(ρ + δ)(n + γ)]，分子/分母分行拉开
  draw.content(P(640, 252), text(size: 13pt)[(#text(style: "italic")[n] − #text(style: "italic")[ρ] + #text(style: "italic")[γ] − #text(style: "italic")[δ])#text(style: "italic")[y]], anchor: "center")
  draw.line(P(482, 278), P(798, 278), stroke: 0.7pt)
  draw.content(P(640, 304), text(size: 13pt)[2(#text(style: "italic")[ρ] + #text(style: "italic")[δ])(#text(style: "italic")[n] + #text(style: "italic")[γ])], anchor: "center")

  // 下方分式：(n − ρ + γ − δ)y / [(ρ + δ)(n + γ)]，置于右下空白区
  draw.content(P(843, 440), text(size: 13pt)[(#text(style: "italic")[n] − #text(style: "italic")[ρ] + #text(style: "italic")[γ] − #text(style: "italic")[δ])#text(style: "italic")[y]], anchor: "center")
  draw.line(P(690, 466), P(996, 466), stroke: 0.7pt)
  draw.content(P(843, 492), text(size: 13pt)[(#text(style: "italic")[ρ] + #text(style: "italic")[δ])(#text(style: "italic")[n] + #text(style: "italic")[γ])], anchor: "center")
  draw.line(P(800, 416), P(810, 354), stroke: 0.8pt)
  draw.line(P(804, 367), P(811, 351), P(818, 367), close: true, fill: black, stroke: none)
})
