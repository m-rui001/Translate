// Calinski–Harabasz 指数随聚类数 k 的变化（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 112 + (v - 2) * 72
#let Y(v) = 410 - (v - 320) * 340 / 310
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 90, 18, 462, 420, gx: (X(2), X(3), X(4), X(5), X(6), X(7), X(8)), gy: (Y(400), Y(500), Y(600)))
  gaxis(u, 90, 18, 462, 420,
    xticks: ((X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7"), (X(8), "8")),
    yticks: ((Y(400), "400"), (Y(500), "500"), (Y(600), "600")),
    xlab: "k", ylab: "CH index", xoff: 14, yoff: 8, xlab-off: 34, ylab-off: 46, tick: 13pt, lab: 16pt)
  let pts = ((2, 330), (3, 385), (4, 605), (5, 542), (6, 487), (7, 487), (8, 448))
  pl(u, pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: 2.6pt + black)
  for (k, v) in pts { dot(u, X(k), Y(v), r: 7, fill: black) }
})
