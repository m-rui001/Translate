// Poissonness 图：分布元计数与出现次数（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 7.41cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.0 / 432
#let X(n) = 78 + n * 82
#let Y(v) = 360 + v * 27
#context canvas({
  bg(u, 432, 400)
  rect(u, 68, 16, 360, 360, fill: white, stroke: 1.2pt + black)
  for n in range(0, 5) {
    txt(u, X(n), 392, str(n), size: 12pt)
    pl(u, ((X(n), 16), (X(n), 376)), stroke: 0.8pt + rgb("#333333"))
  }
  for v in (0, -2, -4, -6, -8, -10) {
    txt(u, 62, Y(v), str(v), size: 12pt, anchor: "east")
    pl(u, ((68, Y(v)), (428, Y(v))), stroke: 0.8pt + rgb("#333333"))
  }
  txt(u, 248, 24, "数量 of occurrences", size: 13pt)
  txtr(u, 26, 180, "Distribution metameter", size: 12pt)
  txt(u, 244, 44, "Poissonness plot", size: 15pt)
  // 理论直线 y = -0.277 - 2.149 x
  pl(u, ((X(0), Y(-0.277)), (X(4), Y(-8.873))), stroke: 1.6pt + rgb("#C0392B"))
  // 观测点
  for (n, v) in ((0, 0.1), (1, -2.05), (2, -4.35), (3, -6.35), (4, -7.55)) {
    draw.circle(P(u, X(n), Y(v)), radius: 5 * u, fill: black, stroke: none)
  }
  // x=4 处理论值（空心圆）与竖直虚线
  pl(u, ((X(4), 16), (X(4), 376)), stroke: (paint: rgb("#333333"), thickness: 0.8pt, dash: "dashed"))
  draw.circle(P(u, X(4), Y(-8.87)), radius: 5 * u, fill: white, stroke: 1.2pt + black)
  // 文字注释
  txt(u, 190, 132, "slope = -2.149", size: 13pt, anchor: "west")
  txt(u, 190, 158, "intercept = -0.277", size: 13pt, anchor: "west")
  txt(u, 190, 210, "lambda : ML = 0.101", size: 13pt, anchor: "west")
  txt(u, 190, 236, "exp(slope) = 0.117", size: 13pt, anchor: "west")
})
