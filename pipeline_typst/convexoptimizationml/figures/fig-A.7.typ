// 图 A.7 通过 matplotlib.pyplot 绘制简单函数
#set page(width: 14cm, height: 9.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1075
#let Hpx = 739
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  // 坐标框
  box-rect(100, 8, 945, 592, fill: none, stroke-color: ink, thick: 1.6pt)
  // 曲线 y=10+x （蓝色）
  seg(150, 598, 960, 42, color: rgb("#2b7bb5"), thick: 2.6pt)
  // 刻度
  for (i, xp) in ((0, 150), (2, 330), (4, 520), (6, 700), (8, 885)) {
    seg(xp, 600, xp, 614, color: ink, thick: 1.2pt)
    lbl(xp, 635, [#i], size: 16pt)
  }
  lbl(610, 690, [$x$], size: 20pt)
  for (v, yp) in ((10, 592), (12, 490), (14, 385), (16, 282), (18, 180)) {
    seg(90, yp, 100, yp, color: ink, thick: 1.2pt)
    lbl(68, yp, [#v], size: 16pt, anchor: "east")
  }
  lbl(20, 320, [$y$], size: 20pt, rot: -90deg)
})
