// 图 3.42 评论器：4 层 CNN（28×28-14×14×64-7×7×64-3136-1）
#set page(width: 15cm, height: 8.98cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 945
#let Hpx = 566
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let bluea = rgb("#2f4fe0")
  let green = rgb("#2f8f3f")

  // 输入 28×28
  box-rect(10, 185, 178, 185, fill: white, stroke-color: ink, thick: 1.6pt)
  for k in range(0, 5) {
    seg(25, 205 + k * 32, 172, 218 + k * 32, color: rgb(80, 80, 80, 110), thick: 1.2pt)
  }
  lbl(98, 415, [28×28], size: 15pt)
  lbl(8, 538, [Leaky ReLU], size: 11pt, fill: bluea, anchor: "west")

  // 14×14×64 堆叠
  lbl(355, 388, [14×14×64], size: 14pt)
  for k in range(0, 10) {
    box-rect(258 + k * 11, 330 - k * 18, 85, 75, fill: rgb("#dfe7f4"), stroke-color: rgb("#42506a"), thick: 0.9pt)
  }

  // BN 与 Leaky ReLU 竖条
  draw.rect(P(472, 35), P(487, 530), fill: green, stroke: none)
  lbl(455, 540, [批归一化], size: 11pt, fill: green)
  draw.rect(P(505, 35), P(520, 530), fill: bluea, stroke: none)
  lbl(535, 546, [Leaky ReLU], size: 11pt, fill: bluea)

  // 7×7×64 堆叠
  lbl(588, 388, [7×7×64], size: 14pt)
  for k in range(0, 9) {
    box-rect(552 + k * 10, 345 - k * 11, 55, 55, fill: rgb("#d3def0"), stroke-color: rgb("#42506a"), thick: 0.9pt)
  }

  // BN 与 Leaky ReLU 竖条 2
  draw.rect(P(668, 35), P(683, 530), fill: green, stroke: none)
  lbl(650, 540, [批归一化], size: 11pt, fill: green)
  draw.rect(P(702, 35), P(717, 530), fill: bluea, stroke: none)
  lbl(732, 546, [Leaky ReLU], size: 11pt, fill: bluea)

  // 稠密层 3136
  lbl(775, 22, [3136], size: 15pt)
  for k in range(0, 18) { circ(775, 45 + k * 28, 8, fill: white, stroke-color: ink, thick: 1.2pt) }

  // 输出 1
  lbl(900, 275, [1], size: 15pt)
  circ(900, 312, 22, fill: white, stroke-color: ink, thick: 1.5pt)
})
