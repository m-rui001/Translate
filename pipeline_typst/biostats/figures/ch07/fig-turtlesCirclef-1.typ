// 乌龟数据相关圆：仅 length/width/height（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 512
#let X(v) = 88 + (v + 1.1) * 150
#let Y(v) = 250 - v * 150
#context canvas({
  bg(u, 512, 512)
  gpanel(u, 74, 24, 410, 430, fill: white, gx: (X(-1), X(-0.5), X(0), X(0.5), X(1)), gy: (Y(-1), Y(-0.5), Y(0), Y(0.5), Y(1)), grid: 0.5pt + rgb("#EBEBEB"))
  gaxis(u, 74, 24, 410, 430,
    xticks: ((X(-1), "-1.0"), (X(-0.5), "-0.5"), (X(0), "0.0"), (X(0.5), "0.5"), (X(1), "1.0")),
    yticks: ((Y(-1), "-1.0"), (Y(-0.5), "-0.5"), (Y(0), "0.0"), (Y(0.5), "0.5"), (Y(1), "1.0")),
    xlab: "Dim1 (97.9%)", ylab: "Dim2 (1.4%)", xoff: 14, yoff: 8, xlab-off: 42, ylab-off: 46, tick: 12pt, lab: 14pt)
  draw.circle(P(u, X(0), Y(0)), radius: 150 * u, fill: none, stroke: 1.3pt + rgb("#999999"))
  pl(u, ((X(0), Y(-1.08)), (X(0), Y(1.08))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  pl(u, ((X(-1.08), Y(0)), (X(1.08), Y(0))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  let blue = rgb("#0000EE")
  for (name, vx, vy, lx, ly) in (("length", 0.93, 0.10, 0.96, 0.22), ("宽度", 0.97, 0.03, 0.98, 0.13), ("身高", 0.84, -0.10, 0.86, -0.14)) {
    arw(u, X(0), Y(0), X(vx), Y(vy), stroke: 1.3pt + blue, fill: blue, scale: 0.45)
    txt(u, X(lx), Y(ly), name, size: 13pt, fill: blue, anchor: "west")
  }
})
