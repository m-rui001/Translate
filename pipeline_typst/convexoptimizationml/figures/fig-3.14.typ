// 图 3.14 两层 DNN 的架构
#set page(width: 12.87cm, height: 9.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 832
#let Hpx = 628
#let u = 12.8cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cLayer = rgb("#e6e6e6")

  // 梯形网络
  poly(((95, 10), (765, 50), (765, 590), (95, 600)), fill: white, stroke-color: ink, thick: 2.4pt)
  box-rect(130, 15, 85, 575, fill: cLayer, stroke-color: rgb("#9a9a9a"), thick: 1.2pt, radius: 8)
  box-rect(380, 15, 85, 575, fill: cLayer, stroke-color: rgb("#9a9a9a"), thick: 1.2pt, radius: 8)
  box-rect(640, 150, 60, 280, fill: cLayer, stroke-color: rgb("#9a9a9a"), thick: 1.2pt, radius: 8)
  lbl(172, 620, [输入层], size: 15pt)
  lbl(422, 620, [隐藏层], size: 15pt)
  lbl(670, 620, [输出层], size: 15pt)

  let in-ys = (85, 160, 260, 355, 450, 520)
  let hd-ys = (135, 220, 305, 410)
  let in-names = ([$x_1$], [$x_2$], none, none, none, [$x_n$])
  for (i, yy) in in-ys.enumerate() {
    circ(172, yy, 24, fill: white, stroke-color: ink, thick: 1.5pt)
    if in-names.at(i) != none { lbl(172, yy, in-names.at(i), size: 14pt) }
  }
  for yy in hd-ys {
    circ(422, yy, 24, fill: white, stroke-color: ink, thick: 1.5pt)
  }
  // 全连接
  for y1 in in-ys {
    for y2 in hd-ys {
      seg(196, y1, 398, y2, color: ink, thick: 0.65pt)
    }
  }
  // 输出节点
  circ(670, 285, 28, fill: white, stroke-color: ink, thick: 1.6pt)
  lbl(670, 285, [$hat(y)$], size: 16pt)
  for y2 in hd-ys {
    seg(446, y2, 643, 285, color: ink, thick: 2.2pt)
  }
  lbl(315, 530, [$W^((1))$], size: 16pt)
  lbl(555, 565, [$W^((2))$], size: 16pt)
  // 输出箭头
  arr(700, 285, 760, 285, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(778, 285, [$hat(y)$], size: 18pt, anchor: "west")
})
