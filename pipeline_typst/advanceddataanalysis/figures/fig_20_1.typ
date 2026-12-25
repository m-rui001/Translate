// 图 20.1：U 为 X、Y 的共同原因，同时存在 X→Y 的直接边
#set page(width: 11cm, height: (11 * 256 / 296) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 296
#let H = 256
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dcirc(P(150, 40), 18 * u, [$U$])
  dbox(P(82, 140), 16 * u, 12 * u, [$X$])
  dbox(P(200, 140), 16 * u, 12 * u, [$Y$])
  darr(P(140, 57), P(92, 126))
  darr(P(160, 57), P(190, 126))
  darr(P(99, 140), P(183, 140))
})
