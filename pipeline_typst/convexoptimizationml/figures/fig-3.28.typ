// 图 3.28 监督学习：从数据学习感兴趣系统的函数 f(·)
#set page(width: 11cm, height: 7.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 733
#let Hpx = 478
#let u = 11cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 机器梯形
  poly(((105, 10), (625, 55), (625, 360), (105, 405)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(365, 145, [机器], size: 18pt)
  lbl(365, 205, [$f(dot)$], size: 19pt)

  // 输入输出
  lbl(25, 185, [$x$], size: 20pt)
  arr(50, 185, 98, 185, color: ink, thick: 1.1pt, scale: 0.28)
  arr(625, 185, 675, 185, color: ink, thick: 1.1pt, scale: 0.28)
  lbl(690, 185, [$hat(y)$], size: 19pt, anchor: "west")

  // 训练数据集
  lbl(310, 450, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 18pt)
  arr(365, 415, 365, 370, color: ink, thick: 1.0pt, scale: 0.25)
})
