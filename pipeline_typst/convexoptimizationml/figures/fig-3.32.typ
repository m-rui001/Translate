// 图 3.32 生成建模的问题表述
#set page(width: 12.4cm, height: 6.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 803
#let Hpx = 427
#let u = 12.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 左侧输入
  lbl(40, 115, [伪造], size: 16pt, fill: red)
  lbl(105, 115, [输入], size: 16pt)
  lbl(55, 185, [${x^((i))}_(i=1)^m$], size: 17pt, anchor: "west")
  arr(155, 190, 228, 190, color: ink, thick: 1.2pt, scale: 0.28)

  // 生成模型梯形
  poly(((238, 108), (565, 55), (565, 322), (238, 352)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(400, 180, [生成], size: 18pt)
  lbl(400, 235, [模型], size: 18pt)

  // 右侧输出
  arr(570, 180, 612, 180, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(600, 115, [伪造], size: 16pt, fill: red)
  lbl(680, 115, [输出], size: 16pt)
  lbl(620, 160, [${hat(y)^((i))}_(i=1)^m$], size: 17pt, anchor: "west")

  // 底部真实数据
  lbl(325, 390, [真实数据], size: 16pt, fill: rgb("#3b4fa0"))
  lbl(500, 385, [${y^((i))}_(i=1)^m$], size: 17pt)
  draw.line(P(400, 350), P(400, 312), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
})
