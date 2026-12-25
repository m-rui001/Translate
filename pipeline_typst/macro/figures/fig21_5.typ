// =====================================================================
// 图 21.5 —— 预期变化后 (d, π) 相图：π̇′ = 0（红）、π̇ = 0（蓝）、ḋ = 0（绿）
// 原图：pipeline_typst/macro/figures/fig21_5.png（1334×618 px）
// 点 A、B、C 与沿稳定路径的调整箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 618 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let blue = rgb(60, 120, 200)
#let green = rgb(20, 160, 50)

#let h-arrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 0.9pt)
  let d = if x2 > x1 { 1 } else { -1 }
  draw.line(P(x2 - d * 9, y - 4), P(x2, y), P(x2 - d * 9, y + 4), close: true, fill: black, stroke: none)
}
#let v-arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: 0.9pt)
  let d = if y2 > y1 { 1 } else { -1 }
  draw.line(P(x - 4, y2 - d * 9), P(x, y2), P(x + 4, y2 - d * 9), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 618), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(448, 500), P(448, 30), stroke: 0.7pt)
  draw.line(P(442, 42), P(448, 28), P(454, 42), close: true, fill: black, stroke: none)
  draw.line(P(448, 500), P(920, 500), stroke: 0.7pt)
  draw.line(P(908, 495), P(921, 500), P(908, 505), close: true, fill: black, stroke: none)
  draw.content(P(432, 35), text(size: 13pt, style: "italic")[π], anchor: "center")
  draw.content(P(908, 525), text(size: 13pt, style: "italic")[d], anchor: "center")

  // 三条线
  draw.line(P(448, 285), P(882, 285), stroke: 1pt + green)
  draw.line(P(545, 452), P(752, 100), stroke: 1pt + red)
  draw.line(P(705, 452), P(898, 100), stroke: 1pt + blue)
  draw.content(P(425, 285), text(size: 13pt, style: "italic")[μ], anchor: "east")
  draw.content(P(905, 287), text(size: 13pt)[#text(style: "italic")[ḋ] = 0], anchor: "west")
  draw.content(P(768, 75), text(size: 13pt)[#text(style: "italic")[π̇]′ = 0], anchor: "center")
  draw.content(P(920, 88), text(size: 13pt)[#text(style: "italic")[π̇] = 0], anchor: "center")

  // 稳定路径
  draw.line(P(518, 407), P(795, 162), stroke: 0.8pt)
  let dirs = ((600,333),(607,321),(640,284),(652,271),(697,250),(722,215))
  for (x, y) in dirs {
    draw.line(P(x - 8, y + 6), P(x + 5, y - 4), stroke: 0.9pt)
    draw.line(P(x - 3, y - 3), P(x + 6, y - 5), P(x + 4, y + 4), close: true, fill: black, stroke: none)
  }

  // 三点
  draw.circle(P(640, 285), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(798, 285), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(798, 143), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(630, 262), text(size: 13pt, style: "italic")[C], anchor: "center")
  draw.content(P(808, 298), text(size: 13pt, style: "italic")[A], anchor: "center")
  draw.content(P(812, 140), text(size: 13pt, style: "italic")[B], anchor: "center")

  // 竖直虚线
  draw.line(P(636, 285), P(636, 500), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(796, 143), P(796, 500), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(636, 525), text(size: 13pt)[#text(style: "italic")[d̄]], anchor: "center")
  draw.content(P(796, 525), text(size: 13pt)[#text(style: "italic")[d̄]′], anchor: "center")

  // 四个角落的调整方向
  v-arrow(600, 222, 200)
  h-arrow(600, 575, 232)
  h-arrow(742, 768, 232)
  v-arrow(768, 235, 255)
  h-arrow(495, 522, 326)
  v-arrow(497, 335, 310)
  h-arrow(672, 702, 378)
  v-arrow(678, 382, 402)
})
