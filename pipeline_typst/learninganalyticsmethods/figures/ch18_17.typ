// 原图：figures/ch18_17.png（934×1320px）。FirstGame ONA 点图与平均网络，底部附 plot.ena.ordered.set 调用代码。
// 上半部：散点、均值方块与置信区间（虚线箱）；中部：FirstGame (red) 平均网络（粉色粗带）；
// 底部：R 代码截图（含语法高亮）。原图 18_18 与此完全相同。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 934
#let H = 1320
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 1320 / 934 * 1cm, margin: 0pt, fill: white)

#let pts = (
  (705,60),(608,134),(748,166),(735,213),(684,228),(718,234),(664,240),(648,262),(755,273),
  (584,276),(750,278),(814,292),(685,296),(704,315),(681,324),(672,332),(733,337),(611,340),
  (700,378),(729,387),(744,390),(647,405),(730,418),(614,432),(768,444),(718,512),
)

// 旋转后的 ONA 节点：(x, y, 半径, 标签, 锚点, dx, dy)
#let N = (
  DR: (707, 720, 9.0, "Design.Reasoning", "south", 0, -12),
  TC: (588, 770, 8.5, "Technical.Constraints", "south", -6, -12),
  Client: (666, 872, 5.0, "Client.and.Consultant.Requests", "east", -7, 2),
  Collab: (460, 800, 5.5, "Collaboration", "north-west", -4, -5),
  Perf: (790, 920, 9.0, "Performance.Parameters", "south-east", 4, 8),
  Data: (630, 1010, 9.0, "Data", "east", 8, -2),
)
#let edges = (
  ("TC", "DR", 0.32), ("TC", "Data", 0.33), ("TC", "Perf", 0.54), ("DR", "Data", 0.44),
  ("DR", "Perf", 0.10), ("DR", "Client", 0.36), ("DR", "Collab", 0.06), ("Data", "Perf", 0.20),
  ("Data", "Client", 0.40), ("Perf", "Collab", 0.06),
)

#context canvas({
  BG(P, W, H)
  // ---------- 上部散点 ----------
  ena-title(P, W, H, "points (dots), mean point (square), and confidence interval (box)", y: 22, font-px: 14.0)
  ena-axes(P, 729, 306, 446, 926, 40, 560)
  ena-points(P, u, W, pts, color: rgb("#e03a3a"), r: 4.2)
  draw.rect(P(704, 362), P(766, 314), fill: none, stroke: (paint: rgb("#c82828"), thickness: 1.2pt, dash: "dashed"))
  draw.rect(P(728, 342), P(738, 332), fill: rgb("#c82828"), stroke: none)

  // ---------- 中部平均网络 ----------
  ena-title(P, W, H, "第一局（红）平均网络", y: 472, font-px: 14.0)
  ena-axes(P, 667, 832, 410, 924, 490, 1100)
  let pos = (:)
  for (k, v) in N { pos.insert(k, (v.at(0), v.at(1))) }
  // 背景淡边
  for pr in (("TC","DR"),("TC","Data"),("TC","Perf"),("TC","Client"),("TC","Collab"),("DR","Data"),("DR","Perf"),("DR","Client"),("DR","Collab"),("Data","Perf"),("Data","Client"),("Data","Collab"),("Perf","Client"),("Perf","Collab"),("Client","Collab")) {
    let a = pos.at(pr.at(0)); let b = pos.at(pr.at(1))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 0.5pt + rgb("#888888").transparentize(75%))
  }
  for e in edges {
    let (a, b, w) = e
    let pa = pos.at(a); let pb = pos.at(b)
    draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)), stroke: (26 * w * u * 1cm) + rgb("#e85060").transparentize(55%))
  }
  for (k, v) in N {
    let (x, y, r, lab, anc, ox, oy) = v
    draw.circle(P(x, y), radius: r * u * 1cm, fill: rgb("#2b2b3a"), stroke: none)
    draw.circle(P(x, y), radius: r * 0.34 * u * 1cm, fill: rgb("#f0a0a8"), stroke: none)
    draw.content(P(x + ox, y + oy), text(font: "Arial", size: 10.5 * 14.0 / W * 28.35 * 1pt, fill: rgb("#333333"))[#lab], anchor: anc, padding: 0pt)
  }

  // ---------- 底部代码截图 ----------
  let mono = "Consolas"
  let fpx = 17.0 * 14.0 / W * 28.35 * 1pt
  let blue = rgb("#2b3fa0")
  let green = rgb("#1e8a4a")
  let black = rgb("#1a1a1a")
  let y0 = 1128
  let lh = 30
  // 第一行（字符串跨行）
  draw.content(P(8, y0), text(font: mono, size: fpx, fill: black)[ona::plot.ena.ordered.set(set.ona, title = ], anchor: "west", padding: 0pt)
  draw.content(P(400, y0), text(font: mono, size: fpx, fill: green)["points (dots), mean point (squar], anchor: "west", padding: 0pt)
  draw.content(P(8, y0 + lh), text(font: mono, size: fpx, fill: green)[e), and confidence interval"], anchor: "west", padding: 0pt)
  draw.content(P(345, y0 + lh), text(font: mono, size: fpx, fill: black)[ |>], anchor: "west", padding: 0pt)
  draw.content(P(18, y0 + lh * 2), text(font: mono, size: fpx, fill: black)[units(], anchor: "west", padding: 0pt)
  draw.content(P(58, y0 + lh * 3), text(font: mono, size: fpx, fill: black)[points=set.ona\$points\$Condition\$SecondGame,], anchor: "west", padding: 0pt)
  draw.content(P(58, y0 + lh * 4), text(font: mono, size: fpx, fill: black)[points_color = c(], anchor: "west", padding: 0pt)
  draw.content(P(240, y0 + lh * 4), text(font: mono, size: fpx, fill: green)["blue"], anchor: "west", padding: 0pt)
  draw.content(P(290, y0 + lh * 4), text(font: mono, size: fpx, fill: black)[),], anchor: "west", padding: 0pt)
  draw.content(P(58, y0 + lh * 5), text(font: mono, size: fpx, fill: black)[show_mean = TRUE, show_points = TRUE, with_ci = TRUE)], anchor: "west", padding: 0pt)
})
