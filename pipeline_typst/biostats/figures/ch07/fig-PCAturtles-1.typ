// 乌龟 PCA 碎石图：各主成分解释方差百分比（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 96 + v * 100
#let Y(v) = 390 - v * 340 / 105
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 82, 18, 450, 410, gx: (X(1), X(2), X(3)), gy: (Y(0), Y(25), Y(50), Y(75), Y(100)))
  gaxis(u, 82, 18, 450, 410,
    xticks: ((X(1), "1"), (X(2), "2"), (X(3), "3")),
    yticks: ((Y(0), "0"), (Y(25), "25"), (Y(50), "50"), (Y(75), "75"), (Y(100), "100")),
    xlab: "维度", ylab: "解释方差百分比", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 56, tick: 9pt, lab: 10pt)
  let vals = (99.0, 2.9, 2.1)
  for i in range(3) {
    let cx = X(i + 1)
    draw.rect(P(u, cx - 24, Y(0)), P(u, cx + 24, Y(vals.at(i))), fill: rgb("#4682B4"), stroke: none)
    txt(u, cx, Y(vals.at(i)) - 12, str(calc.round(vals.at(i))), size: 10pt)
  }
})
