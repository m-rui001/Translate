// ============================================================
//  ch5_fig5_5_c —— 图 5.5(c) 六个细胞构成的耦合网络拓扑
//  原图 769×472 px。椭圆形节点：141（深灰，被记录细胞）、
//  156（中心）、153（上）、157（右）、154（右上）、158（下）；
//  灰线连接：141–156、156–153、156–157、157–154、156–158、157–158。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 769
#let H = 472
#let u = 12.0cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let nodes = (
  (141, 150, 236, rgb("#8a8a8a")),
  (156, 380, 236, rgb("#e2e2e2")),
  (153, 380, 104, rgb("#e2e2e2")),
  (157, 618, 236, rgb("#e2e2e2")),
  (154, 618, 104, rgb("#e2e2e2")),
  (158, 380, 368, rgb("#e2e2e2")),
)
#let edges = ((141, 156), (156, 153), (156, 157), (157, 154), (156, 158), (157, 158))

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  // 连线（先画）
  for (a, b) in edges {
    let na = nodes.find(n => n.at(0) == a)
    let nb = nodes.find(n => n.at(0) == b)
    // 从椭圆边缘出发：按方向缩回半径
    let dx = nb.at(1) - na.at(1)
    let dy = nb.at(2) - na.at(2)
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L
    let uy = dy / L
    let ax = na.at(1) + ux * 96
    let ay = na.at(2) + uy * 48
    let bx = nb.at(1) - ux * 96
    let by = nb.at(2) - uy * 48
    draw.line(p-pt(ax, ay, u), p-pt(bx, by, u), stroke: 1.5pt + rgb("#9a9a9a"))
  }
  // 节点
  for (id, cx, cy, col) in nodes {
    p-ellipse(u, cx, cy, 96, 48, fill: col, stroke: 1.6pt + rgb("#5a5a5a"))
    p-text(u, cx, cy, str(id), size: 26pt, fill: rgb("#111111"))
  }
})
