// 组内平方和（WSS）随聚类数 k 的变化（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 92 + (v - 1) * 101
#let Y(v) = 410 - v * 340 / 3200
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 76, 18, 464, 420, gx: (X(2), X(3), X(4), X(5), X(6)), gy: (Y(0), Y(800), Y(1600), Y(2400), Y(3200)))
  gaxis(u, 76, 18, 464, 420,
    xticks: ((X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6")),
    yticks: ((Y(0), "0"), (Y(800), "800"), (Y(1600), "1600"), (Y(2400), "2400"), (Y(3200), "3200")),
    xlab: "k", ylab: "WSS", xoff: 14, yoff: 8, xlab-off: 34, ylab-off: 36, tick: 10pt, lab: 12pt)
  let pts = ((1, 3150), (2, 2410), (3, 2140), (4, 1320), (5, 1080), (6, 870))
  for (k, w) in pts { dot(u, X(k), Y(w), r: 6, fill: black) }
  pl(u, pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: 1.8pt + black)
})
