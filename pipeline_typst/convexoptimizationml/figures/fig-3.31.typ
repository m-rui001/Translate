// 图 3.31 生成模型：生成与真实数据相似的伪造数据
#set page(width: 11.4cm, height: 8.38cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 743
#let Hpx = 546
#let u = 11.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 生成模型梯形
  poly(((10, 145), (430, 12), (430, 500), (10, 458)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(220, 200, [生成], size: 19pt)
  lbl(220, 265, [模型], size: 19pt)

  // 输出伪造数据
  arr(430, 225, 490, 225, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(530, 190, [伪造], size: 17pt, fill: red)
  lbl(590, 225, [数据], size: 17pt)

  // 真实数据（蓝色箭头）
  draw.line(P(205, 470), P(205, 425), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(120, 520, [真实], size: 17pt, fill: rgb("#3b4fa0"))
  lbl(205, 520, [数据], size: 17pt)
})
