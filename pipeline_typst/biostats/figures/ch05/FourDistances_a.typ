// 欧氏距离的等距线：同心圆（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 9.3cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 1197
#context canvas({
  bg(u, 1197, 1112)
  // 坐标轴（带箭头）
  arw(u, 70, 572, 1190, 572, stroke: 2.4pt + black, fill: black, scale: 0.9)
  arw(u, 600, 1100, 600, 6, stroke: 2.4pt + black, fill: black, scale: 0.9)
  // 三个同心圆
  for r in (280, 430, 590) {
    draw.circle(P(u, 600, 572), radius: r * u, fill: none, stroke: 4.5pt + black)
  }
  dot(u, 600, 572, r: 16, fill: black)
})
