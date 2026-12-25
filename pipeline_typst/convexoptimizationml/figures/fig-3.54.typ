// 图 3.54 模型：(a) 分类器；(b) 判别器
#set page(width: 14cm, height: 5.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1005
#let Hpx = 408
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cRed = rgb("#d62728")

  // ---------------- (a) 分类器 ----------------
  box-rect(10, 12, 98, 290, fill: white, stroke-color: ink, thick: 2.0pt)
  circ(58, 92, 34, fill: white, stroke-color: ink, thick: 1.8pt)
  circ(58, 220, 34, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(55, 340, [输入], size: 17pt)
  box-rect(232, 118, 95, 155, fill: white, stroke-color: ink, thick: 2.0pt)
  circ(278, 195, 40, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(278, 300, [输出], size: 17pt)
  draw.rect(P(346, 118), P(362, 273), fill: cRed, stroke: none)
  lbl(352, 90, [logistic], size: 17pt, fill: cRed)
  lbl(190, 385, [(a)], size: 17pt)

  // ---------------- (b) 判别器 ----------------
  box-rect(565, 118, 100, 155, fill: white, stroke-color: ink, thick: 2.0pt)
  circ(615, 195, 40, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(615, 300, [输入], size: 17pt)
  box-rect(790, 118, 95, 155, fill: white, stroke-color: ink, thick: 2.0pt)
  circ(838, 195, 40, fill: white, stroke-color: ink, thick: 1.8pt)
  lbl(838, 300, [输出], size: 17pt)
  draw.rect(P(905, 118), P(921, 273), fill: cRed, stroke: none)
  lbl(908, 86, [logistic], size: 17pt, fill: cRed)
  lbl(735, 385, [(b)], size: 17pt)
})
