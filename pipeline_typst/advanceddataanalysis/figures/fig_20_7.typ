// 图 20.7：I→X、U→X、U→Y、X→Y 的图模型
#set page(width: 11cm, height: (11 * 216 / 533) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 533
#let H = 216
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dbox(P(80, 95), 15 * u, 11 * u, [$I$])
  dbox(P(250, 95), 15 * u, 11 * u, [$X$])
  dcirc(P(430, 45), 17 * u, [$U$])
  dbox(P(430, 175), 15 * u, 11 * u, [$Y$])
  darr(P(96, 95), P(233, 95))
  darr(P(420, 59), P(267, 90))
  darr(P(430, 62), P(430, 162))
  darr(P(265, 100), P(416, 168))
})
