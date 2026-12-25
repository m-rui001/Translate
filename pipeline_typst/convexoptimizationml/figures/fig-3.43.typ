// 图 3.43 (a) 监督学习与 (b) 生成建模对比
#set page(width: 15cm, height: 4.99cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1245
#let Hpx = 414
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // ---------------- (a) 监督学习 ----------------
  poly(((70, 38), (440, 52), (440, 292), (70, 306)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(255, 140, [神经], size: 17pt)
  lbl(255, 195, [网络], size: 17pt)
  lbl(18, 155, [$x$], size: 19pt)
  arr(32, 155, 65, 155, color: ink, thick: 1.1pt, scale: 0.24)
  arr(440, 155, 505, 155, color: ink, thick: 1.1pt, scale: 0.28)
  lbl(520, 155, [$hat(y) := f_w (x)$], size: 17pt, anchor: "west")
  draw.line(P(290, 310), P(290, 268), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(290, 350, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 17pt)
  lbl(265, 395, [(a)], size: 15pt)

  // ---------------- (b) 生成建模 ----------------
  poly(((690, 38), (1000, 52), (1000, 292), (690, 306)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(845, 140, [生成], size: 17pt)
  lbl(845, 195, [模型], size: 17pt)
  arr(1000, 155, 1070, 155, color: ink, thick: 1.1pt, scale: 0.28)
  lbl(1075, 135, [伪造], size: 16pt, fill: red)
  lbl(1135, 155, [样本], size: 16pt)
  draw.line(P(845, 310), P(845, 268), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(845, 350, [${x^((i))}_(i=1)^m$], size: 17pt)
  lbl(820, 395, [(b)], size: 15pt)
})
