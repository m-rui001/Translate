// 图 3.18 修正线性单元（ReLU）
#set page(width: 12.8cm, height: 6.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 909
#let Hpx = 431
#let u = 12.8cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 大圆（神经元激活单元）
  draw.circle(P(260, 200), radius: 195, fill: white, stroke: (paint: ink, thickness: 2.4pt))

  // 左侧多路输入线
  seg(5, 145, 125, 200, color: ink, thick: 1.3pt)
  seg(20, 195, 125, 200, color: ink, thick: 1.3pt)
  seg(20, 280, 125, 200, color: ink, thick: 1.3pt)
  draw.circle(P(125, 200), radius: 6, fill: ink, stroke: none)
  for yy in (235, 262, 288) {
    draw.circle(P(22, yy), radius: 2.5, fill: ink, stroke: none)
  }

  // 求和框
  box-rect(125, 168, 85, 92, fill: white, stroke-color: ink, thick: 2.2pt)
  lbl(167, 213, [$+$], size: 28pt)
  lbl(250, 168, [$z$], size: 21pt)

  // ReLU 激活框
  box-rect(293, 120, 139, 186, fill: white, stroke-color: ink, thick: 2.2pt)
  seg(315, 240, 360, 240, color: ink, thick: 2.0pt)
  seg(360, 240, 418, 155, color: ink, thick: 2.0pt)
  lbl(362, 274, [ReLU], size: 17pt)

  // 输出与公式
  arr(432, 200, 520, 200, color: ink, thick: 1.3pt, scale: 0.28)
  lbl(535, 200, [$a = max(0, z)$], size: 25pt, anchor: "west")
})
