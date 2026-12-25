// =====================================================================
// 图 13.2 —— 鞍点均衡 E 与调整路径（k̇ = 0、q̇ = 0 两条零值线）
// 原图：pipeline_typst/macro/figures/fig13_2.png（1334×622 px）
// 绿色水平线为 k̇ = 0，红色斜线为 q̇ = 0，虚线为稳定调整路径（ss）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 622 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(0, 150, 40)

// 沿虚线的小三角箭头（水平向右 dx=1 或向左 dx=-1）
#let tri(x, y, dx) = {
  let w = 9
  let h = 4
  draw.line(P(x - dx * w / 2, y - h), P(x + dx * w / 2, y), P(x - dx * w / 2, y + h), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 622), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(458, 497), P(458, 30), stroke: 0.7pt)
  draw.line(P(452, 41), P(458, 29), P(464, 41), close: true, fill: black, stroke: none)
  draw.line(P(458, 497), P(922, 497), stroke: 0.7pt)
  draw.line(P(911, 492), P(923, 497), P(911, 502), close: true, fill: black, stroke: none)
  draw.content(P(440, 34), text(size: 12pt, style: "italic")[q], anchor: "center")
  draw.content(P(912, 520), text(size: 12pt, style: "italic")[k], anchor: "center")

  // 两条零值线
  draw.line(P(458, 308), P(883, 308), stroke: 1pt + green)
  draw.line(P(500, 194), P(738, 440), stroke: 1pt + red)
  draw.content(P(820, 285), text(size: 11pt)[(#text(style: "italic")[k̇] = 0)], anchor: "center")
  draw.content(P(790, 458), text(size: 11pt)[(#text(style: "italic")[q̇] = 0)], anchor: "center")

  // 稳定调整路径（虚线）
  draw.line(P(497, 262), P(812, 383), stroke: 0.7pt, dash: (4pt, 3pt))
  // 左侧三个向右箭头
  tri(521, 273, 1)
  tri(544, 282, 1)
  tri(568, 291, 1)
  // 右侧三个向左箭头
  tri(651, 323, -1)
  tri(679, 334, -1)
  tri(708, 346, -1)

  // 均衡点 E 与 k*
  draw.circle(P(606, 308), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(626, 297), text(size: 12pt, style: "italic")[E], anchor: "center")
  draw.line(P(606, 308), P(606, 497), stroke: 0.7pt, dash: (3pt, 3pt))
  draw.content(P(606, 518), text(size: 11pt)[#text(style: "italic")[k]#super[#text("*")]], anchor: "center")
  draw.content(P(792, 398), text(size: 10pt)[ss], anchor: "center")
})
