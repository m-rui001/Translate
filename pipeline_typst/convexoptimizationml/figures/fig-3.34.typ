// 图 3.34 GAN 的两人博弈
#set page(width: 14cm, height: 5.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1030
#let Hpx = 407
#let u = 14cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 生成器（玩家 2）
  poly(((90, 172), (360, 138), (360, 350), (90, 388)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(190, 252, [玩家 2], size: 15pt)
  lbl(255, 300, [生成器], size: 15pt)
  lbl(15, 245, [$x$], size: 19pt)
  arr(35, 245, 88, 245, color: ink, thick: 1.1pt, scale: 0.28)

  // 生成器输出 \hat y
  arr(360, 245, 405, 245, color: ink, thick: 1.1pt, scale: 0.28)
  lbl(420, 250, [$hat(y)$], size: 19pt)

  // 判别器（玩家 1）
  poly(((575, 32), (875, 8), (875, 265), (575, 305)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(650, 90, [玩家 1], size: 15pt)
  lbl(735, 140, [判别器], size: 15pt)
  lbl(740, 205, [$D(dot)$], size: 18pt)

  // 伪造样本进入判别器
  arr(455, 225, 555, 150, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(430, 325, [伪造], size: 16pt, fill: red)
  lbl(480, 325, [数据], size: 16pt)

  // 真实数据 y
  lbl(360, 18, [真实数据], size: 15pt, fill: rgb("#3b4fa0"))
  lbl(465, 18, [$y$], size: 18pt)
  // 判别器输出 D(·)
  arr(875, 140, 940, 140, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(990, 140, [$D(dot)$], size: 18pt)
})
