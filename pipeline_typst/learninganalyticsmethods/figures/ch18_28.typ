// 原图：figures/ch18_28.png（646×429px）。所有学生（All Units）的 ONA 汇总图：
// 自定义六节点布局（Collaboration 在上、Design.Reasoning 在左下、Performance 在右下），
// 淡红粗带为平均网络，中央黑色点云为个体点；右上角为 Mean / Conf. Int. 图例。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 646
#let H = 429
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 429 / 646 * 1cm, margin: 0pt, fill: white)

// 本图专用节点坐标（像素）与标签偏移/锚点
#let N = (
  Collab: (200, 57, "Collaboration", "south", 0, -10, 10.0),
  Client: (240, 116, "Client.and.Consultant.Requests", "west", 8, 0, 9.2),
  Data: (248, 150, "Data", "west", 8, 0, 10.0),
  TC: (43, 174, "Technical.Constraints", "south", 0, -10, 9.6),
  DR: (195, 206, "Design.Reasoning", "east", -8, 0, 9.6),
  Perf: (336, 204, "Performance.Parameters", "south", 8, 4, 9.6),
)
// 红色粗带 (a, b, weight)
#let edges = (
  ("TC", "DR", 0.45), ("TC", "Data", 0.28), ("TC", "Perf", 0.55), ("TC", "Collab", 0.30),
  ("DR", "Data", 0.35), ("DR", "Perf", 0.40), ("DR", "Collab", 0.32), ("Data", "Collab", 0.42),
  ("Perf", "Client", 0.55), ("Client", "Collab", 0.38), ("DR", "Client", 0.35),
  ("Perf", "Data", 0.25), ("Client", "Data", 0.2), ("Collab", "Perf", 0.22),
)

#context canvas({
  BG(P, W, H)
  draw.content(P(W / 2, 12), text(font: "Arial", size: 13.5 * 14.0 / W * 28.35 * 1pt, weight: "bold", fill: rgb("#222222"))[全部单元], padding: 0pt)
  draw.line(P(5, 226), P(641, 226), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(272, 5), P(272, 424), stroke: 0.8pt + rgb("#555555"))
  // 背景浅灰全连接
  for e in edges {
    let (a, b, w) = e
    let pa = N.at(a)
    let pb = N.at(b)
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: 0.5pt + rgb("#888888").transparentize(70%))
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: (24 * w * u * 1cm) + rgb("#e85060").transparentize(70%))
  }
  // 节点与标签
  for (k, n) in N {
    let (x, y, lab, anc, ox, oy, fpx) = n
    let r = if k == "TC" { 10.0 } else if k == "Perf" { 8.0 } else if k == "DR" { 7.0 } else { 6.0 }
    draw.circle(P(x, y), radius: r * u * 1cm, fill: rgb("#2b2b3a"), stroke: none)
    draw.circle(P(x, y), radius: r * 0.36 * u * 1cm, fill: rgb("#e8a0a8"), stroke: none)
    draw.content(P(x + ox, y + oy), text(font: "Arial", size: fpx * 14.0 / W * 28.35 * 1pt, fill: rgb("#333333"))[#lab], anchor: anc, padding: 0pt)
  }
  // 中央黑色个体点云
  let pts = ((176,168),(185,160),(195,170),(205,162),(188,178),(198,182),(210,172),(180,190),(190,196),(202,192),(214,188),(186,150),(196,146),(206,154),(172,182),(212,200),(200,206),(178,204))
  for pt in pts {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 2.8 * u * 1cm, fill: rgb("#111111"), stroke: none)
  }
  // 右上角图例
  draw.rect(P(556, 44), P(566, 34), fill: rgb("#111111"), stroke: none)
  draw.content(P(572, 39), text(font: "Arial", size: 10 * 14.0 / W * 28.35 * 1pt, fill: rgb("#222222"))[Mean], anchor: "west", padding: 0pt)
  draw.line(P(556, 60), P(566, 60), stroke: 1pt + rgb("#111111"))
  draw.content(P(572, 60), text(font: "Arial", size: 10 * 14.0 / W * 28.35 * 1pt, fill: rgb("#222222"))[Conf. Int.], anchor: "west", padding: 0pt)
})
