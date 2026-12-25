// 每个样本的缩放因子之和 vs. 推断的文库大小（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 480
#let X(v) = 125 + (v - 0.6) * 82 / 0.3
#let Y(v) = 319 - (v - 8.0e6) / 4e6 * 84
#context canvas({
  bg(u, 480, 400)
  gpanel(u, 124, 12, 466, 326, gx: (125, 167, 207, 249, 289, 331, 371, 413, 453), gy: (24, 66, 108, 150, 193, 235, 277, 319))
  gaxis(u, 124, 12, 466, 326,
    xticks: ((125, "0.6"), (207, "0.9"), (289, "1.2"), (371, "1.5"), (453, "1.8")),
    yticks: ((319, "8.0e+06"), (235, "1.2e+07"), (150, "1.6e+07"), (66, "2.0e+07")),
    xlab: "size factor", ylab: "sum", xoff: 14, yoff: 8, xlab-off: 42, ylab-off: 44, tick: 12pt, lab: 14pt)
  // 7 个黑色散点（按原图量取坐标）
  let pts = ((1.80, 21.9e6), (1.64, 18.7e6), (1.14, 13.95e6), (0.838, 10.3e6), (0.76, 9.65e6), (0.745, 9.9e6), (0.655, 8.33e6))
  for (x, y) in pts { dot(u, X(x), Y(y), r: 4.5) }
})
