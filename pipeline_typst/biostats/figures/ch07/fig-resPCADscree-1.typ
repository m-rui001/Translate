// 结果 PCA 碎石图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.67cm, height: 11.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.67 / 560
#let X(v) = 118 + (v - 1) * 88
#let Y(v) = 480 - v * 400 / 55
#context canvas({
  bg(u, 560, 560)
  gpanel(u, 96, 20, 530, 500, gx: (X(1), X(2), X(3), X(4), X(5)), gy: (Y(0), Y(20), Y(40), Y(60)))
  gaxis(u, 96, 20, 530, 500,
    xticks: ((X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5")),
    yticks: ((Y(0), "0"), (Y(20), "20"), (Y(40), "40"), (Y(60), "60")),
    xlab: "维度", ylab: "解释方差百分比", xoff: 14, yoff: 8, xlab-off: 40, ylab-off: 58, tick: 12pt, lab: 14pt)
  let vals = (44.0, 25.0, 14.0, 10.0, 7.0)
  for i in range(5) {
    let cx = X(i + 1)
    draw.rect(P(u, cx - 26, Y(0)), P(u, cx + 26, Y(vals.at(i))), fill: rgb("#3B6FB4"), stroke: none)
    txt(u, cx, Y(vals.at(i)) - 14, str(calc.round(vals.at(i))), size: 13pt)
  }
})
