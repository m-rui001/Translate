// 图 22.2：在图 22.1 基础上增加 tar→肺病 的边
#set page(width: 11cm, height: (11 * 208 / 327) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 327
#let H = 208
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let oval(x, y, w, h, body, size: 9pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), radius: (h / 2) * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  oval(150, 34, 72, 26, [吸烟], size: 8.5pt)
  oval(44, 78, 56, 24, [压力], size: 8.5pt)
  oval(232, 62, 58, 34, [基因], size: 8.5pt)
  oval(276, 118, 48, 26, [焦油], size: 8.5pt)
  oval(140, 178, 96, 26, [肺病], size: 8pt)
  dcurve(P(208, 46), P(178, 32), bend: 0.25)
  darr(P(72, 78), P(120, 44))
  darr(P(186, 38), P(256, 108))
  darr(P(238, 79), P(160, 165))
  darr(P(270, 131), P(170, 168))
})
