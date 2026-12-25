// 图 3.35 MNIST 风格手写数字图像的生成器
#set page(width: 13cm, height: 6.1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 867
#let Hpx = 406
#let u = 13cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 随机信号
  lbl(75, 185, [随机], size: 17pt)
  lbl(75, 225, [信号], size: 17pt)
  arr(140, 230, 270, 230, color: ink, thick: 1.2pt, scale: 0.28)

  // 生成器梯形（左窄右宽）
  poly(((285, 125), (555, 60), (555, 318), (285, 302)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(420, 185, [生成器], size: 19pt)

  // 输出伪造图像
  arr(555, 225, 645, 225, color: ink, thick: 1.2pt, scale: 0.28)
  box-rect(675, 115, 160, 180, fill: white, stroke-color: ink, thick: 2.0pt, radius: 3)
  // 手写数字 2
  let d2 = ((720, 155), (755, 140), (790, 158), (786, 190), (750, 222), (720, 252), (795, 252))
  let pp = ()
  for p in d2 { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, stroke: (paint: ink, thickness: 6.0pt))
  lbl(755, 35, [MNIST 风格], size: 15pt)
  lbl(755, 78, [伪造图像], size: 15pt)

  // 底部 MNIST 数据箭头
  draw.line(P(430, 365), P(430, 318), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(465, 380, [MNIST 数据集], size: 15pt, fill: ink)
})
