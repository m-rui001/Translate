// 图 12.2 HMM 示意：隐藏节点 $Z_1..Z_4$ 与观测节点 $Y_1..Y_4$
#set page(width: 400pt, height: 198.72pt, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let S = 400.0 / 934
#let P(x, y) = (x * S * 1pt, -y * S * 1pt)
#let F(n) = n * S * 1pt
#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(934, 464), fill: white, stroke: none)
  draw.circle(P(127, 150), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.circle(P(127, 340), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.content(P(127, 150), text(size: F(22), fill: black)[$Y_1$], anchor: "center")
  draw.content(P(127, 340), text(size: F(22), fill: black)[$Z_1$], anchor: "center")
  draw.line(P(127, 308), P(127, 182), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.line(P(159, 340), P(319, 340), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.circle(P(351, 150), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.circle(P(351, 340), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.content(P(351, 150), text(size: F(22), fill: black)[$Y_2$], anchor: "center")
  draw.content(P(351, 340), text(size: F(22), fill: black)[$Z_2$], anchor: "center")
  draw.line(P(351, 308), P(351, 182), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.line(P(383, 340), P(544, 340), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.circle(P(576, 150), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.circle(P(576, 340), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.content(P(576, 150), text(size: F(22), fill: black)[$Y_3$], anchor: "center")
  draw.content(P(576, 340), text(size: F(22), fill: black)[$Z_3$], anchor: "center")
  draw.line(P(576, 308), P(576, 182), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.line(P(608, 340), P(768, 340), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
  draw.circle(P(800, 150), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.circle(P(800, 340), radius: F(32), fill: white, stroke: 0.8pt + luma(100))
  draw.content(P(800, 150), text(size: F(22), fill: black)[$Y_4$], anchor: "center")
  draw.content(P(800, 340), text(size: F(22), fill: black)[$Z_4$], anchor: "center")
  draw.line(P(800, 308), P(800, 182), stroke: 1.0pt + black, mark: (end: "triangle", fill: black, scale: 0.55))
})
