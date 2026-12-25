// 图 2.7 集合 S 在 (u, t) 平面内的多个截断线段
#set page(width: 11.2cm, height: 5.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 728
#let Hpx = 342
#let u = 11.2cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cBlue = rgb("#2f3aa0")

  // 坐标轴（虚线）
  arr(175, 296, 175, 8, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(186, 20, [$t$], size: 16pt)
  arr(0, 280, 700, 280, color: lgray, thick: 0.9pt, dash: "dashed")
  lbl(705, 282, [$u$], size: 16pt)

  // 三个 u 切片对应的竖直区间
  seg(138, 12, 138, 125, color: cBlue, thick: 2.6pt)
  circ(138, 125, 5, fill: cBlue, stroke-color: cBlue, thick: 0.5pt)
  seg(197, 16, 197, 158, color: cBlue, thick: 2.6pt)
  circ(197, 158, 5, fill: cBlue, stroke-color: cBlue, thick: 0.5pt)
  seg(256, 20, 256, 185, color: cBlue, thick: 2.6pt)
  circ(256, 185, 5, fill: cBlue, stroke-color: cBlue, thick: 0.5pt)

  // p* 标注
  lbl(172, 195, [$p^*$], size: 18pt)
})
