// 图 3.52 合成不公平数据集的一种简单方法
#set page(width: 15cm, height: 8.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1199
#let Hpx = 704
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cRed = rgb("#d62728")
  let cBlue = rgb("#2f3f9f")

  // 坐标轴
  arr(572, 695, 572, 55, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(580, 25, [$x_2$], size: 20pt, anchor: "west")
  arr(30, 408, 1035, 408, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(1045, 408, [$x_1$], size: 20pt, anchor: "west")

  // 左侧 i.i.d. 说明
  lbl(10, 105, [i.i.d.　$y^((i)) tilde "Bern"(0.5)$], size: 19pt, anchor: "west")

  // 右侧 y=1 分支
  lbl(600, 92, [若 $y^((i)) = #text(fill: cRed)[$1$]$：], size: 19pt, anchor: "west")
  lbl(600, 175, [$x^((i)) tilde cal(N)(#text(fill: cRed)[$(1, 1)$], 0.5^2 I)$], size: 18pt, anchor: "west")
  lbl(600, 270, [$z^((i)) =$], size: 19pt, anchor: "west")
  // 大花括号与两行取值
  lbl(700, 276, [#sym.brace.l], size: 44pt)
  lbl(720, 252, [$1$（黑）], size: 18pt, anchor: "west")
  lbl(880, 252, [概率 $0.8$], size: 17pt, anchor: "west")
  lbl(720, 300, [$0$（白）], size: 18pt, anchor: "west")
  lbl(880, 300, [概率 $0.2$], size: 17pt, anchor: "west")

  // 左下 y=0 分支
  lbl(10, 455, [若 $y^((i)) = #text(fill: cBlue)[$0$]$：], size: 19pt, anchor: "west")
  lbl(10, 535, [$x^((i)) tilde cal(N)(#text(fill: cBlue)[$(-1, -1)$], 0.5^2 I)$], size: 18pt, anchor: "west")
  lbl(10, 625, [$z^((i)) =$], size: 19pt, anchor: "west")
  lbl(110, 640, [#sym.brace.l], size: 44pt)
  lbl(125, 615, [$1$（黑）], size: 18pt, anchor: "west")
  lbl(285, 615, [概率 $0.2$], size: 17pt, anchor: "west")
  lbl(125, 662, [$0$（白）], size: 18pt, anchor: "west")
  lbl(285, 662, [概率 $0.8$], size: 17pt, anchor: "west")
})
