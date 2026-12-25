// =====================================================================
// 图 13.1 —— ψ 与 k̇ 的 U 形关系：唯一零点（原点处）
// 原图：pipeline_typst/macro/figures/fig13_1.png（1334×487 px）
// 红色曲线关于纵轴对称，在横轴上仅有一个零点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 487 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)

#let curv = ((410,92),(440,155),(470,215),(500,270),(530,318),(560,358),(580,380),(600,393),(620,380),(640,358),(670,318),(700,270),(730,215),(760,155),(790,92))

#context canvas({
  draw.rect(P(0, 0), P(1334, 487), fill: white, stroke: none)

  // 坐标轴（双箭头横轴）
  draw.line(P(600, 396), P(600, 25), stroke: 0.7pt)
  draw.line(P(594, 36), P(600, 24), P(606, 36), close: true, fill: black, stroke: none)
  draw.line(P(365, 396), P(830, 396), stroke: 0.7pt)
  draw.line(P(376, 391), P(364, 396), P(376, 401), close: true, fill: black, stroke: none)
  draw.line(P(820, 391), P(832, 396), P(820, 401), close: true, fill: black, stroke: none)

  // 轴标
  draw.content(P(576, 32), text(size: 13pt, style: "italic")[ψ], anchor: "center")
  draw.content(P(830, 420), text(size: 13pt)[#text(style: "italic")[k̇]], anchor: "center")

  // 红色 U 形曲线
  draw.hobby(..curv.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
})
