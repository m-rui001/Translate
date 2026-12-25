// 多种残差方向叠加对比（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 86 + (v + 3) * 70
#let Y(v) = 256 - v * 50
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 68, 20, 462, 400, gx: (X(-3), X(-2), X(-1), X(0), X(1), X(2)), gy: (Y(-2), Y(-1), Y(0), Y(1), Y(2)))
  gaxis(u, 68, 20, 462, 400,
    xticks: ((X(-3), "-3"), (X(-2), "-2"), (X(-1), "-1"), (X(0), "0"), (X(1), "1"), (X(2), "2")),
    yticks: ((Y(-2), "-2"), (Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2")),
    xlab: "weight", ylab: "disc", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 38, tick: 12pt, lab: 14pt)
  // 三条候选直线：蓝（浅斜率）、紫（PCA）、绿（陡斜率）
  ln(u, X(-3), Y(0.78 * -3 + 0.14), X(2.3), Y(0.78 * 2.3 + 0.14), stroke: 3pt + rgb("#0000FF"))
  ln(u, X(-3), Y(0.96 * -3 + 0.06), X(2.3), Y(0.96 * 2.3 + 0.06), stroke: 3pt + rgb("#B266FF"))
  ln(u, X(-2.4), Y(1.12 * -2.4 + 0.28), X(2.05), Y(1.12 * 2.05 + 0.28), stroke: 3pt + rgb("#006400"))
  for i in range(0, 48) {
    let x = -2.8 + 4.9 * rnd(i, seed: 7)
    let y = 0.78 * x + 0.12 + 0.45 * gauss(i, seed: 11)
    y = calc.max(-2.3, calc.min(2.3, y))
    let y1 = 0.78 * x + 0.14
    let y2 = 0.96 * x + 0.06
    ln(u, X(x), Y(y), X(x), Y(y1), stroke: 1.5pt + rgb("#FF6FA5"))
    ln(u, X(x), Y(y), X(x), Y(y2), stroke: 1.2pt + rgb("#FF9999"))
    let x3 = (y - 0.28) / 1.12
    ln(u, X(x), Y(y), X(x3), Y(y), stroke: 1.2pt + rgb("#FFB347"))
    dot(u, X(x), Y(y), r: 5.2, fill: white, stroke: 1.8pt + black)
  }
})
