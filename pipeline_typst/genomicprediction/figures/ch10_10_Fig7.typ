// 图 10.7：ReLU 激活函数 f(x) = max(0, x)
#import "../fig_common.typ": *
#let W = 1383
#let H = 571
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：原点 (660,390)；x∈[-10,10]→30..1350；y∈[-5,5]
  draw.line(P(30, 390), P(1350, 390), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1332, 376), (1356, 390), (1332, 404)), fill: black, stroke: none, close: true)
  draw.line(P(660, 550), P(660, 10), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((646, 28), (660, 5), (674, 28)), fill: black, stroke: none, close: true)
  draw.content(P(1330, 350), text(size: 18pt, "f(x)"), anchor: "center", padding: 0pt)
  draw.content(P(690, 40), text(size: 18pt, "x"), anchor: "center", padding: 0pt)
  // ReLU 折线
  draw.line(P(30, 390), P(660, 390), P(1150, 80), stroke: (paint: rgb("#1f4e9a"), thickness: 6pt))
})
