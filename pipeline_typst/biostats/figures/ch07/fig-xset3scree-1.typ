// xset3 数据 PCA 碎石图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 11.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
#let X(v) = 124 + (v - 1) * 86
#let Y(v) = 540 - v * 460 / 56
#context canvas({
  bg(u, 640, 640)
  gpanel(u, 100, 20, 610, 565, gx: (X(1), X(2), X(3), X(4), X(5), X(6), X(7), X(8), X(9), X(10)), gy: (Y(0), Y(10), Y(20), Y(30), Y(40), Y(50)))
  gaxis(u, 100, 20, 610, 565,
    xticks: ((X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7"), (X(8), "8"), (X(9), "9"), (X(10), "10")),
    yticks: ((Y(0), "0"), (Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50")),
    xlab: "维度", ylab: "解释方差百分比", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 58, tick: 12pt, lab: 14pt)
  let vals = (44.0, 16.5, 11.0, 8.5, 6.5, 4.5, 4.0, 3.2, 2.2, 1.7)
  for i in range(10) {
    let cx = X(i + 1)
    draw.rect(P(u, cx - 24, Y(0)), P(u, cx + 24, Y(vals.at(i))), fill: rgb("#4682B4"), stroke: none)
    txt(u, cx, Y(vals.at(i)) - 14, str(vals.at(i)), size: 13pt)
  }
})
