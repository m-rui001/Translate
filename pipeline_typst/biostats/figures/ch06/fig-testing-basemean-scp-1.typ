// 基因基础均值与检验统计量的散点图（手写 CeTZ，点云为确定性示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 7.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 76 + v * 340 / 16
#let Y(v) = 330 - (v + 3) * 270 / 6
#context canvas({
  bg(u, 480, 384)
  gpanel(u, 64, 12, 450, 344, gx: (X(0), X(5), X(10), X(15)), gy: (Y(-2), Y(-1), Y(0), Y(1), Y(2), Y(3)))
  gaxis(u, 64, 12, 450, 344,
    xticks: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15")),
    yticks: ((Y(-2), "-2"), (Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3")),
    xlab: "asinh(baseMean)", ylab: "log2 fold change", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 62, tick: 8pt, lab: 11pt)
  for i in range(0, 3200) {
    let xv = 0.5 + 14.5 * rnd(i, seed: 7)
    let yv = gauss(i, seed: 13) * (0.35 + 0.25 * calc.exp(-((xv - 9) * (xv - 9)) / 6))
    if calc.abs(yv) < 2.95 { dot(u, X(xv), Y(yv), r: 1.05, fill: rgb("#5A5A5A")) }
  }
})
