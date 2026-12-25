// =====================================================================
// 图 21.4 —— (d, π) 相图：π̇ = 0（红线）与 ḋ = 0（绿线）及鞍点路径
// 原图：pipeline_typst/macro/figures/fig21_4.png（1334×539 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 539 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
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
  draw.rect(P(0, 0), P(1334, 539), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(481, 452), P(481, 30), stroke: 0.7pt)
  draw.line(P(475, 42), P(481, 28), P(487, 42), close: true, fill: black, stroke: none)
  draw.line(P(481, 452), P(902, 452), stroke: 0.7pt)
  draw.line(P(890, 447), P(903, 452), P(890, 457), close: true, fill: black, stroke: none)
  draw.content(P(465, 35), text(size: 13pt, style: "italic")[π], anchor: "center")
  draw.content(P(898, 478), text(size: 13pt, style: "italic")[d], anchor: "center")

  // 两条零值线
  draw.line(P(568, 406), P(752, 98), stroke: 1pt + red)
  draw.line(P(481, 260), P(812, 260), stroke: 1pt + green)
  draw.content(P(800, 88), text(size: 13pt)[#text(style: "italic")[π̇] = 0], anchor: "center")
  draw.content(P(835, 262), text(size: 13pt)[#text(style: "italic")[ḋ] = 0], anchor: "west")
  draw.content(P(455, 260), text(size: 13pt, style: "italic")[μ], anchor: "east")

  // 鞍点路径（黑色斜线）与沿线上行箭头
  draw.line(P(545, 362), P(760, 158), stroke: 0.8pt)
  let dirs = ((583,329),(603,306),(620,285),(684,254),(702,234),(720,214))
  for (x, y) in dirs {
    draw.line(P(x - 8, y + 6), P(x + 5, y - 4), stroke: 0.9pt)
    draw.line(P(x - 3, y - 3), P(x + 6, y - 5), P(x + 4, y + 4), close: true, fill: black, stroke: none)
  }

  // 均衡点与 d̄
  draw.circle(P(653, 260), radius: 3.6 * u, fill: black, stroke: none)
  draw.line(P(657, 260), P(657, 452), stroke: 0.7pt, dash: (1pt, 3pt))
  draw.content(P(657, 478), text(size: 13pt)[#text(style: "italic")[d̄]], anchor: "center")

  // 四个角落的调整方向
  v-arrow(610, 208, 185)
  h-arrow(610, 585, 215)
  h-arrow(764, 792, 215)
  v-arrow(790, 218, 238)
  h-arrow(515, 543, 298)
  v-arrow(517, 305, 282)
  h-arrow(682, 712, 345)
  v-arrow(688, 350, 372)
})
