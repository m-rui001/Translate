// 图 3.23 反向传播图示：m = 1
#set page(width: 15cm, height: 5.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 1314
#let Hpx = 448
#let u = 15cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 前向传播四个模块
  let boxes = (
    (95, 10, [$z^((1)) = W^((1)) x$]),
    (365, 10, [$a^((1)) = max(0, z^((1)))$]),
    (640, 10, [$z^((2)) = W^((2)) a^((1))$]),
    (905, 10, [$hat(y) = sigma(z^((2)))$]),
  )
  for (i, b) in boxes.enumerate() {
    box-rect(b.at(0), b.at(1), 208, 80, fill: white, stroke-color: ink, thick: 1.8pt, radius: 4)
    lbl(b.at(0) + 104, b.at(1) + 40, b.at(2), size: 12pt)
  }
  lbl(35, 50, [$x$], size: 18pt)
  arr(60, 50, 92, 50, color: ink, thick: 1.1pt, scale: 0.25)
  arr(305, 50, 362, 50, color: ink, thick: 1.1pt, scale: 0.25)
  lbl(332, 30, [$z^((1))$], size: 12pt)
  arr(575, 50, 638, 50, color: ink, thick: 1.1pt, scale: 0.25)
  lbl(608, 30, [$a^((1))$], size: 12pt)
  arr(850, 50, 902, 50, color: ink, thick: 1.1pt, scale: 0.25)
  lbl(876, 30, [$z^((2))$], size: 12pt)
  arr(1115, 50, 1185, 50, color: ink, thick: 1.1pt, scale: 0.25)
  lbl(1200, 50, [$hat(y)$], size: 16pt, anchor: "west")

  // 反向传播伴随变量
  lbl(340, 200, [$d W^((1))$], size: 14pt)
  lbl(705, 200, [$d a^((1))$], size: 14pt)
  lbl(1070, 200, [$d W^((2))$], size: 14pt)
  lbl(340, 308, [$d z^((1))$], size: 14pt)
  lbl(705, 308, [$d z^((2))$], size: 14pt)
  lbl(1070, 308, [$d hat(y)$], size: 14pt)

  // 蓝色竖线（模块到梯度）
  for x in (340, 705, 1070) {
    draw.line(P(x, 92), P(x, 220), stroke: (paint: rgb("#2f3fa0"), thickness: 1.8pt))
    draw.line(P(x, 222), P(x, 340), stroke: (paint: rgb("#2f3fa0"), thickness: 1.8pt))
  }
  // 红色水平箭头（从右向左传播）
  for y in (200, 308) {
    arr(930, y, 760, y, color: red, thick: 1.6pt, scale: 0.25)
    arr(590, y, 430, y, color: red, thick: 1.6pt, scale: 0.25)
  }
})
