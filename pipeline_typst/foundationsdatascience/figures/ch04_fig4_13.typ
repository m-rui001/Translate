// 图 4.13：马尔可夫链的稳态概率方程示意
#set page(width: 15cm, height: 4.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1227.0
#let PH = 385.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 节点 j（左）与 i（右）
  draw.circle(P(95, 245), radius: 66 * u, fill: white, stroke: 1.1pt)
  draw.circle(P(360, 245), radius: 66 * u, fill: white, stroke: 1.1pt)
  draw.content(P(95, 245), anchor: "center", text(size: 18pt)[$j$])
  draw.content(P(360, 245), anchor: "center", text(size: 18pt)[$i$])

  // j → i 的边与概率标签 p_{ji}
  draw.line(P(161, 235), P(294, 235), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(225, 195), anchor: "center", text(size: 16pt)[$p_(j i)$])

  // i 的自环（上方弧）
  draw.bezier(P(325, 185), P(240, 25), P(445, 25), P(395, 188), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(340, 22), anchor: "center", text(size: 16pt)[$frac(0.85, 2) pi_i$])

  // i 向右的边
  draw.line(P(426, 230), P(515, 230), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(500, 190), anchor: "center", text(size: 16pt)[$frac(0.85, 2) pi_i$])
  // j 与 i 向下的边
  draw.line(P(300, 295), P(265, 360), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(275, 378), anchor: "center", text(size: 15pt)[$0.15 pi_j$])
  draw.line(P(420, 300), P(455, 362), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(485, 370), anchor: "center", text(size: 15pt)[$0.15 pi_i$])

  // 右侧方程
  draw.content(P(690, 140), anchor: "west", text(size: 18pt)[$pi_i = 0.85 pi_j p_(j i) + frac(0.85, 2) pi_i$])
  draw.content(P(690, 280), anchor: "west", text(size: 18pt)[$pi_i = 1.48 pi_j p_(j i)$])
})
