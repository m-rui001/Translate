// 图 3.8 逻辑回归
#set page(width: 13.4cm, height: 6.32cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 941
#let Hpx = 444
#let u = 13.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 逻辑回归梯形
  poly(((150, 8), (500, 92), (500, 295), (150, 325)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(330, 152, [逻辑], size: 19pt)
  lbl(330, 212, [回归], size: 19pt)

  // 输入输出
  lbl(20, 165, [$x$], size: 21pt)
  arr(45, 165, 140, 165, color: ink, thick: 1.2pt, scale: 0.3)
  arr(500, 165, 600, 165, color: ink, thick: 1.2pt, scale: 0.3)
  lbl(615, 165, [$frac(1, 1 + e^(-w^T x)) = hat(y)$], size: 18pt, anchor: "west")

  // 训练集（蓝色箭头）
  draw.line(P(320, 338), P(320, 300), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(310, 400, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 19pt)
})
