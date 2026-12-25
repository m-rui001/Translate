// 图 3.40 MNIST 风格手写数字图像生成
#set page(width: 13.4cm, height: 5.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 952
#let Hpx = 384
#let u = 13.4cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 随机信号
  lbl(65, 100, [随机], size: 16pt)
  lbl(65, 140, [信号], size: 16pt)
  arr(105, 145, 290, 145, color: ink, thick: 1.2pt, scale: 0.28)

  // 生成器梯形（左窄右宽）
  poly(((305, 95), (605, 35), (605, 322), (305, 285)), fill: white, stroke-color: ink, thick: 2.4pt)
  lbl(455, 175, [生成器], size: 18pt)

  // 输出图像
  arr(605, 165, 725, 165, color: ink, thick: 1.2pt, scale: 0.28)
  box-rect(740, 55, 190, 210, fill: white, stroke-color: ink, thick: 2.0pt, radius: 3)
  let d2 = ((790, 105), (835, 86), (880, 108), (874, 150), (830, 190), (790, 230), (892, 230))
  let pp = ()
  for p in d2 { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, stroke: (paint: ink, thickness: 7.0pt))
  lbl(835, 22, [伪造图像], size: 15pt)

  // MNIST 数据箭头
  draw.line(P(455, 330), P(455, 265), stroke: (paint: rgb("#3b4fa0"), thickness: 4.2pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#3b4fa0")))
  lbl(490, 355, [MNIST 数据集], size: 15pt)
})
