// 乌龟数据 PCA 碎石图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 12.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
#let X(v) = 104 + v * 48.5
#let Y(v) = 640 - 24 - v * 590 / 36
#context canvas({
  bg(u, 640, 720)
  gpanel(u, 84, 20, 618, 650, gx: (X(1), X(2), X(3), X(4), X(5), X(6), X(7), X(8), X(9), X(10)), gy: (Y(0), Y(10), Y(20), Y(30)))
  gaxis(u, 84, 20, 618, 650,
    xticks: ((X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7"), (X(8), "8"), (X(9), "9"), (X(10), "10")),
    yticks: ((Y(0), "0"), (Y(10), "10"), (Y(20), "20"), (Y(30), "30")),
    xlab: "维度", ylab: "解释方差百分比", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 58, tick: 11pt, lab: 13pt)
  let vals = (34.8, 27.3, 12.1, 11.6, 8.6, 8.0, 7.4, 6.2, 5.9, 4.3)
  for i in range(10) {
    let cx = X(i + 1); let v = vals.at(i)
    draw.rect(P(u, cx - 18, Y(0)), P(u, cx + 18, Y(v)), fill: rgb("#4682B4"), stroke: none)
    txt(u, cx, Y(v) - 12, str(calc.round(v)), size: 10pt)
  }
})
