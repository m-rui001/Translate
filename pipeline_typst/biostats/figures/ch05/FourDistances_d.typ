// 切比雪夫距离的等距线：同心正方形（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 9.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 1165
#context canvas({
  bg(u, 1165, 1057)
  arw(u, 60, 500, 1140, 500, stroke: 2.4pt + black, fill: black, scale: 0.9)
  arw(u, 580, 1040, 580, 20, stroke: 2.4pt + black, fill: black, scale: 0.9)
  for r in (270, 430, 580) {
    draw.rect(P(u, 580 - r, 500 - r), P(u, 580 + r, 500 + r), fill: none, stroke: 4.5pt + black)
  }
  dot(u, 580, 500, r: 17, fill: black)
})
