// 图 10.6：线性激活函数 f(x) = x
#import "../fig_common.typ": *
#let W = 1383
#let H = 523
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：x 0 在 690，y 0 在 290；x∈[-10,10] 映射 30..1360；y∈[-5,5]
  draw.line(P(30, 290), P(1360, 290), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1340, 276), (1366, 290), (1340, 304)), fill: black, stroke: none, close: true)
  draw.line(P(690, 500), P(690, 10), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((676, 30), (690, 5), (704, 30)), fill: black, stroke: none, close: true)
  draw.content(P(1340, 250), text(size: 18pt, "f(x)"), anchor: "center", padding: 0pt)
  draw.content(P(720, 40), text(size: 18pt, "x"), anchor: "center", padding: 0pt)
  // 函数线 y = x
  draw.line(P(300, 490), P(1080, 90), stroke: (paint: rgb("#1f4e9a"), thickness: 6pt))
})
