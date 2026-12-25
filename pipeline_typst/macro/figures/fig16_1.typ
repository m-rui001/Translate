// =====================================================================
// 图 16.1 —— 劳动力市场的价值曲线 rV_u 与均衡就业 E
// 原图：pipeline_typst/macro/figures/fig16_1.png（1334×605 px）
// 红色曲线自 A − C 递减至 −C，与零线交于均衡点；点线为渐近线与投影。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 605 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

#let curv = ((399,260),(430,265),(460,278),(490,300),(520,325),(550,355),(580,385),(610,415),(640,442),(670,462),(700,475),(740,482),(800,484),(848,484))

#context canvas({
  draw.rect(P(0, 0), P(1334, 605), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(399, 495), P(399, 30), stroke: 0.7pt)
  draw.line(P(393, 42), P(399, 28), P(405, 42), close: true, fill: black, stroke: none)
  draw.line(P(399, 405), P(878, 405), stroke: 0.7pt)
  draw.line(P(866, 400), P(879, 405), P(866, 410), close: true, fill: black, stroke: none)
  draw.content(P(378, 35), text(size: 12pt)[#text(style: "italic")[rV]#sub[#text(style: "italic")[u]]], anchor: "center")
  draw.content(P(381, 405), text(size: 12pt)[0], anchor: "center")
  draw.content(P(838, 430), text(size: 12pt)[#text(style: "italic")[L̄]], anchor: "center")
  draw.content(P(858, 430), text(size: 12pt, style: "italic")[E], anchor: "center")

  // 红色曲线
  draw.hobby(..curv.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)

  // 水平点线（A − C 与 −C）
  draw.line(P(399, 260), P(858, 260), stroke: 0.8pt, dash: (1pt, 3pt))
  draw.line(P(415, 484), P(848, 484), stroke: 0.8pt, dash: (1pt, 3pt))
  draw.content(P(352, 257), text(size: 12pt)[#text(style: "italic")[A] − #text(style: "italic")[C]], anchor: "center")
  draw.content(P(372, 487), text(size: 12pt)[−#text(style: "italic")[C]], anchor: "center")

  // 竖直点线
  draw.line(P(848, 187), P(848, 520), stroke: 0.8pt, dash: (1pt, 3pt))
})
