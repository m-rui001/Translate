// 图 3.3 监督学习：在训练数据集帮助下设计计算机系统 f(·)
#set page(width: 11.4cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 763
#let Hpx = 483
#let u = 11.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 机器 f(·) 梯形
  poly(((172, 8), (525, 62), (525, 290), (172, 342)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(350, 134, [机器], size: 19pt)
  lbl(350, 192, [$f(dot)$], size: 20pt)

  // 输入与输出
  lbl(22, 165, [$x$], size: 21pt)
  arr(40, 165, 160, 165, color: ink, thick: 1.2pt, scale: 0.3)
  arr(525, 165, 650, 165, color: ink, thick: 1.2pt, scale: 0.3)
  lbl(675, 165, [$f(x)$], size: 21pt, anchor: "west")

  // 训练集（蓝色上箭头）
  draw.line(P(355, 302), P(355, 262), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(345, 415, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 19pt)
})
