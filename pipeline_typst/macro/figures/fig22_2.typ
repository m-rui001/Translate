// =====================================================================
// 图 22.2 —— q_t 的动态：q̇_t = 0 与向 q̄ = c/r 的收敛
// 原图：pipeline_typst/macro/figures/fig22_2.png（1334×593 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 593 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)

#let h-arrow(x, dir) = {
  draw.line(P(x - dir * 10, 337), P(x + dir * 6, 337), stroke: 1pt)
  draw.line(P(x + dir * 6, 332), P(x + dir * 14, 337), P(x + dir * 6, 342), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 593), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(382, 495), P(382, 38), stroke: 0.8pt)
  draw.line(P(376, 50), P(382, 36), P(388, 50), close: true, fill: black, stroke: none)
  draw.line(P(382, 337), P(858, 337), stroke: 0.8pt)
  draw.line(P(846, 332), P(859, 337), P(846, 342), close: true, fill: black, stroke: none)
  draw.content(P(365, 45), text(size: 13pt)[#text(style: "italic")[q̇]#sub[#text(style: "italic")[t]]], anchor: "center")
  draw.content(P(845, 360), text(size: 13pt)[#text(style: "italic")[q]#sub[#text(style: "italic")[t]]], anchor: "center")

  // 红色零值线
  draw.line(P(540, 450), P(692, 199), stroke: 1pt + red)
  draw.content(P(712, 192), text(size: 13pt)[#text(style: "italic")[q̇]#sub[#text(style: "italic")[t]] = 0], anchor: "center")

  // 向左四个箭头
  for x in (482, 514, 546, 577) { h-arrow(x, -1) }
  // 向右六个箭头
  for x in (606, 632, 660, 686, 730, 750) { h-arrow(x, 1) }

  // 均衡点
  draw.circle(P(602, 337), radius: 3.6 * u, fill: black, stroke: none)

  // 斜箭头与 q̄ = c/r 标注
  draw.line(P(672, 386), P(617, 348), stroke: 0.8pt)
  draw.line(P(625, 341), P(615, 347), P(628, 351), close: true, fill: black, stroke: none)
  draw.content(P(690, 400), text(size: 13pt)[#text(style: "italic")[q̄] =], anchor: "east")
  draw.content(P(752, 400), text(size: 13pt, style: "italic")[c], anchor: "center")
  draw.line(P(734, 407), P(772, 407), stroke: 0.7pt)
  draw.content(P(752, 424), text(size: 13pt, style: "italic")[r], anchor: "center")
})
