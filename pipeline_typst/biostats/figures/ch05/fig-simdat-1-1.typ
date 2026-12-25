// 四类模拟数据散点（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 7.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 72 + (v + 5) * 24.5
#let Y(v) = 315 - (v + 4.5) * 18.5
#context canvas({
  bg(u, 480, 368)
  gpanel(u, 58, 12, 390, 332, gx: (X(0), X(5), X(10)), gy: (Y(0), Y(5), Y(10)))
  gaxis(u, 58, 12, 390, 332,
    xticks: ((X(-5), "-5"), (X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15")),
    yticks: ((Y(-5), "-5"), (Y(0), "0"), (Y(5), "5"), (Y(10), "10")),
    xlab: "x", ylab: "y", xoff: 14, yoff: 8, xlab-off: 34, ylab-off: 30, tick: 11pt, lab: 15pt)
  let cols = (rgb("#F8766D"), rgb("#7CAE00"), rgb("#00BFC4"), rgb("#C77CFF"))
  // 四个高斯簇
  for i in range(0, 110) { dot(u, X(0 + 1.8 * gauss(i, seed: 3)), Y(1 + 1.8 * gauss(i, seed: 5)), r: 4.4, fill: cols.at(0)) }
  for i in range(0, 110) { dot(u, X(0 + 1.6 * gauss(i, seed: 9)), Y(8 + 1.6 * gauss(i, seed: 11)), r: 4.4, fill: cols.at(1)) }
  for i in range(0, 110) { dot(u, X(7.5 + 1.4 * gauss(i, seed: 15)), Y(0.5 + 1.5 * gauss(i, seed: 17)), r: 4.4, fill: cols.at(2)) }
  for i in range(0, 110) { dot(u, X(8 + 1.6 * gauss(i, seed: 21)), Y(8.5 + 1.6 * gauss(i, seed: 23)), r: 4.4, fill: cols.at(3)) }
  // 图例
  txt(u, 408, 60, "class", size: 16pt, anchor: "west")
  let labs = ("0:0", "0:8", "8:0", "8:8")
  for i in range(4) {
    let yy = 96 + i * 34
    dot(u, 416, yy, r: 7, fill: cols.at(i))
    txt(u, 432, yy, labs.at(i), size: 14pt, anchor: "west")
  }
})
