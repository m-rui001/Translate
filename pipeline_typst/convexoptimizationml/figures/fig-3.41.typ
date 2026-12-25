// 图 3.41 生成器：5 层 CNN（50-6272-7×7×128-14×14×128-28×28×128-28×28）
#set page(width: 16cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1158
#let Hpx = 561
#let u = 16cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let bluea = rgb("#2f4fe0")
  let green = rgb("#2f8f3f")
  let orange = rgb("#d98b1a")

  // 输入 50
  lbl(24, 215, [50], size: 16pt)
  for k in range(0, 3) { circ(24, 250 + k * 35, 8, fill: white, stroke-color: ink, thick: 1.2pt) }

  // 稠密层 6272
  lbl(98, 22, [6272], size: 15pt)
  for k in range(0, 18) { circ(100, 55 + k * 26, 7.5, fill: white, stroke-color: ink, thick: 1.2pt) }
  draw.rect(P(138, 35), P(153, 535), fill: bluea, stroke: none)
  lbl(8, 540, [Leaky ReLU], size: 10pt, fill: bluea, anchor: "west")

  // 7×7×128 张量堆叠
  lbl(210, 42, [7×7×128], size: 12pt)
  for k in range(0, 9) {
    let dx = k * 8
    let dy = k * 46
    box-rect(168 + dx, 480 - dy, 55, 55, fill: rgb("#e9eef7"), stroke-color: rgb("#42506a"), thick: 0.9pt)
  }

  // 14×14×128 张量堆叠
  lbl(375, 28, [14×14×128], size: 12pt)
  for k in range(0, 10) {
    let dx = k * 10
    let dy = k * 42
    box-rect(285 + dx, 430 - dy, 85, 85, fill: rgb("#dfe7f4"), stroke-color: rgb("#42506a"), thick: 0.9pt)
  }

  // BN 1
  draw.rect(P(478, 35), P(493, 535), fill: green, stroke: none)
  draw.rect(P(501, 35), P(516, 535), fill: bluea, stroke: none)
  lbl(475, 547, [批归一化], size: 9pt, fill: green)

  // 28×28×128 张量堆叠
  lbl(720, 24, [28×28×128], size: 12pt)
  for k in range(0, 10) {
    let dx = k * 12
    let dy = k * 42
    box-rect(545 + dx, 450 - dy, 105, 105, fill: rgb("#d3def0"), stroke-color: rgb("#42506a"), thick: 0.9pt)
  }

  // BN 2
  draw.rect(P(878, 35), P(893, 535), fill: green, stroke: none)
  draw.rect(P(901, 35), P(916, 535), fill: bluea, stroke: none)
  lbl(872, 547, [批归一化], size: 9pt, fill: green)

  // 输出 28×28 图像
  box-rect(925, 225, 170, 160, fill: white, stroke-color: ink, thick: 1.4pt)
  // 简单纹理示意
  for k in range(0, 5) {
    seg(940, 245 + k * 28, 1080, 260 + k * 28, color: rgb(70, 70, 70, 120), thick: 1.2pt)
  }
  // tanh
  draw.rect(P(1116, 35), P(1131, 535), fill: orange, stroke: none)
  lbl(1110, 547, [tanh], size: 10pt, fill: orange)
})
