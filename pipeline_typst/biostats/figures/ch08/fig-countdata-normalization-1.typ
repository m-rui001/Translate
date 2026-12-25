// 计数数据归一化：sample1 与 sample2 的计数关系（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 400
// 数据坐标：x 像素 = 97 + 1.87*v；y 像素 = 302 - 1.63*v
#let X(v) = 97 + 1.87 * v
#let Y(v) = 302 - 1.63 * v
#context canvas({
  bg(u, 400, 400)
  gpanel(u, 86, 19, 385, 319, gx: (97, 190, 284), gy: (302, 220, 139))
  gaxis(u, 86, 19, 385, 319, xticks: ((97, "0"), (190, "50"), (284, "100")), yticks: ((302, "0"), (220, "50"), (139, "100")), xlab: "sample 1", ylab: "sample 2", xoff: 20, yoff: 8, xlab-off: 38, ylab-off: 38, tick: 9pt, lab: 11pt)
  // 两条参考线：红线 y=1.75x，蓝线 y=1.60x（均在面板上缘 y=175 处截断）
  ln(u, X(0), Y(0), X(100), Y(175), stroke: 1.5pt + rgb("#E41A1C"))
  ln(u, X(0), Y(0), X(109), Y(175), stroke: 1.5pt + rgb("#1F3BEB"))
  // 五个样本点 A–E
  let p = ((13.4, 36.5, "A"), (40, 70, "B"), (71, 22.7, "C"), (75.3, 112.3, "D"), (100.5, 157, "E"))
  for (x, y, name) in p {
    dot(u, X(x), Y(y), r: 3.6)
    txt(u, X(x) + 15, Y(y) - 20, name, size: 12pt)
  }
})
