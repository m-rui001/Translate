// 图 3.24 手写数字分类
#set page(width: 11.2cm, height: 5.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 765
#let Hpx = 392
#let u = 11.2cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 手写数字图像框
  box-rect(15, 45, 195, 185, fill: white, stroke-color: ink, thick: 2.2pt, radius: 4)
  // 手写数字 2（用粗折线近似）
  let digit = ((85, 85), (130, 62), (175, 85), (170, 125), (125, 165), (85, 205), (180, 205))
  let pp = ()
  for p in digit { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, stroke: (paint: ink, thickness: 7.5pt))

  // 分类器梯形
  poly(((320, 15), (615, 55), (615, 210), (320, 250)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(470, 125, [数字分类器], size: 17pt)

  // 输入输出
  arr(215, 130, 315, 130, color: ink, thick: 1.2pt, scale: 0.28)
  arr(615, 120, 745, 120, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(720, 105, [$2$], size: 22pt)

  // 训练集与蓝色箭头
  draw.line(P(470, 290), P(470, 255), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(470, 355, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 19pt)
})
