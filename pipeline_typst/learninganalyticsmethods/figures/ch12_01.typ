// 图 12.1 马尔可夫模型示意：$Y_1$ 到 $Y_4$ 的链式依赖
#set page(width: 400pt, height: 49.84pt, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let S = 400.0 / 915
#let P(x, y) = (x * S * 1pt, -y * S * 1pt)
#let F(n) = n * S * 1pt
#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(915, 114), fill: white, stroke: none)
  draw.circle(P(150, 58), radius: F(36), fill: white, stroke: 1pt + black)
  draw.content(P(150, 58), text(size: F(26), fill: black)[$Y_1$], anchor: "center")
  draw.line(P(188, 58), P(322, 58), stroke: 1.2pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.circle(P(360, 58), radius: F(36), fill: white, stroke: 1pt + black)
  draw.content(P(360, 58), text(size: F(26), fill: black)[$Y_2$], anchor: "center")
  draw.line(P(398, 58), P(532, 58), stroke: 1.2pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.circle(P(570, 58), radius: F(36), fill: white, stroke: 1pt + black)
  draw.content(P(570, 58), text(size: F(26), fill: black)[$Y_3$], anchor: "center")
  draw.line(P(608, 58), P(742, 58), stroke: 1.2pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.circle(P(780, 58), radius: F(36), fill: white, stroke: 1pt + black)
  draw.content(P(780, 58), text(size: F(26), fill: black)[$Y_4$], anchor: "center")
})
