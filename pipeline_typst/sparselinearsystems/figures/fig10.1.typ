// =====================================================================
// 图 10.1 —— 8×8 带状 SPD 矩阵的图 $cal(G)(A)$（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig10.1.png（297×148 px）
//
// 内容：2×4 网格图，下行顶点 1,2,3,4，上行顶点 5,6,7,8。每个顶点与其
// 上下、左右相邻顶点相连，对应带状稀疏 SPD 矩阵 $A$ 的邻接图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 297
#let H = 148
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let r = 21

#let xs = (42, 112, 184, 256)
#let ytop = 38
#let ybot = 110

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平边（上行 5-6-7-8，下行 1-2-3-4）
  for i in range(3) {
    draw.line(P(xs.at(i), ytop), P(xs.at(i + 1), ytop), stroke: 1.1pt + ink)
    draw.line(P(xs.at(i), ybot), P(xs.at(i + 1), ybot), stroke: 1.1pt + ink)
  }
  // 竖直边（1-5, 2-6, 3-7, 4-8）
  for x in xs {
    draw.line(P(x, ybot), P(x, ytop), stroke: 1.1pt + ink)
  }
  // 顶点与编号：下行 1..4，上行 5..8
  for i in range(4) {
    draw.circle(P(xs.at(i), ybot), radius: r * u, fill: white, stroke: 1.1pt + ink)
    draw.content(P(xs.at(i), ybot), anchor: "center", text(size: 17pt, fill: ink, font: "Times New Roman")[#(i + 1)])
    draw.circle(P(xs.at(i), ytop), radius: r * u, fill: white, stroke: 1.1pt + ink)
    draw.content(P(xs.at(i), ytop), anchor: "center", text(size: 17pt, fill: ink, font: "Times New Roman")[#(i + 5)])
  }
})
