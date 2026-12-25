// CD3/CD56 流式数据的 K-means 聚类分区（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
#let X(v) = 90 + v * 120
#let Y(v) = 700 - v * 140
#context canvas({
  bg(u, 640, 720)
  rect(u, 70, 20, 620, 680, fill: white, stroke: 1.4pt + black)
  for v in (0, 1, 2, 3, 4) {
    txt(u, X(v), 702, str(v), size: 14pt)
    txt(u, 62, Y(v), str(v), size: 14pt, anchor: "east")
  }
  txt(u, 345, 732, "CD3", size: 19pt); txtr(u, 26, 350, "CD56", size: 19pt)
  let cols = (rgb("#E41A1C"), rgb("#FF7F00"), rgb("#4DAF4A"), rgb("#377EB8"), rgb("#984EA3"), rgb("#F781BF"))
  // 六个簇：左上、左下、中左、中右、右下、右上
  let centers = ((0.5, 3.6), (0.35, 0.6), (1.6, 1.8), (2.7, 1.5), (3.5, 0.6), (3.3, 3.4))
  let ns = (70, 60, 60, 65, 65, 60)
  for k in range(6) {
    let c = centers.at(k)
    for i in range(ns.at(k)) {
      let x = c.at(0) + 0.32 * gauss(i, seed: 3 + k * 5)
      let y = c.at(1) + 0.32 * gauss(i, seed: 7 + k * 5)
      if x > 0.02 and x < 3.98 and y > 0.02 and y < 3.98 { dot(u, X(x), Y(y), r: 5.0, fill: cols.at(k)) }
    }
  }
  // K-means 分区直线（黑色）
  pl(u, ((0.05, 2.1), (4.0, 2.4)), stroke: 2.2pt + black)
  pl(u, ((1.1, 0.05), (1.3, 4.0)), stroke: 2.2pt + black)
  pl(u, ((2.2, 0.05), (2.45, 4.0)), stroke: 2.2pt + black)
  pl(u, ((3.05, 0.05), (3.25, 4.0)), stroke: 2.2pt + black)
  pl(u, ((2.2, 2.25), (4.0, 2.35)), stroke: 2.2pt + black)
})
