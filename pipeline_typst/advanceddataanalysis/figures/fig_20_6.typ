// 图 20.6：I、S、X、Y、B、U 之间的因果图（含 I→B 的长弧边）
#set page(width: 11cm, height: (11 * 322 / 644) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 644
#let H = 322
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dbox(P(48, 80), 13 * u, 10 * u, [$I$])
  dbox(P(48, 145), 13 * u, 10 * u, [$X$])
  dbox(P(130, 82), 12 * u, 10 * u, [$S$])
  dbox(P(332, 118), 12 * u, 10 * u, [$Y$])
  dbox(P(470, 75), 12 * u, 10 * u, [$B$])
  dcirc(P(240, 225), 18 * u, [$U$])
  darr(P(61, 80), P(118, 80))
  darr(P(48, 92), P(48, 133))
  dcurve(P(58, 68), P(457, 67), bend: -0.16)
  darr(P(142, 84), P(323, 115))
  darr(P(61, 140), P(320, 122))
  darr(P(230, 209), P(62, 150))
  darr(P(250, 209), P(324, 131))
  darr(P(344, 110), P(457, 80))
})
