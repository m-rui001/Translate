// 图 3.47 简单再犯预测器：从 x=(x1,x2) 预测再犯分数 ŷ
#set page(width: 14cm, height: 6.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1065
#let Hpx = 467
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 输入公式
  lbl(108, 185, [$(x_1, x_2) = x$], size: 14pt)
  arr(222, 185, 355, 185, color: ink, thick: 1.2pt, scale: 0.25)

  // 预测器梯形
  poly(((372, 10), (980, 55), (980, 330), (372, 420)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(675, 160, [再犯], size: 20pt)
  lbl(675, 230, [预测器], size: 20pt)

  // 输出
  arr(980, 190, 1008, 190, color: ink, thick: 1.2pt, scale: 0.25)
  lbl(1014, 190, [$hat(y)$], size: 17pt, anchor: "west")

  // 训练数据
  draw.line(P(690, 395), P(690, 338), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(690, 435, [${(x^((i)), z^((i)), y^((i)))}_(i=1)^m$], size: 18pt)
})
