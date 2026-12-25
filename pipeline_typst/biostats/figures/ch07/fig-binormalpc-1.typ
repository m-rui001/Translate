// 二元正态样本与主成分方向（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 720
#let X(v) = 360 + v * 56
#let Y(v) = 360 - v * 56
#context canvas({
  bg(u, 720, 720)
  gpanel(u, 48, 20, 700, 680, gx: (X(-4), X(-2), X(0), X(2), X(4)), gy: (Y(-4), Y(-2), Y(0), Y(2), Y(4)))
  gaxis(u, 48, 20, 700, 680,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(-4), "-4"), (Y(-2), "-2"), (Y(0), "0"), (Y(2), "2"), (Y(4), "4")),
    xlab: "PC1", ylab: "PC2", xoff: 30, yoff: 8, xlab-off: 44, ylab-off: 48, tick: 16pt, lab: 19pt)
  pl(u, ((X(0), 20), (X(0), 680)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  pl(u, ((48, Y(0)), (700, Y(0))), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 高度相关的二元正态点云（沿 y≈0.85x）
  for i in range(0, 700) {
    let z1 = gauss(i, seed: 3); let z2 = gauss(i, seed: 7)
    let xv = 1.55 * z1
    let yv = 0.86 * xv + 0.72 * z2
    if calc.abs(xv) < 4.2 and calc.abs(yv) < 4.2 { dot(u, X(xv), Y(yv), r: 2.2, fill: rgb("#333333")) }
  }
  // 两个主成分方向箭头
  let red = rgb("#E41A1C")
  arw(u, X(0), Y(0), X(3.6), Y(3.5), stroke: 2pt + red, fill: red, scale: 0.6)
  txt(u, X(3.8), Y(3.9), "PC1", size: 18pt, fill: red)
  arw(u, X(0), Y(0), X(-2.2), Y(2.0), stroke: 2pt + red, fill: red, scale: 0.6)
  txt(u, X(-2.6), Y(2.6), "PC2", size: 18pt, fill: red)
})
