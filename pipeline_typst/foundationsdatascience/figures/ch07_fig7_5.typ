// 图 7.5：两列节点之间的有向边（带箭头的二分连接）
#set page(width: 10cm, height: 13.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 305.0
#let PH = 417.0
#let u = 10cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 两列节点
  let L = ((45, 35), (45, 140), (45, 275), (45, 400))
  let R = ((250, 35), (250, 140), (250, 275), (250, 400))

  // 边：从左列到右列
  let edges = ((0, 0), (0, 2), (1, 0), (1, 1), (2, 1), (2, 3), (3, 2), (3, 3))
  for (i, j) in edges {
    draw.line(P(..L.at(i)), P(..R.at(j)), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.6))
  }

  // 节点圆（灰色渐变用浅灰近似）
  for p in L + R {
    draw.circle(P(..p), radius: 22 * u, fill: rgb("#cccccc"), stroke: 1.1pt)
  }
})
