// 图 20.2：X→Y、X→Z、Y→Z 的三角形图模型
#set page(width: 11cm, height: (11 * 494 / 652) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 652
#let H = 494
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dbox(P(250, 48), 18 * u, 12 * u, [$X$])
  dbox(P(540, 48), 18 * u, 12 * u, [$Y$])
  dbox(P(380, 220), 18 * u, 12 * u, [$Z$])
  darr(P(269, 48), P(521, 48))
  darr(P(250, 61), P(376, 207))
  darr(P(540, 61), P(384, 207))
})
