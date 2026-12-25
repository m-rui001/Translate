// 图 4.5：两个相同图结构由两条边连接（用于说明图乘积/耦合）
#set page(width: 15cm, height: 7.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1244.0
#let PH = 651.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 绘制一个十节点图：左/右各节点及中部四个节点，边按原图连接
#let draw-graph(dx) = {
  let n = (
    (265 + dx, 30),   // 0 顶部
    (40 + dx, 185),   // 1 左上
    (500 + dx, 185),  // 2 右上
    (165 + dx, 320),  // 3 内左
    (365 + dx, 320),  // 4 内右
    (265 + dx, 228),  // 5 内上
    (265 + dx, 420),  // 6 内下
    (40 + dx, 470),   // 7 左下
    (500 + dx, 470),  // 8 右下
    (265 + dx, 600),  // 9 底部
  )
  let edges = (
    (0, 1), (0, 2), (1, 5), (2, 5), (1, 3), (2, 4),
    (3, 4), (3, 5), (4, 5), (3, 6), (4, 6), (5, 6),
    (7, 3), (8, 4), (7, 6), (8, 6), (7, 9), (8, 9), (6, 9),
    (0, 2), (7, 8),
  )
  for (a, b) in edges {
    draw.line(P(..n.at(a)), P(..n.at(b)), stroke: 0.8pt)
  }
  for p in n {
    draw.circle(P(..p), radius: 9 * u, fill: black)
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  draw-graph(0)
  draw-graph(660)
  // 连接两个图的两条边
  draw.line(P(500, 185), P(668, 185), stroke: 1.0pt, mark: (both: "stealth", fill: black, scale: 0.6))
  draw.line(P(500, 470), P(668, 470), stroke: 1.0pt, mark: (both: "stealth", fill: black, scale: 0.6))
})
