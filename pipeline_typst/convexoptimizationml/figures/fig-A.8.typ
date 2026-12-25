// 图 A.8 多个函数与图例（y=3x 与 y=2x）
#set page(width: 14cm, height: 9.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 916
#let Hpx = 624
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 坐标框
  box-rect(78, 12, 830, 478, fill: none, stroke-color: ink, thick: 1.6pt)

  // 两条直线 y=3x（蓝）和 y=2x（橙）
  seg(125, 488, 872, 28, color: rgb("#2b7bb5"), thick: 2.6pt)
  seg(125, 488, 860, 213, color: rgb("#d98b1a"), thick: 2.6pt)

  // x 轴刻度 0..8
  for k in range(0, 9) {
    let xp = 125 + k * 90.5
    seg(xp, 490, xp, 502, color: ink, thick: 1.1pt)
    lbl(xp, 528, [#k], size: 15pt)
  }
  lbl(500, 575, [$x$], size: 19pt)
  // y 轴刻度 0..25
  for k in range(0, 6) {
    let yp = 488 - k * 93
    seg(68, yp, 78, yp, color: ink, thick: 1.1pt)
    lbl(52, yp, [#(k * 5)], size: 15pt, anchor: "east")
  }
  lbl(20, 260, [$y$], size: 19pt, rot: -90deg)

  // 图例
  box-rect(105, 22, 165, 98, fill: white, stroke-color: lgray, thick: 1.0pt, radius: 4)
  seg(120, 52, 175, 52, color: rgb("#2b7bb5"), thick: 2.4pt)
  lbl(188, 52, [$y = 3x$], size: 14pt, anchor: "west")
  seg(120, 92, 175, 92, color: rgb("#d98b1a"), thick: 2.4pt)
  lbl(188, 92, [$y = 2x$], size: 14pt, anchor: "west")
})
