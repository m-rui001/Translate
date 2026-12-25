// =====================================================================
// 图 17.1 —— IS–LM 框架下均衡 E → E′ 的移动
// 原图：pipeline_typst/macro/figures/fig17_1.png（1334×536 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 536 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(20, 150, 50)

#let lm = ((535,405),(560,395),(590,380),(620,360),(650,335),(680,305),(700,280),(730,250),(760,215),(790,180),(820,140),(850,82))
#let is = ((535,102),(560,150),(590,200),(620,245),(650,285),(680,325),(720,355),(760,378),(800,393),(850,402))
#let isp = ((575,102),(600,148),(630,195),(660,238),(690,275),(720,305),(760,328),(800,348),(850,365))

#context canvas({
  draw.rect(P(0, 0), P(1334, 536), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(460, 495), P(460, 30), stroke: 0.7pt)
  draw.line(P(454, 42), P(460, 28), P(466, 42), close: true, fill: black, stroke: none)
  draw.line(P(460, 495), P(935, 495), stroke: 0.7pt)
  draw.line(P(923, 490), P(936, 495), P(923, 500), close: true, fill: black, stroke: none)
  draw.content(P(442, 35), text(size: 12pt, style: "italic")[i], anchor: "center")
  draw.content(P(925, 520), text(size: 12pt, style: "italic")[Y], anchor: "center")

  // 曲线
  draw.hobby(..lm.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.hobby(..is.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
  draw.hobby(..isp.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
  draw.content(P(862, 88), text(size: 12pt, style: "italic")[LM], anchor: "center")
  draw.content(P(862, 365), text(size: 12pt, style: "italic")[IS], anchor: "center")
  draw.content(P(862, 258), text(size: 12pt)[#text(style: "italic")[IS]′], anchor: "center")

  // 沿 IS 曲线上移的小箭头
  draw.line(P(628, 222), P(642, 206), stroke: 0.8pt)
  draw.line(P(631, 215), P(643, 204), P(636, 216), close: true, fill: black, stroke: none)
  draw.line(P(760, 340), P(778, 325), stroke: 0.8pt)
  draw.line(P(764, 335), P(779, 323), P(775, 337), close: true, fill: black, stroke: none)

  // 均衡点 E、E′
  draw.circle(P(665, 310), radius: 3.4 * u, fill: black, stroke: none)
  draw.circle(P(695, 282), radius: 3.4 * u, fill: black, stroke: none)
  draw.content(P(675, 295), text(size: 12pt, style: "italic")[E], anchor: "center")
  draw.content(P(705, 262), text(size: 12pt)[#text(style: "italic")[E]′], anchor: "center")

  // 虚线投影
  draw.line(P(460, 310), P(665, 310), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(460, 282), P(695, 282), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(665, 310), P(665, 495), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(695, 282), P(695, 495), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(442, 313), text(size: 12pt)[#text(style: "italic")[i]#super[#text("*")]], anchor: "center")
  draw.content(P(442, 285), text(size: 12pt)[#text(style: "italic")[i]#super[#text("*")′]], anchor: "center")
  draw.content(P(665, 520), text(size: 12pt)[#text(style: "italic")[Y]#super[#text("*")]], anchor: "center")
  draw.content(P(697, 520), text(size: 12pt)[#text(style: "italic")[Y]#super[#text("*")′]], anchor: "center")
})
