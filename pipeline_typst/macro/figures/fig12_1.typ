// =====================================================================
// 图 12.1 —— 凸边际效用曲线与期望边际效用（詹森不等式）
// 原图：pipeline_typst/macro/figures/fig12_1.png（1334×605 px）
// 红色为 u′(c_{t+1})；虚线弦表示 E_t[u′(c_{t+1})]，位于 u′(E(c_{t+1})) 之上。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 605 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

#let curv = ((467,115),(482,160),(500,195),(520,227),(545,257),(575,283),(610,307),(650,330),(690,347),(735,363),(795,377))

#context canvas({
  draw.rect(P(0, 0), P(1334, 605), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(420, 497), P(420, 28), stroke: 0.7pt)
  draw.line(P(414, 39), P(420, 27), P(426, 39), close: true, fill: black, stroke: none)
  draw.line(P(420, 497), P(892, 497), stroke: 0.7pt)
  draw.line(P(882, 492), P(895, 497), P(882, 502), close: true, fill: black, stroke: none)

  // 标签
  draw.content(P(355, 32), text(size: 11pt)[#text(style: "italic")[u]′(#text(style: "italic")[c]#sub[#text(style: "italic")[t]+1])], anchor: "center")
  draw.content(P(295, 323), text(size: 11pt)[#text(style: "italic")[u]′(#text(style: "italic")[E] (#text(style: "italic")[c]#sub[#text(style: "italic")[t]+1]))], anchor: "east")
  draw.content(P(612, 523), text(size: 11pt)[#text(style: "italic")[E] (#text(style: "italic")[c]#sub[#text(style: "italic")[t]+1])], anchor: "center")
  draw.content(P(892, 520), text(size: 11pt)[#text(style: "italic")[c]#sub[#text(style: "italic")[t]+1]], anchor: "center")

  // 红色曲线
  draw.hobby(..curv.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)

  // 虚线：切线/割线与期望点投影
  draw.line(P(478, 160), P(715, 343), stroke: 0.7pt, dash: (3pt, 3pt))
  draw.line(P(420, 323), P(613, 323), stroke: 0.7pt, dash: (3pt, 3pt))
  draw.line(P(613, 255), P(613, 497), stroke: 0.7pt, dash: (3pt, 3pt))

  // E_t[u'(c_{t+1})] 标注与箭头
  draw.content(P(650, 205), text(size: 11pt)[#text(style: "italic")[E]#sub[#text(style: "italic")[t]] [#text(style: "italic")[u]′ (#text(style: "italic")[c]#sub[#text(style: "italic")[t]+1])]], anchor: "west")
  draw.line(P(640, 218), P(620, 250), stroke: 0.7pt)
  draw.line(P(617, 241), P(620, 251), P(629, 245), close: true, fill: black, stroke: none)
})
