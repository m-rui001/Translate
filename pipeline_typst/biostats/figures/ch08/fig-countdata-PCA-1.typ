// 计数数据 PCA 得分图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12.8cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.8 / 640
// 坐标：PC1 ∈ [-5,5.5] → x 70..480；PC2 ∈ [-4.5,7] → y 345..15
#let X(v) = 70 + (v + 5.5) * 410 / 11.5
#let Y(v) = 345 - (v + 4.5) * 330 / 11.5
#context canvas({
  bg(u, 640, 400)
  gpanel(u, 58, 12, 490, 350, gx: (X(-5), X(-2.5), X(0), X(2.5), X(5)), gy: (Y(-2.5), Y(0), Y(2.5), Y(5)))
  gaxis(u, 58, 12, 490, 350,
    xticks: ((X(-5), "-5.0"), (X(-2.5), "-2.5"), (X(0), "0.0"), (X(2.5), "2.5"), (X(5), "5.0")),
    yticks: ((Y(-2.5), "-2.5"), (Y(0), "0.0"), (Y(2.5), "2.5"), (Y(5), "5.0")),
    xlab: "PC1: 58% variance", ylab: "PC2: 30% variance", xoff: 14, yoff: 8, xlab-off: 42, ylab-off: 46, tick: 10pt, lab: 12pt)
  // 五条样本：按组着色
  let cols = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BF7D"), rgb("#00B0F6"))
  let pts = ((6.4, -1.9, 0), (6.6, -3.1, 0), (5.2, 6.8, 1), (-4.2, -3.8, 2), (-5.5, 3.7, 3), (-5.3, 2.4, 3))
  for (x, y, c) in pts { dot(u, X(x), Y(y), r: 4.2, fill: cols.at(c)) }
  // 图例
  let names = ("treated:paired", "treated:single", "untreated:paired", "untreated:single")
  for i in range(4) {
    let yy = 70 + i * 26
    draw.rect(P(u, 512, yy - 8), P(u, 530, yy + 8), fill: cols.at(i), stroke: none)
    txt(u, 538, yy, names.at(i), size: 11pt, anchor: "west")
  }
})
