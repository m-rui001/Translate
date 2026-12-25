// =====================================================================
// 图 13.4 —— 冲击时刻（t = 0）消费与净产出的跳跃及过渡路径
// 原图：pipeline_typst/macro/figures/fig13_4.png（1334×650 px）
// 红/橙阴影区域分别表示净产出高于/低于消费的过渡区间（以半透明填充近似原图斜线阴影）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 650 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let orange = rgb(230, 100, 30)

#context canvas({
  draw.rect(P(0, 0), P(1334, 650), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(461, 497), P(461, 32), stroke: 0.7pt)
  draw.line(P(455, 43), P(461, 31), P(467, 43), close: true, fill: black, stroke: none)
  draw.line(P(461, 497), P(930, 497), stroke: 0.7pt)
  draw.line(P(919, 492), P(931, 497), P(919, 502), close: true, fill: black, stroke: none)
  draw.content(P(445, 36), text(size: 11pt, style: "italic")[c，净产出], anchor: "center")
  draw.content(P(935, 523), text(size: 11pt, style: "italic")[时间], anchor: "center")

  // 冲击前水平线
  draw.line(P(461, 215), P(555, 215), stroke: 0.8pt)

  // t = 0 竖直点线
  draw.line(P(555, 180), P(555, 497), stroke: 0.7pt, dash: (1pt, 3pt))
  draw.content(P(558, 523), text(size: 11pt)[#text(style: "italic")[t] = 0], anchor: "center")

  // 阴影区域（半透明填充）
  // 红色三角：净产出 > 消费
  draw.line(P(555, 285), P(630, 331), P(555, 331), close: true, fill: red.transparentize(70%), stroke: none)
  // 橙色区域：消费 > 净产出（过渡期）
  let upper = ((630, 331), (660, 331), (720, 331), (780, 331), (840, 331), (900, 331))
  let lower = ((630, 331), (670, 335), (720, 339), (780, 343), (840, 346), (900, 348))
  draw.line(
    ..upper.map(p => P(p.at(0), p.at(1))),
    ..lower.rev().map(p => P(p.at(0), p.at(1))),
    close: true,
    fill: orange.transparentize(65%),
    stroke: none,
  )

  // 消费路径（水平实线）
  draw.line(P(555, 331), P(905, 331), stroke: 0.8pt)

  // 净产出路径（两段虚线）
  draw.line(P(555, 285), P(630, 331), stroke: 0.8pt, dash: (3pt, 2pt))
  draw.hobby(P(630, 331), P(670, 335), P(720, 339), P(780, 343), P(840, 346), P(900, 348), stroke: 0.8pt, dash: (3pt, 2pt))

  // 文字标注
  draw.content(P(662, 252), text(size: 11pt, style: "italic")[净产出], anchor: "center")
  draw.content(P(827, 306), text(size: 11pt, style: "italic")[消费], anchor: "center")
})
