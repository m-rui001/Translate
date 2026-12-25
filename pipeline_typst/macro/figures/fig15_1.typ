// =====================================================================
// 图 15.1 —— 劳动市场均衡：劳动供给 L^s 与劳动需求 L^d
// 原图：pipeline_typst/macro/figures/fig15_1.png（1334×648 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 648 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(0, 150, 40)

#let ls = ((460,437),(480,428),(500,418),(520,405),(540,390),(560,373),(580,355),(593,343),(610,325),(630,303),(650,280),(670,255),(690,228),(710,200),(730,172),(750,145),(765,125))
#let ld = ((460,127),(480,140),(500,155),(520,172),(540,192),(560,212),(580,235),(600,255),(620,277),(640,300),(660,322),(680,345),(700,368),(720,390),(745,415),(765,437))

#context canvas({
  draw.rect(P(0, 0), P(1334, 648), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(390, 505), P(390, 42), stroke: 0.7pt)
  draw.line(P(384, 53), P(390, 41), P(396, 53), close: true, fill: black, stroke: none)
  draw.line(P(390, 505), P(855, 505), stroke: 0.7pt)
  draw.line(P(844, 500), P(856, 505), P(844, 510), close: true, fill: black, stroke: none)

  // 轴标（分式 w/p）
  draw.content(P(370, 42), text(size: 11pt, style: "italic")[w/p], anchor: "center")
  draw.content(P(855, 528), text(size: 12pt, style: "italic")[L], anchor: "center")

  // L^s 与 L^d
  draw.hobby(..ls.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
  draw.hobby(..ld.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.content(P(785, 127), text(size: 12pt)[#text(style: "italic")[L]#super[#text(style: "italic")[s]]], anchor: "center")
  draw.content(P(785, 437), text(size: 12pt)[#text(style: "italic")[L]#super[#text(style: "italic")[d]]], anchor: "center")

  // 均衡点 E 与虚线
  draw.circle(P(593, 343), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(602, 325), text(size: 12pt, style: "italic")[E], anchor: "center")
  draw.line(P(390, 343), P(593, 343), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(593, 343), P(593, 505), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(360, 343), text(size: 12pt)[#text(style: "italic")[w]#super[#text("*")]/#text(style: "italic")[p]], anchor: "center")
  draw.content(P(590, 528), text(size: 12pt)[#text(style: "italic")[L̄]], anchor: "center")
})
