// 图 20.4：U 为 X、Y 共同原因，X→M→Y 为中介链
#set page(width: 11cm, height: (11 * 256 / 454) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 454
#let H = 256
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dcirc(P(242, 42), 18 * u, [$U$])
  dbox(P(115, 190), 16 * u, 12 * u, [$X$])
  dbox(P(270, 190), 16 * u, 12 * u, [$M$])
  dbox(P(400, 190), 16 * u, 12 * u, [$Y$])
  darr(P(232, 59), P(122, 177))
  darr(P(252, 59), P(393, 177))
  darr(P(132, 190), P(253, 190))
  darr(P(287, 190), P(383, 190))
})
