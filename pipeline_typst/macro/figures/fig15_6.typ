// =====================================================================
// 图 15.6 —— 通货膨胀 π 与产出缺口 x 的相图（π̇ = 0、ẋ = 0 两条零值线）
// 原图：pipeline_typst/macro/figures/fig15_6.png（1334×584 px）
// 四个角落的成对箭头表示动态调整方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 584 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(20, 150, 50)

// 水平箭头与竖直箭头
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
  draw.rect(P(0, 0), P(1334, 584), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(398, 495), P(398, 30), stroke: 0.7pt)
  draw.line(P(392, 42), P(398, 28), P(404, 42), close: true, fill: black, stroke: none)
  draw.line(P(398, 495), P(865, 495), stroke: 0.7pt)
  draw.line(P(854, 490), P(866, 495), P(854, 500), close: true, fill: black, stroke: none)
  draw.content(P(385, 35), text(size: 12pt, style: "italic")[π], anchor: "center")
  draw.content(P(865, 522), text(size: 12pt, style: "italic")[x], anchor: "center")

  // 两条零值线
  draw.line(P(398, 283), P(785, 283), stroke: 1pt + green)
  draw.line(P(398, 402), P(785, 160), stroke: 1pt + red)
  draw.content(P(383, 283), text(size: 12pt)[#text(style: "italic")[π̄] = 0], anchor: "east")
  draw.content(P(810, 285), text(size: 12pt)[#text(style: "italic")[ẋ] = 0], anchor: "west")
  draw.content(P(810, 165), text(size: 12pt)[#text(style: "italic")[π̇] = 0], anchor: "west")

  // x̄ 竖直虚线
  draw.line(P(588, 392), P(588, 495), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(588, 522), text(size: 12pt)[#text(style: "italic")[x̄]], anchor: "center")

  // 四个象限的调整方向
  // 左上：右、上
  h-arrow(515, 545, 228)
  v-arrow(550, 243, 203)
  // 右上：左、下
  h-arrow(745, 712, 237)
  v-arrow(740, 243, 265)
  // 左下：上、右
  v-arrow(445, 330, 298)
  h-arrow(448, 482, 335)
  // 右下：右、下
  h-arrow(625, 657, 385)
  v-arrow(625, 393, 405)
})
