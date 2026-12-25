// =====================================================================
// 图 5.2 —— 消费对数路径上的向下跳跃（δ↑ 与 δ↓）
// 原图：pipeline_typst/macro/figures/fig5_2.png（1334×523 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 523 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 0, 0)

#context canvas({
  draw.rect(P(0, 0), P(1334, 523), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(496, 28), P(496, 448), stroke: 0.8pt)
  draw.line(P(496, 448), P(913, 448), stroke: 0.8pt)
  draw.line(P(486, 40), P(496, 28), P(506, 40), close: true, fill: black, stroke: none)
  draw.line(P(902, 443), P(914, 448), P(902, 453), close: true, fill: black, stroke: none)
  draw.content(P(462, 30), text(size: 9pt)[ln #text(style: "italic")[c]], anchor: "center")
  draw.content(P(910, 468), text(size: 9pt, style: "italic")[t], anchor: "center")

  // 实线上升段（δ↑ 前）
  draw.line(P(496, 448), P(620, 268), stroke: 1pt + red)
  draw.line(P(623, 294), P(745, 68), stroke: 1pt + red)

  // δ↑ 处的向下跳跃（虚线）及其后的平行上升段
  draw.line(P(620, 268), P(620, 195), stroke: 0.8pt, dash: "dashed")
  draw.line(P(620, 195), P(703, 195), stroke: 0.8pt, dash: "dashed")
  draw.line(P(703, 195), P(703, 296), stroke: 0.8pt, dash: "dashed")
  draw.line(P(703, 296), P(835, 68), stroke: 1pt + red)

  // 垂直点线（标识 δ↑ 与 δ↓ 的时点）
  draw.line(P(620, 195), P(620, 448), stroke: 0.8pt, dash: (0.6pt, 2pt))
  draw.line(P(705, 195), P(705, 448), stroke: 0.8pt, dash: (0.6pt, 2pt))
  draw.content(P(620, 470), text(size: 8pt, style: "italic")[δ ↑], anchor: "center")
  draw.content(P(705, 470), text(size: 8pt, style: "italic")[δ ↓], anchor: "center")
})
