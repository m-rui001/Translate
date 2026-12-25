// 图 10.8：Leaky ReLU 激活函数（α = 0.1）
#import "../fig_common.typ": *
#let W = 1384
#let H = 537
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.line(P(30, 360), P(1350, 360), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1332, 346), (1356, 360), (1332, 374)), fill: black, stroke: none, close: true)
  draw.line(P(660, 520), P(660, 10), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((646, 28), (660, 5), (674, 28)), fill: black, stroke: none, close: true)
  draw.content(P(1330, 320), text(size: 18pt, "f(x)"), anchor: "center", padding: 0pt)
  draw.content(P(690, 40), text(size: 18pt, "x"), anchor: "center", padding: 0pt)
  draw.content(P(420, 250), text(size: 16pt, "α = 0.1"), anchor: "center", padding: 0pt)
  // 折线：x<0 时 y=0.1x，x>0 时 y=x
  draw.line(P(60, 420), P(660, 360), P(1150, 60), stroke: (paint: rgb("#1f4e9a"), thickness: 6pt))
})
