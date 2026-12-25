// 图 3.20 一个简单的两层 DNN（其目标函数非凸）
#set page(width: 14cm, height: 2.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1179
#let Hpx = 174
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 网络外框
  box-rect(105, 8, 725, 156, fill: white, stroke-color: ink, thick: 2.4pt, radius: 4)

  // 输入与节点
  lbl(22, 80, [$x$], size: 19pt)
  arr(38, 80, 148, 80, color: ink, thick: 1.2pt, scale: 0.25)
  circ(185, 80, 34, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(185, 80, [$x$], size: 19pt)
  arr(219, 80, 412, 80, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(302, 48, [$w_1$], size: 17pt)
  circ(450, 80, 36, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(450, 80, [$a$], size: 19pt)
  lbl(480, 138, [$a = max(0, w_1 x)$], size: 18pt)
  arr(486, 80, 662, 80, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(592, 48, [$w_2$], size: 17pt)
  circ(700, 80, 36, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(700, 80, [$hat(y)$], size: 19pt)

  // 输出与公式
  arr(736, 80, 855, 80, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(880, 80, [$hat(y) = frac(1, 1 + e^(-w_2 a))$], size: 20pt, anchor: "west")
})
