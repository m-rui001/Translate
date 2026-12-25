// 反向回归：到陡峭直线的水平残差（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 86 + (v + 3) * 70
#let Y(v) = 256 - v * 50
#let f(x) = 1.12 * x + 0.28
#let g(y) = (y - 0.28) / 1.12
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 68, 20, 462, 400, gx: (X(-3), X(-2), X(-1), X(0), X(1), X(2)), gy: (Y(-2), Y(-1), Y(0), Y(1), Y(2)))
  gaxis(u, 68, 20, 462, 400,
    xticks: ((X(-3), "-3"), (X(-2), "-2"), (X(-1), "-1"), (X(0), "0"), (X(1), "1"), (X(2), "2")),
    yticks: ((Y(-2), "-2"), (Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2")),
    xlab: "weight", ylab: "disc", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 38, tick: 12pt, lab: 14pt)
  ln(u, X(-2.4), Y(f(-2.4)), X(2.05), Y(f(2.05)), stroke: 3.2pt + rgb("#006400"))
  for i in range(0, 48) {
    let x = -2.8 + 4.9 * rnd(i, seed: 7)
    let y = 0.78 * x + 0.12 + 0.45 * gauss(i, seed: 11)
    y = calc.max(-2.3, calc.min(2.3, y))
    let xh = g(y)
    ln(u, X(x), Y(y), X(xh), Y(y), stroke: 1.5pt + rgb("#FFA500"))
    dot(u, X(x), Y(y), r: 5.2, fill: white, stroke: 1.8pt + black)
    dot(u, X(xh), Y(y), r: 3.6, fill: rgb("#FFA500"))
  }
})
