// 图 3.48 基于互信息（MI）的公平分类器架构
#set page(width: 15.99cm, height: 5.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1227
#let Hpx = 447
#let u = 15.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 分类器梯形
  poly(((120, 18), (458, 55), (458, 300), (120, 330)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(290, 145, [分类器], size: 18pt)
  lbl(290, 205, [$w$], size: 18pt)
  lbl(20, 120, [$x$], size: 19pt)
  arr(45, 120, 112, 120, color: ink, thick: 1.1pt, scale: 0.28)

  // 分类器到判别器
  arr(458, 160, 620, 160, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(535, 138, [$hat(y)$], size: 18pt)
  lbl(480, 195, [$w$], size: 16pt)

  // 判别器梯形
  poly(((635, 18), (970, 55), (970, 295), (635, 322)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(805, 140, [判别器], size: 18pt)
  lbl(805, 198, [$theta$], size: 18pt)

  // softmax 红条
  draw.rect(P(955, 92), P(972, 252), fill: red, stroke: none)

  // 判别器输出
  for (i, yy) in ((0, 110), (1, 175), (2, 245)) {
    arr(972, yy, 1005, yy, color: ink, thick: 0.9pt, scale: 0.22)
  }
  lbl(1025, 110, [$D_theta (hat(y)^((i)), 1)$], size: 16pt, anchor: "west")
  lbl(1025, 175, [$D_theta (hat(y)^((i)), 2)$], size: 16pt, anchor: "west")
  lbl(1070, 235, [$dots.v$], size: 15pt, anchor: "west")
  lbl(1025, 252, [$D_theta (hat(y)^((i)), |Z|)$], size: 16pt, anchor: "west")

  // 底部训练数据
  draw.line(P(290, 350), P(290, 325), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#3b4fa0")))
  lbl(290, 390, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 17pt)
  draw.line(P(805, 345), P(805, 318), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#3b4fa0")))
  lbl(805, 385, [${z^((i))}_(i=1)^m$], size: 17pt)
})
