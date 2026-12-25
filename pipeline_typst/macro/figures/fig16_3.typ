// =====================================================================
// 图 16.3 —— 劳动需求 L^D、非工资曲线 NSC 与两个均衡 E、E′
// 原图：pipeline_typst/macro/figures/fig16_3.png（1334×611 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 611 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(20, 150, 50)

#let ld = ((542,83),(580,125),(620,170),(660,213),(700,255),(740,293),(780,325),(832,342))
#let nsc = ((458,495),(458,412),(500,408),(540,405),(580,400),(620,392),(660,380),(700,362),(730,340),(755,310),(775,270),(790,220),(800,170),(805,120),(808,82))

#context canvas({
  draw.rect(P(0, 0), P(1334, 611), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(457, 508), P(457, 30), stroke: 0.7pt)
  draw.line(P(451, 42), P(457, 28), P(463, 42), close: true, fill: black, stroke: none)
  draw.line(P(457, 508), P(925, 508), stroke: 0.7pt)
  draw.line(P(913, 503), P(926, 508), P(913, 513), close: true, fill: black, stroke: none)
  draw.content(P(432, 35), text(size: 12pt, style: "italic")[w], anchor: "center")
  draw.content(P(918, 528), text(size: 12pt, style: "italic")[L], anchor: "center")
  // 图中横贯的水平线
  draw.line(P(457, 401), P(922, 401), stroke: 0.7pt)

  // L^D（绿色）
  draw.line(..ld.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
  draw.content(P(530, 75), text(size: 12pt)[#text(style: "italic")[L]#super[#text(style: "italic")[D]]], anchor: "center")

  // NSC（红色）
  draw.line(P(458, 495), P(458, 412), stroke: 1pt + red)
  draw.hobby(..nsc.slice(2).map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.content(P(788, 85), text(size: 12pt, style: "italic")[NSC], anchor: "center")

  // 黑色虚线（平移后的需求曲线）
  draw.line(P(545, 125), P(827, 383), stroke: 0.7pt, dash: (4pt, 3pt))
  // 向下箭头
  draw.line(P(643, 183), P(643, 205), stroke: 0.8pt)
  draw.line(P(638, 197), P(643, 207), P(648, 197), close: true, fill: black, stroke: none)
  draw.line(P(798, 320), P(798, 348), stroke: 0.8pt)
  draw.line(P(793, 339), P(798, 349), P(803, 339), close: true, fill: black, stroke: none)

  // 两个均衡点
  draw.circle(P(765, 278), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(747, 312), radius: 3.4 * u, fill: black, stroke: none)
  draw.content(P(775, 260), text(size: 12pt, style: "italic")[E], anchor: "center")
  draw.content(P(720, 296), text(size: 12pt)[#text(style: "italic")[E]′], anchor: "center")

  // 引导点线
  draw.line(P(825, 85), P(825, 508), stroke: 0.8pt, dash: (1pt, 3pt))
  draw.line(P(457, 470), P(825, 470), stroke: 0.8pt, dash: (1pt, 3pt))
  draw.content(P(828, 528), text(size: 12pt)[#text(style: "italic")[L̄]], anchor: "center")
  draw.content(P(440, 470), text(size: 12pt)[#text(style: "italic")[ē]], anchor: "center")
})
