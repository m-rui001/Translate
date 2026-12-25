// 图 3.36 生成器：5 层全连接神经网络（100-128-256-512-1024-784）
#set page(width: 16.07cm, height: 18.74cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1090
#let Hpx = 1272
#let u = 16cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let green = rgb("#2f8f3f")
  let bluea = rgb("#2f4fe0")
  let reda = rgb("#d62b2b")

  // 输入层：100
  lbl(43, 805, [100], size: 19pt)
  for k in range(0, 4) { circ(43, 855 + k * 62, 13, fill: white, stroke-color: ink, thick: 1.4pt) }

  // 隐藏层：128
  lbl(205, 790, [128], size: 19pt)
  for k in range(0, 5) { circ(205, 855 + k * 55, 13, fill: white, stroke-color: ink, thick: 1.4pt) }
  draw.rect(P(238, 845), P(255, 1080), fill: green, stroke: none)
  draw.rect(P(263, 845), P(280, 1080), fill: bluea, stroke: none)
  lbl(205, 1112, [批归一化], size: 12pt, fill: green)

  // 隐藏层：256
  lbl(360, 695, [256], size: 19pt)
  for k in range(0, 7) { circ(360, 785 + k * 56, 13, fill: white, stroke-color: ink, thick: 1.4pt) }
  draw.rect(P(392, 775), P(409, 1130), fill: green, stroke: none)
  draw.rect(P(417, 775), P(434, 1130), fill: bluea, stroke: none)
  lbl(455, 1160, [ReLU], size: 13pt, fill: bluea)

  // 隐藏层：512
  lbl(540, 615, [512], size: 19pt)
  for k in range(0, 8) { circ(540, 725 + k * 63, 13, fill: white, stroke-color: ink, thick: 1.4pt) }
  draw.rect(P(572, 715), P(589, 1180), fill: green, stroke: none)
  draw.rect(P(597, 715), P(614, 1180), fill: bluea, stroke: none)

  // 隐藏层：1024
  lbl(715, 555, [1024], size: 19pt)
  for k in range(0, 10) { circ(715, 665 + k * 65, 13, fill: white, stroke-color: ink, thick: 1.4pt) }
  draw.rect(P(747, 655), P(764, 1265), fill: green, stroke: none)
  draw.rect(P(772, 655), P(789, 1265), fill: bluea, stroke: none)

  // 输出层：784
  lbl(885, 650, [784], size: 19pt)
  for k in range(0, 9) { circ(885, 685 + k * 71, 13, fill: white, stroke-color: ink, thick: 1.4pt) }
  draw.rect(P(922, 675), P(939, 1265), fill: reda, stroke: none)
  lbl(955, 1165, [逻辑], size: 13pt, fill: reda)
})
