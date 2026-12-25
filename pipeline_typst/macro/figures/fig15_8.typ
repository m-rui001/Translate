// =====================================================================
// 图 15.8 —— 预期产出目标 x̄ 上移后的 π–x 相图
// 原图：pipeline_typst/macro/figures/fig15_8.png（1334×649 px）
// 红色 π̇ = 0、绿色 ẋ = 0、黄色 ẋ′ = 0 三条线；点 A、B、C 及路径箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 649 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(20, 150, 50)
#let yellow = rgb(230, 175, 20)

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
// 右上方向小箭头
#let diag-arrow(x, y) = {
  draw.line(P(x - 8, y + 6), P(x + 5, y - 4), stroke: 0.9pt)
  draw.line(P(x - 3, y - 3), P(x + 6, y - 5), P(x + 4, y + 4), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 649), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(667, 533), P(667, 28), stroke: 0.7pt)
  draw.line(P(661, 40), P(667, 26), P(673, 40), close: true, fill: black, stroke: none)
  draw.line(P(287, 210), P(900, 210), stroke: 0.7pt)
  draw.line(P(889, 205), P(901, 210), P(889, 215), close: true, fill: black, stroke: none)
  draw.content(P(655, 32), text(size: 12pt, style: "italic")[π], anchor: "center")
  draw.content(P(900, 235), text(size: 12pt, style: "italic")[x], anchor: "center")

  // 三条零值线
  draw.line(P(335, 455), P(800, 110), stroke: 1pt + red)
  draw.line(P(428, 73), P(850, 332), stroke: 1pt + green)
  draw.line(P(355, 239), P(800, 515), stroke: 1pt + yellow)
  draw.content(P(830, 112), text(size: 12pt)[#text(style: "italic")[π̇] = 0], anchor: "west")
  draw.content(P(870, 332), text(size: 12pt)[#text(style: "italic")[ẋ] = 0], anchor: "west")
  draw.content(P(850, 517), text(size: 12pt)[#text(style: "italic")[ẋ]′ = 0], anchor: "west")

  // 虚线引导
  draw.line(P(503, 173), P(503, 500), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(503, 324), P(650, 324), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(503, 168), text(size: 12pt)[#text(style: "italic")[x̄]], anchor: "center")
  draw.content(P(503, 193), text(size: 12pt)[#text(style: "italic")[x̄′]], anchor: "center")
  draw.content(P(675, 325), text(size: 12pt)[#text(style: "italic")[π̄′]], anchor: "west")
  draw.content(P(675, 350), text(size: 12pt)[#text(style: "italic")[π̄]], anchor: "west")

  // 三个点及标注
  draw.circle(P(667, 210), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(578, 246), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(503, 324), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(680, 240), text(size: 12pt, style: "italic")[A], anchor: "center")
  draw.content(P(548, 280), text(size: 12pt, style: "italic")[B], anchor: "center")
  draw.content(P(505, 343), text(size: 12pt, style: "italic")[C], anchor: "center")

  // 沿路径 B → A 的小箭头
  diag-arrow(583, 246)
  diag-arrow(602, 234)
  diag-arrow(623, 224)
  diag-arrow(648, 213)

  // 四个角落的调整方向
  v-arrow(498, 270, 235)
  h-arrow(497, 527, 267)
  h-arrow(430, 400, 345)
  v-arrow(430, 348, 315)
  h-arrow(580, 617, 322)
  v-arrow(585, 325, 345)
  h-arrow(520, 495, 402)
  v-arrow(520, 405, 425)
})
