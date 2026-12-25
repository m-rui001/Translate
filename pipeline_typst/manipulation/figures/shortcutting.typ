// =====================================================================
// shortcutting —— 路径捷径化（PRM 图节点 1–15、红色障碍物、q_start/q_goal）
// 原图：pipeline_typst/manipulation/figures/shortcutting.png（591×283 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 591
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 283 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(591, 283), fill: white, stroke: none)

  // 红色矩形障碍物
  draw.rect(P(253, 54), P(345, 235), fill: rgb("#ff0000"), stroke: 1pt)

  // 节点坐标
  let nodes = (
    ("start", 60, 158), ("goal", 564, 183),
    ("1", 99, 22), ("2", 99, 11), ("3", 156, 189), ("4", 142, 139),
    ("5", 108, 246), ("6", 194, 60), ("7", 227, 221), ("8", 305, 22),
    ("9", 227, 112), ("10", 468, 61), ("11", 363, 126), ("12", 388, 197),
    ("13", 274, 272), ("14", 485, 159), ("15", 540, 98),
  )
  let pos = (:)
  for (n, x, y) in nodes { pos.insert(n, (x, y)) }

  // 边
  let edges = (
    ("start", "1"), ("1", "2"), ("2", "6"), ("6", "9"), ("6", "8"),
    ("8", "10"), ("10", "11"), ("11", "12"), ("11", "14"), ("14", "15"),
    ("15", "goal"), ("start", "3"), ("4", "3"), ("5", "3"), ("3", "7"),
    ("7", "13"),
  )
  for (a, b) in edges {
    let p = pos.at(a)
    let q = pos.at(b)
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: 0.9pt)
  }

  // 节点圆点
  let blue = rgb("#0018e8")
  for (n, x, y) in nodes {
    let c = if n == "start" or n == "goal" { blue } else { black }
    draw.circle(P(x, y), radius: 4.8 * u * 1cm, fill: c, stroke: none)
  }

  // 编号标注
  for (n, lx, ly) in (
    ("1", 0, 74), ("2", 99, 8), ("6", 186, 48), ("9", 219, 105),
    ("8", 305, 7), ("10", 468, 48), ("11", 363, 114), ("12", 388, 185),
    ("14", 485, 147), ("15", 540, 86), ("7", 227, 209), ("13", 274, 272),
    ("3", 166, 178), ("4", 136, 129), ("5", 103, 236),
  ) {
    draw.content(P(lx, ly), text(size: 8.5pt)[#n], anchor: "center")
  }
  draw.content(P(32, 183), text(size: 10pt)[$q_"start"$], anchor: "center")
  draw.content(P(544, 213), text(size: 10pt)[$q_"goal"$], anchor: "center")
})
