// 曼哈顿距离的等距线：同心菱形（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 1262
#context canvas({
  bg(u, 1262, 1269)
  arw(u, 40, 628, 1230, 628, stroke: 2.4pt + black, fill: black, scale: 0.9)
  arw(u, 630, 1250, 630, 30, stroke: 2.4pt + black, fill: black, scale: 0.9)
  for r in (300, 480, 650) {
    draw.line(..((630, 628 - r), (630 + r, 628), (630, 628 + r), (630 - r, 628)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: none, stroke: 4.5pt + black)
  }
  dot(u, 630, 628, r: 17, fill: black)
})
