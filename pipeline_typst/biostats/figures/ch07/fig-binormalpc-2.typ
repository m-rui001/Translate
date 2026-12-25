// 二元正态样本在 PC1–PC2 平面的投影（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 720
#let X(v) = 390 + v * 57
#let Y(v) = 360 - v * 180
#context canvas({
  bg(u, 720, 720)
  gpanel(u, 84, 20, 700, 680, gx: (X(-4), X(0), X(4)), gy: (Y(-0.5), Y(0), Y(0.5)))
  gaxis(u, 84, 20, 700, 680,
    xticks: ((X(-4), "-4"), (X(0), "0"), (X(4), "4")),
    yticks: ((Y(-0.5), "-0.5"), (Y(0), "0.0"), (Y(0.5), "0.5")),
    xlab: "pc1", ylab: "pc2", xoff: 30, yoff: 8, xlab-off: 44, ylab-off: 48, tick: 16pt, lab: 19pt)
  pl(u, ((X(0), 20), (X(0), 680)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  pl(u, ((84, Y(0)), (700, Y(0))), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // pc1 与 pc2 不相关：云呈圆团，中心 0，范围 ±4
  for i in range(0, 90) {
    let xv = 2.0 * gauss(i, seed: 13)
    let yv = 0.27 * gauss(i, seed: 17)
    if calc.abs(xv) < 4.8 and calc.abs(yv) < 0.72 { dot(u, X(xv), Y(yv), r: 6.2, fill: rgb("#222222")) }
  }
})
