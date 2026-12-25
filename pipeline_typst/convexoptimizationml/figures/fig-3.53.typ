// 图 3.53 基于 MI 的公平分类器架构（与 GAN 结构相似、角色不同）
#set page(width: 14.6cm, height: 5.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1092
#let Hpx = 415
#let u = 14.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 分类器
  poly(((105, 8), (425, 45), (425, 290), (105, 315)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(265, 140, [分类器], size: 18pt)
  lbl(265, 198, [$w$], size: 18pt)
  lbl(20, 130, [$x$], size: 19pt)
  arr(38, 130, 100, 130, color: ink, thick: 1.1pt, scale: 0.24)

  // 分类器到判别器
  arr(425, 150, 580, 150, color: ink, thick: 1.2pt, scale: 0.28)
  lbl(480, 128, [$hat(y)$], size: 18pt)

  // 判别器
  poly(((585, 8), (900, 45), (900, 285), (585, 312)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(745, 140, [判别器], size: 18pt)
  lbl(745, 198, [$theta$], size: 18pt)

  // 输出与底部数据
  arr(900, 140, 955, 140, color: ink, thick: 1.1pt, scale: 0.28)
  lbl(975, 140, [$D_theta (hat(y))$], size: 18pt, anchor: "west")
  draw.line(P(265, 340), P(265, 315), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#3b4fa0")))
  lbl(265, 380, [${(x^((i)), y^((i)))}_(i=1)^m$], size: 17pt)
  draw.line(P(745, 340), P(745, 312), stroke: (paint: rgb("#3b4fa0"), thickness: 4.0pt), mark: (end: "stealth", scale: 0.45, fill: rgb("#3b4fa0")))
  lbl(745, 380, [${z^((i))}_(i=1)^m$], size: 17pt)
})
