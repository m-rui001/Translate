// =====================================================================
// 图 21.6 —— (d, π) 相图：ḋ = 0 上移为 ḋ′ = 0，均衡由 E 移至 F
// 原图：pipeline_typst/macro/figures/fig21_6.png（1334×628 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 628 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let brown = rgb(150, 80, 20)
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
  draw.rect(P(0, 0), P(1334, 628), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(370, 498), P(370, 30), stroke: 0.7pt)
  draw.line(P(364, 42), P(370, 28), P(376, 42), close: true, fill: black, stroke: none)
  draw.line(P(370, 498), P(842, 498), stroke: 0.7pt)
  draw.line(P(830, 493), P(843, 498), P(830, 503), close: true, fill: black, stroke: none)
  draw.content(P(352, 35), text(size: 13pt, style: "italic")[π], anchor: "center")
  draw.content(P(830, 525), text(size: 13pt, style: "italic")[d], anchor: "center")

  // 两条绿色 ḋ 线
  draw.line(P(370, 285), P(785, 285), stroke: 1pt + green)
  draw.line(P(370, 350), P(785, 350), stroke: 1pt + green)
  draw.content(P(805, 287), text(size: 13pt)[#text(style: "italic")[ḋ]′ = 0], anchor: "west")
  draw.content(P(805, 354), text(size: 13pt)[#text(style: "italic")[ḋ] = 0], anchor: "west")
  draw.content(P(348, 283), text(size: 13pt)[#text(style: "italic")[μ̄]], anchor: "east")
  draw.content(P(348, 350), text(size: 13pt, style: "italic")[μ], anchor: "east")

  // 红色与棕色 π̇ 线
  draw.line(P(462, 450), P(670, 100), stroke: 1pt + red)
  draw.line(P(625, 450), P(810, 100), stroke: 1pt + brown)
  draw.content(P(688, 75), text(size: 13pt)[#text(style: "italic")[π̇]′ = 0], anchor: "center")
  draw.content(P(800, 75), text(size: 13pt)[#text(style: "italic")[π̇] = 0], anchor: "center")

  // 稳定路径
  draw.line(P(438, 402), P(726, 138), stroke: 0.8pt)
  let dirs = ((476,320),(484,308),(502,290),(605,273),(620,258),(652,238),(675,210))
  for (x, y) in dirs {
    draw.line(P(x - 8, y + 6), P(x + 5, y - 4), stroke: 0.9pt)
    draw.line(P(x - 3, y - 3), P(x + 6, y - 5), P(x + 4, y + 4), close: true, fill: black, stroke: none)
  }

  // 三个点 E、F、D
  draw.circle(P(677, 178), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(560, 285), radius: 3.6 * u, fill: black, stroke: none)
  draw.circle(P(677, 350), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(688, 175), text(size: 13pt, style: "italic")[E], anchor: "west")
  draw.content(P(542, 274), text(size: 13pt, style: "italic")[F], anchor: "east")
  draw.content(P(688, 370), text(size: 13pt, style: "italic")[D], anchor: "west")

  // 竖直虚线
  draw.line(P(560, 285), P(560, 498), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(677, 178), P(677, 498), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.content(P(560, 525), text(size: 13pt)[#text(style: "italic")[d̄]], anchor: "center")
  draw.content(P(677, 525), text(size: 13pt)[#text(style: "italic")[d̄]′], anchor: "center")

  // 四个角落的调整方向
  h-arrow(740, 718, 108)
  v-arrow(740, 105, 130)
  v-arrow(518, 248, 225)
  h-arrow(518, 495, 252)
  h-arrow(592, 622, 318)
  v-arrow(592, 320, 340)
  v-arrow(410, 400, 378)
  h-arrow(412, 440, 405)
})
