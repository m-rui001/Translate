// SVD 矩阵分解示意（标准化后的行/列比例与总体量，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.0 / 720
// 单元格数值矩阵（3×4）与行/列宽高（按原图比例）
#let vals = ((780, 936, 1300, 728), (75, 90, 125, 70), (540, 648, 900, 504))
#let cols = (rgb("#8CA64F"), rgb("#3EC1B2"), rgb("#5B93D4"), rgb("#C57FC8"))
#let xs = ((176, 258), (266, 368), (378, 520), (530, 612))
#let row-y = ((255, 497), (507, 535), (545, 700))
#let rowtot = (0.8, 0.1, 0.6)
#let coltot = (0.4, 0.5, 0.7, 0.4)
#let corner = "2348.2"
#context canvas({
  bg(u, 720, 900)
  txt(u, 365, 128, "v", size: 20pt)
  // 顶部列标签 v1..v4
  for c in range(4) { let cx = (xs.at(c).at(0) + xs.at(c).at(1)) / 2; txt(u, cx, 168, "v" + str(c + 1), size: 14pt) }
  // 顶部表头格子（列合计）
  draw.rect(P(u, 105, 196), P(u, 165, 242), fill: white, stroke: 1.2pt + black)
  for c in range(4) {
    let (a, b) = xs.at(c)
    draw.rect(P(u, a, 196), P(u, b, 242), fill: white, stroke: 1.2pt + black)
    if coltot != none { txt(u, (a + b) / 2, 219, coltot.at(c), size: 14pt) }
  }
  if corner != none { txt(u, 122, 206, corner, size: 12pt) }
  // 三行 u1/u2/u3
  for r in range(3) {
    let (y0, y1) = row-y.at(r)
    draw.rect(P(u, 108, y0), P(u, 165, y1), fill: white, stroke: 1.2pt + black)
    if rowtot != none { txt(u, 136, (y0 + y1) / 2, rowtot.at(r), size: 14pt) }
    for c in range(4) {
      let (a, b) = xs.at(c)
      draw.rect(P(u, a, y0), P(u, b, y1), fill: cols.at(c), stroke: 1.2pt + black)
      txt(u, (a + b) / 2, (y0 + y1) / 2, str(vals.at(r).at(c)), size: (if r == 1 { 13pt } else { 16pt }))
    }
  }
  // 左侧 u 与行标签
  txt(u, 44, 450, "u", size: 20pt)
  txt(u, 72, 358, "u1", size: 14pt)
  txt(u, 72, 515, "u2", size: 14pt)
  txt(u, 72, 610, "u3", size: 14pt)
})
