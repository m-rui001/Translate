// =====================================================================
// 图 5.3 —— 消费对数路径的调整：向下跳跃与随后的陡峭上升
// 原图：pipeline_typst/macro/figures/fig5_3.png（1334×545 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 545 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 0, 0)

#context canvas({
  draw.rect(P(0, 0), P(1334, 545), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(408, 28), P(408, 464), stroke: 0.8pt)
  draw.line(P(408, 464), P(848, 464), stroke: 0.8pt)
  draw.line(P(398, 40), P(408, 28), P(418, 40), close: true, fill: black, stroke: none)
  draw.line(P(837, 459), P(849, 464), P(837, 469), close: true, fill: black, stroke: none)
  draw.content(P(378, 30), text(size: 9pt)[ln #text(style: "italic")[c]], anchor: "center")
  draw.content(P(848, 486), text(size: 9pt, style: "italic")[t], anchor: "center")

  // 红色实线：初始上升段
  draw.line(P(408, 464), P(545, 268), stroke: 1pt + red)

  // 红色虚线：调整期的下行弧段
  draw.hobby(P(545, 200), P(547, 235), P(560, 249), P(588, 258), P(615, 264), P(633, 268), stroke: 0.8pt + red, dash: "dashed")
  draw.line(P(545, 268), P(545, 200), stroke: 0.8pt + red, dash: "dashed")

  // 红色实线：陡峭回升段
  draw.hobby(P(633, 268), P(638, 230), P(646, 180), P(656, 135), P(670, 100), P(685, 80), P(697, 66), stroke: 1pt + red)

  // 黑色虚线：两个参照路径
  draw.line(P(584, 193), P(667, 90), P(682, 65), stroke: 0.8pt, dash: "dashed")
  draw.line(P(585, 342), P(768, 64), stroke: 0.8pt, dash: "dashed")
})
