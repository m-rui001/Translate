// 原图：figures/ch18_29.png（801×842px）。把新手数据投影到专家空间（novice data into expert space）。
// 自定义节点布局：Design.Reasoning 在上、Technical.Constraints 在左下、Data 在右下等；
// 节点圆大小表示度数，红色半透明粗带为连接强度；中央 16 个红色圆点为新手个体点。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 801
#let H = 842
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 842 / 801 * 1cm, margin: 0pt, fill: white)

// 节点：(x, y, 半径, 标签, 锚点, dx, dy)
#let N = (
  DR: (318, 170, 27, "Design.Reasoning", "south", 0, -14),
  Perf: (560, 405, 20, "Performance.Parameters", "south", 8, 6),
  Collab: (510, 440, 11, "Collaboration", "south", 8, -4),
  Client: (360, 520, 18, "Client.and.Consultant.Requests", "east", -10, 0),
  Data: (620, 560, 22, "Data", "west", 10, 0),
  TC: (210, 630, 30, "Technical.Constraints", "south", 0, -16),
)
// 红色粗带 (a, b, weight)
#let edges = (
  ("TC", "DR", 0.28), ("TC", "Data", 0.22), ("TC", "Perf", 0.50), ("TC", "Collab", 0.18),
  ("DR", "Data", 0.38), ("DR", "Perf", 0.30), ("DR", "Collab", 0.30), ("DR", "Client", 0.35),
  ("Data", "Collab", 0.30), ("Perf", "Client", 0.35), ("Client", "Collab", 0.28), ("TC", "Client", 0.20),
)
// 新手个体点（红点）
#let pts = ((357,407),(380,409),(368,428),(380,430),(422,435),(444,440),(434,450),(460,458),(424,462),(353,463),(364,466),(390,492),(251,496),(254,506),(228,586),(242,588))

#context canvas({
  BG(P, W, H)
  draw.content(P(W / 2, 18), text(font: "Arial", size: 15 * 14.0 / W * 28.35 * 1pt, weight: "bold", fill: rgb("#222222"))[novice data into expert space], padding: 0pt)
  // 坐标轴十字
  draw.line(P(5, 440), P(796, 440), stroke: 0.9pt + rgb("#555555"))
  draw.line(P(400, 40), P(400, 837), stroke: 0.9pt + rgb("#555555"))
  // 背景浅灰全连接与红色粗带
  for e in edges {
    let (a, b, w) = e
    let pa = N.at(a)
    let pb = N.at(b)
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: 0.7pt + rgb("#888888").transparentize(65%))
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: (46 * w * u * 1cm) + rgb("#e85060").transparentize(62%))
  }
  // 节点
  for (k, n) in N {
    let (x, y, r, lab, anc, ox, oy) = n
    draw.circle(P(x, y), radius: r * u * 1cm, fill: rgb("#2b2b3a"), stroke: none)
    draw.circle(P(x, y), radius: r * 0.34 * u * 1cm, fill: rgb("#f0a0a8"), stroke: none)
    draw.content(P(x + ox, y + oy), text(font: "Arial", size: 11 * 14.0 / W * 28.35 * 1pt, fill: rgb("#333333"))[#lab], anchor: anc, padding: 0pt)
  }
  // 新手红色点
  for pt in pts {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 4.5 * u * 1cm, fill: rgb("#e03a3a"), stroke: none)
  }
})
