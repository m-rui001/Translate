// 图 12.4 两隐藏状态 HMM（饼图与转换概率）
#set page(width: 400pt, height: 133.33pt, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let S = 400.0 / 900
#let P(x, y) = (x * S * 1pt, -y * S * 1pt)
#let F(n) = n * S * 1pt
#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(900, 300), fill: white, stroke: none)
  draw.circle(P(260, 190), radius: F(52), fill: rgb("#BEBADA"), stroke: 1pt + black)
  draw.content(P(260, 190), text(size: F(18), fill: black)[State 1], anchor: "center")
  draw.circle(P(640, 190), radius: F(52), fill: rgb("#FB8072"), stroke: 1pt + black)
  draw.content(P(640, 190), text(size: F(18), fill: black)[State 2], anchor: "center")
  draw.line(P(316.0, 190.0), P(450.0, 258.4), stroke: 1.3pt + rgb("#2d2d8c"))
  draw.line(P(450.0, 258.4), P(584.0, 190.0), stroke: 1.3pt + rgb("#2d2d8c"), mark: (end: "triangle", fill: black, scale: 0.55))
  draw.content(P(450.0, 216.2), text(size: F(16), fill: black)[0.298], anchor: "center")
  draw.line(P(584.0, 190.0), P(450.0, 121.60000000000001), stroke: 1.3pt + rgb("#2d2d8c"))
  draw.line(P(450.0, 121.60000000000001), P(316.0, 190.0), stroke: 1.3pt + rgb("#2d2d8c"), mark: (end: "triangle", fill: black, scale: 0.55))
  draw.content(P(450.0, 147.8), text(size: F(16), fill: black)[0.198], anchor: "center")
  draw.circle(P(300, 128), radius: F(26), fill: none, stroke: 2.4pt + rgb("#2d2d8c"))
  draw.content(P(332, 112), text(size: F(15), fill: rgb("#2d2d8c"))[0.702], anchor: "center")
  draw.circle(P(680, 128), radius: F(26), fill: none, stroke: 2.4pt + rgb("#2d2d8c"))
  draw.content(P(712, 112), text(size: F(15), fill: rgb("#2d2d8c"))[0.802], anchor: "center")
})
