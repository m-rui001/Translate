// 图 10.9：sigmoid 激活函数 f(x) = 1/(1+e^{-x})
#import "../fig_common.typ": *
#let W = 1383
#let H = 516
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标：x∈[-10,10]→30..1350；y∈[-0.2,1.2]→原图 y 0.0=410, 1.0=75
  draw.line(P(30, 410), P(1350, 410), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1332, 396), (1356, 410), (1332, 424)), fill: black, stroke: none, close: true)
  draw.line(P(660, 495), P(660, 10), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((646, 28), (660, 5), (674, 28)), fill: black, stroke: none, close: true)
  draw.content(P(1330, 370), text(size: 18pt, "f(x)"), anchor: "center", padding: 0pt)
  draw.content(P(690, 40), text(size: 18pt, "x"), anchor: "center", padding: 0pt)
  draw.content(P(700, 90), text(size: 15pt, "1.0"), anchor: "west", padding: 0pt)
  draw.line(P(660, 75), P(1350, 75), stroke: (paint: rgb("#cccccc"), thickness: 0.8pt, dash: (4pt, 3pt)))
  // sigmoid 曲线
  let pts = range(41).map(i => {
    let xv = -10 + 20 * i / 40
    let yv = 1 / (1 + calc.exp(-xv))
    (660 + xv * 66, 410 - yv * 335)
  })
  poly(P, pts, color: rgb("#1f4e9a"), w: 6pt, stroke: rgb("#1f4e9a"))
})
