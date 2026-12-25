// 明显的两簇细胞群体（密度等高线与离群点，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 12.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
#let X(v) = 92 + (v + 0.5) * 62
#let Y(v) = 610 - (v + 0.5) * 58
#context canvas({
  bg(u, 640, 720)
  gpanel(u, 72, 18, 500, 640, fill: white, gx: (X(2), X(4), X(6), X(8)), gy: (Y(2), Y(4), Y(6), Y(8)), grid: 0.5pt + rgb("#EBEBEB"))
  gaxis(u, 72, 18, 500, 640,
    xticks: ((X(0), "0"), (X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8")),
    yticks: ((Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8"), (Y(10), "10")),
    xlab: "Cell_length", ylab: "DNA191", xoff: 14, yoff: 8, xlab-off: 40, ylab-off: 48, tick: 12pt, lab: 15pt)
  // 两条红色高密度带：上方水平带与左侧竖直带
  let red = rgb("#E41A1C")
  for i in range(0, 140) { let x = 0.8 + 7.4 * rnd(i, seed: 3); let y = 7.8 + 0.75 * gauss(i, seed: 5); dot(u, X(x), Y(y), r: 7, fill: rgb("#F4A6A6")) }
  for i in range(0, 140) { let x = 1.0 + 0.75 * gauss(i, seed: 9); let y = 1.0 + 5.8 * rnd(i, seed: 11); dot(u, X(x), Y(y), r: 7, fill: rgb("#F4A6A6")) }
  // 白色等高线（椭圆）
  draw.circle(P(u, X(4.4), Y(7.8)), radius: 150 * u, fill: none, stroke: 2pt + white)
  draw.circle(P(u, X(1.0), Y(3.8)), radius: 130 * u, fill: none, stroke: 2pt + white)
  // 少量黑色离群点
  for (x, y) in ((4.4, 4.6), (5.2, 5.4), (3.5, 5.2), (6.5, 4.6), (2.4, 6.2), (1.4, 6.0), (4.8, 1.5), (3.0, 3.6), (5.8, 2.0)) {
    dot(u, X(x), Y(y), r: 5.4, fill: black)
  }
})
