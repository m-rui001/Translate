// 图 3.38 判别器：3 层全连接神经网络（784-512-256-1）
#set page(width: 15.2cm, height: 10.3cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1002
#let Hpx = 679
#let u = 15.2cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let bluea = rgb("#2f4fe0")
  let reda = rgb("#d62b2b")

  // 输入层 784
  lbl(45, 28, [784], size: 19pt)
  for k in range(0, 15) { circ(45, 60 + k * 42, 11, fill: white, stroke-color: ink, thick: 1.3pt) }

  // 隐藏层 512
  lbl(295, 98, [512], size: 19pt)
  for k in range(0, 11) { circ(295, 135 + k * 46, 12, fill: white, stroke-color: ink, thick: 1.3pt) }
  draw.rect(P(322, 128), P(339, 600), fill: bluea, stroke: none)
  lbl(300, 645, [ReLU], size: 14pt, fill: bluea)

  // 隐藏层 256
  lbl(552, 143, [256], size: 19pt)
  for k in range(0, 9) { circ(552, 180 + k * 44, 12, fill: white, stroke-color: ink, thick: 1.3pt) }
  draw.rect(P(582, 172), P(599, 548), fill: bluea, stroke: none)

  // 输出 1
  lbl(770, 292, [1], size: 19pt)
  circ(770, 345, 27, fill: white, stroke-color: ink, thick: 1.6pt)
  draw.rect(P(816, 316), P(832, 374), fill: reda, stroke: none)
  lbl(865, 300, [逻辑], size: 14pt, fill: reda)
})
