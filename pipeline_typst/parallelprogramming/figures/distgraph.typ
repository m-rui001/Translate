// =====================================================================
// 图 11.x  分布式图拓扑示意（每个节点有右邻和下邻）
// 原图：pipeline_typst/parallelprogramming/figures/distgraph.png（263×415 px）
// 3 行 × 2 列圆形节点，编号 0–5 标在节点左上角；
// 每行有向右箭头，每列有向下箭头。
// =====================================================================
#import "../figkit.typ": *

#let W = 6
#let u = W / 263
#let H = 415 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(263, 415), fill: white, stroke: none)

  // 节点坐标（列 x、行 y）
  let xs = (65, 225)
  let ys = (65, 215, 365)
  let r = 21
  // 先画箭头，再画节点（避免线头压到圆上）
  for row in range(3) {
    ln(P(xs.at(0) + r + 2, ys.at(row)), P(xs.at(1) - r - 4, ys.at(row)), thick: 1.4pt, arrow: true, scale: 0.75)
  }
  for col in range(2) {
    for row in range(2) {
      ln(P(xs.at(col), ys.at(row) + r + 2), P(xs.at(col), ys.at(row + 1) - r - 4), thick: 1.4pt, arrow: true, scale: 0.75)
    }
  }
  for row in range(3) {
    for col in range(2) {
      cir(P(xs.at(col), ys.at(row)), r * u, fill: ink, stroke: none)
      tx(P(xs.at(col) - 34, ys.at(row) - 38), str(row * 2 + col), size: 9.5pt)
    }
  }
})
