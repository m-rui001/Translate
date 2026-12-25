// 图 20.3：含 S1,S2,S3 选择/调节变量的因果图（含 Y→X 的弧形边）
#set page(width: 11cm, height: (11 * 318 / 890) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 890
#let H = 318
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dcirc(P(35, 35), 12 * u, [$U$])
  dbox(P(35, 105), 14 * u, 10 * u, [$X$])
  dbox(P(120, 35), 15 * u, 10 * u, [$S_2$])
  dbox(P(120, 105), 15 * u, 10 * u, [$S_1$])
  dbox(P(205, 95), 11 * u, 11 * u, [$Y$])
  dbox(P(280, 95), 15 * u, 10 * u, [$S_3$])
  dbox(P(390, 125), 11 * u, 10 * u, [$B$])
  dbox(P(278, 145), 11 * u, 10 * u, [$V$])
  darr(P(106, 35), P(47, 33))
  darr(P(130, 45), P(190, 85))
  darr(P(35, 47), P(35, 96))
  darr(P(135, 105), P(194, 97))
  darr(P(216, 95), P(265, 95))
  darr(P(286, 105), P(282, 135))
  darr(P(294, 92), P(379, 121))
  darr(P(289, 146), P(379, 129))
  dcurve(P(205, 107), P(48, 112), bend: 0.14)
})
