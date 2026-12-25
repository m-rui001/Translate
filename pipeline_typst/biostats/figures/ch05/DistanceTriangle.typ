// 距离矩阵下三角示意（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8.66cm, height: 9.62cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.66 / 433
#context canvas({
  bg(u, 433, 481)
  draw.rect((0, 0), (8.66, -9.62), fill: rgb("#4F764F"), stroke: none)
  draw.line(..((48, 4), (48, 434), (430, 434)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#6FA3C0"), stroke: none)
  txt(u, 286, 124, "D", size: 64pt, fill: rgb("#4A7FA5"))
  txt(u, 6, 200, "i", size: 56pt, fill: black)
  ln(u, 48, 214, 96, 214, stroke: 3pt + black); ln(u, 96, 214, 96, 434, stroke: 3pt + black)
  dot(u, 96, 214, r: 6, fill: black)
  txt(u, 96, 468, "k", size: 56pt, fill: black)
  txt(u, 92, 170, "d", size: 60pt, fill: black)
  txt(u, 132, 212, "ik", size: 44pt, fill: black)
})
