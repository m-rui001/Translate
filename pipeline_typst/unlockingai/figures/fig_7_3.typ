// =====================================================================
// 图 7.3  团（clique）与极大团（maximum clique）示意
// 原图：fig_7_3.png（728×345 px）。两个 7 节点图：左图蓝色节点构成团，
// 右图绿色节点构成极大团；底部图例框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 728
#let H = 345
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#166b95")
#let green = rgb("#149b78")
#let dark = rgb("#455a64")

// 一个 7 节点图：节点坐标（同一拓扑）
#let nodes = ((195, 55), (282, 55), (92, 118), (242, 118), (282, 150), (92, 212), (195, 212))
// 团内边（5 节点：左上、右上、中、右中、底中）
#let clique = ((0, 1), (0, 2), (0, 3), (1, 3), (1, 4), (2, 3), (3, 4), (3, 6), (4, 6), (2, 5), (3, 5))
// 所有边（含非团边）
#let others = ((2, 5), (4, 6))

#canvas({
  draw.rect(P(0, 0), P(728, 345), fill: white, stroke: none)
  // 左图：蓝色团
  let offx = 0
  for (a, b) in clique {
    let pa = nodes.at(a); let pb = nodes.at(b)
    draw.line(P(offx + pa.at(0), pa.at(1)), P(offx + pb.at(0), pb.at(1)), stroke: 1.4pt + luma(90))
  }
  let blue-nodes = (0, 1, 3, 4, 6)
  for (i, p) in nodes.enumerate() {
    let is-blue = i in blue-nodes
    draw.circle(P(offx + p.at(0), p.at(1)), radius: 22 * u, fill: if is-blue { blue } else { dark }, stroke: none)
  }
  // 右图：绿色极大团（同一拓扑，偏移 +330）
  let offx2 = 330
  for (a, b) in clique {
    let pa = nodes.at(a); let pb = nodes.at(b)
    draw.line(P(offx2 + pa.at(0), pa.at(1)), P(offx2 + pb.at(0), pb.at(1)), stroke: 1.4pt + luma(90))
  }
  for (i, p) in nodes.enumerate() {
    let is-green = i in (0, 1, 3, 2, 6)
    draw.circle(P(offx2 + p.at(0), p.at(1)), radius: 22 * u, fill: if is-green { green } else { dark }, stroke: none)
  }
  // 底部图例框
  draw.rect(P(14, 272), P(714, 332), fill: white, stroke: 1.1pt + black)
  draw.circle(P(72, 302), radius: 14 * u, fill: blue, stroke: none)
  draw.content(P(96, 302), text(size: 12pt)[构成团的节点], anchor: "west")
  draw.circle(P(402, 302), radius: 14 * u, fill: green, stroke: none)
  draw.content(P(426, 302), text(size: 12pt)[构成最大团的节点], anchor: "west")
})
