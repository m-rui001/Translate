// 图 3.55 从 x=(x1,x2) 预测再犯分数 ŷ
#set page(width: 12.6cm, height: 5.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 878
#let Hpx = 385
#let u = 12.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  lbl(105, 160, [$(x_1, x_2) = x$], size: 13.5pt)
  arr(208, 160, 295, 160, color: ink, thick: 1.2pt, scale: 0.24)

  poly(((300, 8), (800, 55), (800, 315), (300, 345)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(550, 140, [再犯], size: 19pt)
  lbl(550, 198, [预测器], size: 19pt)

  arr(800, 175, 836, 175, color: ink, thick: 1.2pt, scale: 0.25)
  lbl(839, 175, [$hat(y)$], size: 14pt, anchor: "west")

  draw.line(P(560, 315), P(560, 268), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(570, 350, [${(x^((i)), z^((i)), y^((i)))}_(i=1)^m$], size: 17pt)
})
