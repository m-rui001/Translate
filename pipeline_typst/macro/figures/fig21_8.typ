// =====================================================================
// 图 21.8 —— 连续预期修正下的 (d, π) 相图：π̇″、π̇′、π̇ 与 ḋ = 0
// 原图：pipeline_typst/macro/figures/fig21_8.png（1334×594 px）
// 点 H、G、F、K、N 与沿动态路径的箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 594 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let purple = rgb(110, 40, 140)
#let magenta = rgb(210, 30, 120)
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
#let diag-down(x, y) = {
  draw.line(P(x + 5, y - 5), P(x - 5, y + 5), stroke: 0.9pt)
  draw.line(P(x + 4, y - 4), P(x - 3, y + 4), P(x - 5, y - 1), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 594), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(370, 500), P(370, 30), stroke: 0.7pt)
  draw.line(P(364, 42), P(370, 28), P(376, 42), close: true, fill: black, stroke: none)
  draw.line(P(370, 500), P(840, 500), stroke: 0.7pt)
  draw.line(P(828, 495), P(841, 500), P(828, 505), close: true, fill: black, stroke: none)
  draw.content(P(352, 35), text(size: 13pt, style: "italic")[π], anchor: "center")
  draw.content(P(828, 525), text(size: 13pt, style: "italic")[d], anchor: "center")

  // 水平绿线（ḋ = 0）
  draw.line(P(370, 285), P(760, 285), stroke: 1pt + green)
  draw.content(P(805, 287), text(size: 13pt)[#text(style: "italic")[ḋ] = 0], anchor: "west")
  draw.content(P(348, 283), text(size: 13pt, style: "italic")[μ], anchor: "east")

  // 三条斜线：π̇′、π̇′、π̇
  draw.line(P(443, 450), P(640, 102), stroke: 1pt + red)
  draw.line(P(550, 450), P(735, 102), stroke: 1pt + purple)
  draw.line(P(650, 450), P(825, 102), stroke: 1pt + magenta)
  draw.content(P(650, 78), text(size: 13pt)[#text(style: "italic")[π̇]″ = 0], anchor: "center")
  draw.content(P(740, 78), text(size: 13pt)[#text(style: "italic")[π̇]′ = 0], anchor: "center")
  draw.content(P(825, 78), text(size: 13pt)[#text(style: "italic")[π̇] = 0], anchor: "center")

  // 绿色上升曲线
  draw.hobby(P(632, 360), P(645, 345), P(665, 320), P(690, 300), P(710, 288), P(735, 275), P(760, 258), P(785, 240), P(815, 215), stroke: 1pt + green)

  // 五个点
  draw.circle(P(535, 285), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(635, 285), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(740, 285), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(735, 102), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(738, 205), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(524, 280), text(size: 13pt, style: "italic")[H], anchor: "east")
  draw.content(P(624, 280), text(size: 13pt, style: "italic")[G], anchor: "east")
  draw.content(P(750, 298), text(size: 13pt, style: "italic")[F], anchor: "west")
  draw.content(P(745, 118), text(size: 13pt, style: "italic")[K], anchor: "west")
  draw.content(P(746, 212), text(size: 13pt, style: "italic")[N], anchor: "west")

  // 竖直虚线
  draw.line(P(535, 285), P(535, 500), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(635, 285), P(635, 500), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(737, 102), P(737, 500), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(535, 525), text(size: 13pt)[#text(style: "italic")[d̄]″], anchor: "center")
  draw.content(P(635, 525), text(size: 13pt)[#text(style: "italic")[d̄]′], anchor: "center")
  draw.content(P(738, 525), text(size: 13pt)[#text(style: "italic")[d̄]], anchor: "center")

  // 从 K 到 N 的调整
  h-arrow(736, 712, 190)
  v-arrow(712, 192, 214)
  diag-down(724, 232)
  diag-down(716, 250)
  diag-down(708, 264)
  diag-down(700, 278)
  diag-down(692, 291)
  h-arrow(668, 690, 305)
  h-arrow(700, 722, 300)

  // 其余角落调整方向
  v-arrow(600, 190, 165)
  h-arrow(600, 575, 197)
  v-arrow(605, 322, 297)
  h-arrow(605, 630, 326)
  h-arrow(630, 655, 310)
  v-arrow(630, 315, 340)
})
