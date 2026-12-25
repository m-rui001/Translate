// 向量投影示意图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 8.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#context canvas({
  bg(u, 480, 400)
  // 红色方向直线
  ln(u, 44, 336, 444, 132, stroke: 3pt + rgb("#FF0000"))
  // 蓝向量 v（自 O 沿直线到投影点方向）
  arw(u, 158, 278, 278, 226, stroke: 2.8pt + rgb("#0000FF"), fill: rgb("#0000FF"), scale: 0.8)
  txt(u, 218, 240, "v", size: 20pt, fill: rgb("#0000FF"))
  // 黑点 O、A 与投影点
  dot(u, 154, 280, r: 5.5)
  txt(u, 134, 258, "O", size: 22pt)
  dot(u, 288, 92, r: 5.5)
  txt(u, 302, 74, "A", size: 22pt)
  dot(u, 334, 188, r: 5.5)
  // 橙色投影箭头
  arw(u, 300, 114, 330, 182, stroke: 3pt + rgb("#F5A623"), fill: rgb("#F5A623"), scale: 0.8)
  txt(u, 270, 244, "proj_v(A)", size: 20pt, fill: rgb("#222222"))
})
