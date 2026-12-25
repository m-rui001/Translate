// T 细胞数据 PCA 碎石图（柱 + 折线，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.67cm, height: 11.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.67 / 560
#let X(v) = 112 + v * 44
#let Y(v) = 490 - v * 390 / 68
#context canvas({
  bg(u, 560, 560)
  rect(u, 86, 20, 540, 512, fill: white, stroke: 0.8pt + rgb("#CCCCCC"))
  // 网格
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60")) {
    ln(u, 86, Y(v), 540, Y(v), stroke: 0.5pt + rgb("#EBEBEB"))
    txt(u, 78, Y(v), lab, size: 13pt, anchor: "east")
  }
  for i in range(1, 11) {
    ln(u, X(i), 20, X(i), 512, stroke: 0.5pt + rgb("#EBEBEB"))
    txt(u, X(i), 528, str(i), size: 13pt)
  }
  txt(u, 315, 548, "维度", size: 16pt)
  txtr(u, 34, 265, "解释方差百分比", size: 16pt)
  let vals = (64.0, 11.0, 5.0, 4.0, 3.0, 2.6, 2.2, 2.0, 1.8, 1.5)
  for i in range(10) {
    let cx = X(i + 1)
    draw.rect(P(u, cx - 18, Y(0)), P(u, cx + 18, Y(vals.at(i))), fill: rgb("#4682B4"), stroke: none)
  }
  // 黑色折线与圆点
  let pts = (); for i in range(10) { pts.push((X(i + 1), Y(vals.at(i)))) }
  pl(u, pts, stroke: 1.8pt + black)
  for (px, py) in pts { dot(u, px, py, r: 5.0, fill: black) }
})
