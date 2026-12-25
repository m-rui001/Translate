// 两组序列点的分布：相同方差但点数不同（ggplot 风格，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 6.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.0 / 496
#let X(v) = 68 + (v + 3) * 46
#let Y(v) = 360 - (v + 3) * 46
#context canvas({
  bg(u, 496, 416)
  gpanel(u, 58, 14, 340, 380, gx: (X(-2), X(0), X(2), X(4)), gy: (Y(-2), Y(0), Y(2), Y(4)))
  gaxis(u, 58, 14, 340, 380,
    xticks: ((X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(-2), "-2"), (Y(0), "0"), (Y(2), "2"), (Y(4), "4")),
    xlab: "x", ylab: "y", xoff: 10, yoff: 4, xlab-off: 24, ylab-off: 32, tick: 10pt, lab: 12pt)
  // 青色大云（seq 2）
  let teal = rgb("#22B8C4")
  for i in range(0, 520) {
    let x = 1.0 + 0.95 * gauss(i, seed: 3); let y = 0.7 + 0.95 * gauss(i, seed: 7)
    if x > -3 and x < 5 and y > -3 and y < 5 { dot(u, X(x), Y(y), r: 2.6, fill: teal) }
  }
  // 红色小云（seq 1）
  let red = rgb("#F8766D")
  for i in range(0, 180) {
    let x = -1.8 + 0.8 * gauss(i, seed: 11); let y = -0.9 + 0.8 * gauss(i, seed: 13)
    if x > -3 and x < 5 and y > -3 and y < 5 { dot(u, X(x), Y(y), r: 2.6, fill: red) }
  }
  // 图例
  txt(u, 420, 130, "seq", size: 11pt)
  draw.rect(P(u, 412, 160), P(u, 440, 186), fill: red, stroke: none)
  txt(u, 448, 173, "1", size: 9pt)
  draw.rect(P(u, 412, 195), P(u, 440, 221), fill: teal, stroke: none)
  txt(u, 448, 208, "2", size: 9pt)
})
