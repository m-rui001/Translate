// 图 20.5：U 影响 X、M、Y，且 X→M₁→M→M₂→Y
#set page(width: 11cm, height: (11 * 256 / 771) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 771
#let H = 256
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dcirc(P(345, 48), 16 * u, [$U$])
  dbox(P(60, 150), 16 * u, 11 * u, [$X$])
  dbox(P(155, 150), 19 * u, 11 * u, [$M_1$])
  dbox(P(275, 150), 16 * u, 11 * u, [$M$])
  dbox(P(395, 150), 19 * u, 11 * u, [$M_2$])
  dbox(P(520, 150), 16 * u, 11 * u, [$Y$])
  darr(P(333, 62), P(70, 138))
  darr(P(345, 65), P(275, 138))
  darr(P(358, 62), P(510, 138))
  darr(P(77, 150), P(135, 150))
  darr(P(175, 150), P(258, 150))
  darr(P(292, 150), P(375, 150))
  darr(P(415, 150), P(503, 150))
})
