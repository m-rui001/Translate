// 等值或标准化数据的 PCA 碎石图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.2cm, height: 11.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.2 / 560
#let X(v) = 110 + v * 100
#let Y(v) = 450 - v * 390 / 105
#context canvas({
  bg(u, 560, 560)
  gpanel(u, 92, 20, 530, 478, gx: (X(1), X(2), X(3), X(4)), gy: (Y(0), Y(25), Y(50), Y(75), Y(100)))
  gaxis(u, 92, 20, 530, 478,
    xticks: ((X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4")),
    yticks: ((Y(0), "0"), (Y(25), "25"), (Y(50), "50"), (Y(75), "75"), (Y(100), "100")),
    xlab: "维度", ylab: "解释方差百分比", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 58, tick: 10pt, lab: 11pt)
  let vals = (96.0, 1.8, 1.2, 1.0)
  for i in range(4) {
    let cx = X(i + 1)
    draw.rect(P(u, cx - 28, Y(0)), P(u, cx + 28, Y(vals.at(i))), fill: rgb("#3B6FB4"), stroke: none)
    txt(u, cx, Y(vals.at(i)) - 12, str(calc.round(vals.at(i))), size: 10pt)
  }
})
