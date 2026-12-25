// 原图：figures/ch18_27.png（473×311px）。所有学生（All Units）的 ONA 汇总小图：
// 顶部标题 “All Units”，淡红粗带为平均网络、中央黑色点云为个体点；左右标签在原图截图边缘被裁切。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 473
#let H = 311
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 311 / 473 * 1cm, margin: 0pt, fill: white)

#let N = (
  Collab: (150, 52), Client: (168, 96), Data: (186, 128), DR: (162, 178),
  TC: (48, 150), Perf: (262, 158),
)
#let edges = (
  ("TC", "DR", 0.45), ("TC", "Data", 0.3), ("TC", "Perf", 0.55), ("TC", "Collab", 0.3),
  ("DR", "Data", 0.35), ("DR", "Perf", 0.4), ("DR", "Collab", 0.32), ("Data", "Collab", 0.42),
  ("Perf", "Client", 0.55), ("Client", "Collab", 0.38), ("DR", "Client", 0.35),
)

#context canvas({
  BG(P, W, H)
  draw.content(P(W / 2, 10), text(font: "Arial", size: 13 * 14.0 / W * 28.35 * 1pt, weight: "bold", fill: rgb("#222222"))[全部单元], padding: 0pt)
  draw.line(P(5, 164), P(469, 164), stroke: 0.8pt + rgb("#555555"))
  draw.line(P(198, 26), P(198, 307), stroke: 0.8pt + rgb("#555555"))
  for e in edges {
    let (a, b, w) = e
    let pa = N.at(a)
    let pb = N.at(b)
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: 0.5pt + rgb("#888888").transparentize(70%))
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: (20 * w * u * 1cm) + rgb("#e85060").transparentize(70%))
  }
  for (k, n) in N {
    let (x, y) = n
    let r = if k == "TC" { 7.0 } else if k == "Perf" { 6.0 } else { 4.5 }
    draw.circle(P(x, y), radius: r * u * 1cm, fill: rgb("#2b2b3a"), stroke: none)
    draw.circle(P(x, y), radius: r * 0.36 * u * 1cm, fill: rgb("#e8a0a8"), stroke: none)
  }
  // 标签（左右两端按原图裁切/截断）
  let fs = 9.5 * 14.0 / W * 28.35 * 1pt
  draw.content(P(148, 42), text(font: "Arial", size: fs, fill: rgb("#333333"))[Collaboration], padding: 0pt)
  draw.content(P(170, 88), text(font: "Arial", size: fs, fill: rgb("#333333"))[Client.and.Consultant.Requests], padding: 0pt)
  draw.content(P(190, 122), text(font: "Arial", size: fs, fill: rgb("#333333"))[Data], padding: 0pt)
  draw.content(P(158, 168), text(font: "Arial", size: fs, fill: rgb("#333333"))[Design.Reasoning], padding: 0pt)
  draw.content(P(8, 142), text(font: "Arial", size: fs, fill: rgb("#333333"))[echnical.Constraints], anchor: "west", padding: 0pt)
  draw.content(P(272, 170), text(font: "Arial", size: fs, fill: rgb("#333333"))[Performance Param], anchor: "west", padding: 0pt)
  // 中央黑色点云
  let pts = ((150,130),(160,124),(170,132),(180,126),(165,140),(175,144),(185,136),(155,150),(168,154),(178,150),(188,146),(162,116),(172,112),(182,120),(148,142),(186,156),(176,160),(154,158))
  for pt in pts {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 2.0 * u * 1cm, fill: rgb("#111111"), stroke: none)
  }
  // 右上图例
  draw.rect(P(410, 34), P(418, 26), fill: rgb("#111111"), stroke: none)
  draw.content(P(423, 30), text(font: "Arial", size: fs, fill: rgb("#222222"))[Mean], anchor: "west", padding: 0pt)
  draw.line(P(408, 44), P(418, 44), stroke: 1pt + rgb("#111111"))
  draw.content(P(423, 44), text(font: "Arial", size: fs, fill: rgb("#222222"))[Conf. Int.], anchor: "west", padding: 0pt)
})
