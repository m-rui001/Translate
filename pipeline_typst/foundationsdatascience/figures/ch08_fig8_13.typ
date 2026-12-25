// 图 8.13：按顶点随机与按边随机到达顶点的度数分布差异（文字 + 左图）
#set page(width: 16cm, height: 4.71cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1906.0
#let PH = 561.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左侧两个圆及箭头
  draw.circle(P(295, 160), radius: 62 * u, stroke: 1.2pt)
  draw.circle(P(295, 430), radius: 62 * u, stroke: 1.2pt)
  // 第一个圆：一条水平箭头从左侧指向
  draw.line(P(20, 160), P(225, 160), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.8))
  // 第二个圆：两条斜箭头从左上、左下指向
  draw.line(P(20, 300), P(230, 405), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.line(P(20, 520), P(230, 455), stroke: 1.6pt, mark: (end: "stealth", fill: black, scale: 0.8))

  // 右侧段落（按原图换行）
  draw.content(P(420, 10), anchor: "north-west", text(size: 9pt)[
    Consider a graph in which half of the vertices are degree one and half \
    are degree two. If a vertex is selected at random, it is equally likely to be \
    degree one or degree two. However, if we select an edge at random and \
    walk to a random endpoint, the vertex is twice as likely to be degree \
    two as degree one. In many graph algorithms, a vertex is reached \
    by randomly selecting an edge and traversing the edge to reach an \
    endpoint. In this case, the probability of reaching a degree $i$ vertex is \
    proportional to $i lambda_i$ where $lambda_i$ is the fraction of vertices that are degree \
    $i$.
  ])
})
