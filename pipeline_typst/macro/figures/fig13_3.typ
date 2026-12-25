// =====================================================================
// 图 13.3 —— 预期变化（q̇ = 0 右移）后的均衡移动与调整路径
// 原图：pipeline_typst/macro/figures/fig13_3.png（1334×590 px）
// 黄色为 k̇ = 0；红线为原 q̇ = 0，绿线为新 (q̇ = 0)′；虚线为调整路径 ss′。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 590 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(0, 150, 40)
#let yellow = rgb(235, 180, 20)

#let tri(x, y, dx) = {
  let w = 9
  let h = 4
  draw.line(P(x - dx * w / 2, y - h), P(x + dx * w / 2, y), P(x - dx * w / 2, y + h), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 590), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(385, 497), P(385, 30), stroke: 0.7pt)
  draw.line(P(379, 41), P(385, 29), P(391, 41), close: true, fill: black, stroke: none)
  draw.line(P(385, 497), P(865, 497), stroke: 0.7pt)
  draw.line(P(854, 492), P(866, 497), P(854, 502), close: true, fill: black, stroke: none)
  draw.content(P(365, 34), text(size: 12pt, style: "italic")[q], anchor: "center")
  draw.content(P(853, 520), text(size: 12pt, style: "italic")[k], anchor: "center")

  // 三条零值线
  draw.line(P(385, 308), P(805, 308), stroke: 1pt + yellow)
  draw.line(P(415, 194), P(665, 440), stroke: 1pt + red)
  draw.line(P(560, 194), P(815, 440), stroke: 1pt + green)
  draw.content(P(745, 285), text(size: 11pt)[(#text(style: "italic")[k̇] = 0)], anchor: "center")
  draw.content(P(640, 472), text(size: 11pt)[(#text(style: "italic")[q̇] = 0)′], anchor: "center")
  draw.content(P(795, 472), text(size: 11pt)[(#text(style: "italic")[q̇] = 0)], anchor: "center")

  // 虚线调整路径与箭头
  draw.line(P(423, 265), P(742, 385), stroke: 0.7pt, dash: (4pt, 3pt))
  tri(512, 299, -1)
  tri(537, 308, -1)
  tri(562, 318, -1)
  tri(590, 329, -1)

  // 两个均衡点
  draw.circle(P(535, 308), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(680, 308), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(556, 297), text(size: 12pt)[#text(style: "italic")[E]′], anchor: "center")
  draw.content(P(703, 296), text(size: 12pt, style: "italic")[E], anchor: "center")
  draw.line(P(535, 308), P(535, 497), stroke: 0.7pt, dash: (3pt, 3pt))
  draw.line(P(680, 308), P(680, 497), stroke: 0.7pt, dash: (3pt, 3pt))
  draw.content(P(530, 520), text(size: 11pt)[#text(style: "italic")[k]#super[#text("*")]′], anchor: "center")
  draw.content(P(676, 520), text(size: 11pt)[#text(style: "italic")[k]#super[#text("*")]], anchor: "center")
  draw.content(P(672, 370), text(size: 11pt, style: "italic")[A], anchor: "center")
  draw.content(P(718, 398), text(size: 10pt)[ss′], anchor: "center")
})
