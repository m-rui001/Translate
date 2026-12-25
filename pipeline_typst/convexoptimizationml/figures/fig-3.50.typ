// 图 3.50 从 x=(x1,x2) 预测再犯分数 ŷ
#set page(width: 14cm, height: 6.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1055
#let Hpx = 462
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  lbl(108, 180, [$(x_1, x_2) = x$], size: 14pt)
  arr(222, 180, 352, 180, color: ink, thick: 1.2pt, scale: 0.25)

  poly(((370, 8), (975, 52), (975, 325), (370, 415)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(670, 155, [再犯], size: 20pt)
  lbl(670, 225, [预测器], size: 20pt)

  arr(975, 185, 1002, 185, color: ink, thick: 1.2pt, scale: 0.25)
  lbl(1008, 185, [$hat(y)$], size: 17pt, anchor: "west")

  draw.line(P(690, 392), P(690, 335), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(690, 430, [${(x^((i)), z^((i)), y^((i)))}_(i=1)^m$], size: 18pt)
})
