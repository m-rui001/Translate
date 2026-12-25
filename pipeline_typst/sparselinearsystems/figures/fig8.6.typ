// =====================================================================
// 图 8.6 —— 角点顶点连续排序示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.6.png（403×288 px）
//
// 内容：一个 3×4 的网格图。四个角点（左上、右上、左下、右下）为红色，
// 它们的度均为 2；算法 8.2 的第一步会连续地把这四个角点排序。
// 其余顶点为白色，所有顶点均无编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 403
#let H = 288
#let u = 9.5 / W
#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let red = rgb("#D6271E")

// 3 行 × 4 列网格的节点中心（取自原图）
#let xs = (36, 146, 256, 366)
#let ys = (34, 144, 254)
#let r = 17

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 先画全部水平、竖直边
  for y in ys {
    for i in range(3) {
      draw.line(P(xs.at(i), y), P(xs.at(i + 1), y), stroke: 1.1pt + ink)
    }
  }
  for x in xs {
    for j in range(2) {
      draw.line(P(x, ys.at(j)), P(x, ys.at(j + 1)), stroke: 1.1pt + ink)
    }
  }
  // 再画节点：四角为红色实心圆，其余为白色实心圆（均带黑边）
  for j in range(3) {
    for i in range(4) {
      let corner = (j == 0 or j == 2) and (i == 0 or i == 3)
      draw.circle(P(xs.at(i), ys.at(j)), radius: r * u,
        fill: if corner { red } else { white }, stroke: 1.2pt + ink)
    }
  }
})
