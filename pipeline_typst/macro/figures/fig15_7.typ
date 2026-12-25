// =====================================================================
// 图 15.7 —— 预期修正下的 π–x 相图（π̇ = 0 与 ẋ = 0）
// 原图：pipeline_typst/macro/figures/fig15_7.png（1334×533 px）
// 红色 π̇ = 0 斜率为正，绿色 ẋ = 0 斜率为负，交点处 x = x̄。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 533 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(20, 150, 50)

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
  draw.rect(P(0, 0), P(1334, 533), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(480, 495), P(480, 30), stroke: 0.7pt)
  draw.line(P(474, 42), P(480, 28), P(486, 42), close: true, fill: black, stroke: none)
  draw.line(P(480, 495), P(943, 495), stroke: 0.7pt)
  draw.line(P(932, 490), P(944, 495), P(932, 500), close: true, fill: black, stroke: none)
  draw.content(P(467, 35), text(size: 12pt, style: "italic")[π], anchor: "center")
  draw.content(P(943, 522), text(size: 12pt, style: "italic")[x], anchor: "center")

  // 两条零值线
  draw.line(P(480, 402), P(850, 160), stroke: 1pt + red)
  draw.line(P(498, 142), P(850, 402), stroke: 1pt + green)
  draw.content(P(870, 165), text(size: 12pt)[#text(style: "italic")[π̇] = 0], anchor: "west")
  draw.content(P(870, 402), text(size: 12pt)[#text(style: "italic")[ẋ] = 0], anchor: "west")

  // 虚线引导
  draw.line(P(480, 275), P(695, 275), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(680, 275), P(680, 495), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(468, 275), text(size: 12pt)[#text(style: "italic")[π̄] = 0], anchor: "east")
  draw.content(P(680, 520), text(size: 12pt)[#text(style: "italic")[x̄]], anchor: "center")

  // 四个调整方向
  h-arrow(575, 543, 288)
  v-arrow(575, 290, 252)
  h-arrow(675, 707, 220)
  v-arrow(672, 222, 188)
  h-arrow(790, 822, 262)
  v-arrow(790, 268, 294)
  h-arrow(695, 660, 378)
  v-arrow(695, 388, 408)
})
