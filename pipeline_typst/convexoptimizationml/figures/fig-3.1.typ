// 图 3.1 机器学习：从数据中学习执行任务的机器
#set page(width: 12.4cm, height: 6.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 864
#let Hpx = 474
#let u = 12.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 机器/计算机系统：梯形
  poly(((190, 10), (580, 58), (580, 305), (190, 355)), fill: rgb("#e8f4fa"), stroke-color: ink, thick: 2.4pt)
  lbl(385, 135, [计算机系统], size: 17pt)
  lbl(385, 185, [（机器）], size: 17pt)

  // 输入输出
  lbl(35, 180, [$x$], size: 20pt)
  arr(55, 180, 178, 180, color: ink, thick: 1.2pt, scale: 0.3)
  arr(580, 180, 730, 180, color: ink, thick: 1.2pt, scale: 0.3)
  lbl(750, 180, [$y$], size: 20pt)

  // 训练算法（蓝色粗箭头）
  draw.line(P(390, 468), P(390, 372), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(410, 425, [训练算法], size: 15pt, fill: rgb("#3b4fa0"), anchor: "west")
  lbl(410, 455, [（含数据）], size: 13pt, fill: rgb("#3b4fa0"), anchor: "west")
})
