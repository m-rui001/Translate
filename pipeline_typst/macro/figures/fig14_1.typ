// =====================================================================
// 图 14.1 —— 劳动需求曲线 n*(w) 的弹性段与非弹性段
// 原图：pipeline_typst/macro/figures/fig14_1.png（1334×604 px）
// 红色曲线在 w 较低时为水平线（弹性段），超过临界点 d̄n* 后向上倾斜。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 604 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

#context canvas({
  draw.rect(P(0, 0), P(1334, 604), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(460, 495), P(460, 90), stroke: 0.7pt)
  draw.line(P(454, 101), P(460, 89), P(466, 101), close: true, fill: black, stroke: none)
  draw.line(P(460, 495), P(930, 495), stroke: 0.7pt)
  draw.line(P(919, 490), P(931, 495), P(919, 500), close: true, fill: black, stroke: none)
  draw.content(P(445, 42), text(size: 12pt, style: "italic")[w], anchor: "center")
  draw.content(P(930, 520), text(size: 12pt, style: "italic")[t], anchor: "center")

  // 红色劳动需求曲线：水平段 + 上升段
  draw.line(P(463, 308), P(696, 308), stroke: 1pt + red)
  draw.line(P(696, 308), P(843, 109), stroke: 1pt + red)

  // 临界点竖直虚线与标注
  draw.line(P(696, 308), P(696, 495), stroke: 0.7pt, dash: (2pt, 2pt))
  draw.content(P(690, 520), text(size: 11pt)[#text(style: "italic")[d̄n]#super[#text("*")]], anchor: "center")
  draw.content(P(858, 95), text(size: 12pt)[#text(style: "italic")[n]#super[#text("*")] (#text(style: "italic")[w])], anchor: "center")

  // 弹性段标注与箭头
  draw.content(P(790, 360), text(size: 11pt, style: "italic")[弹性区段], anchor: "center")
  draw.line(P(740, 352), P(660, 315), stroke: 0.7pt)
  draw.line(P(668, 325), P(658, 314), P(672, 312), close: true, fill: black, stroke: none)
})
