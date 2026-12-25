// 图 10.10：tanh 激活函数 f(x) = tanh(x)
#import "../fig_common.typ": *
#let W = 1383
#let H = 562
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标：x∈[-10,10]→30..1350；y∈[-1.2,1.2]→ y=0 在 290，±1 在 80/500
  draw.line(P(30, 290), P(1350, 290), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1332, 276), (1356, 290), (1332, 304)), fill: black, stroke: none, close: true)
  draw.line(P(660, 540), P(660, 10), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((646, 28), (660, 5), (674, 28)), fill: black, stroke: none, close: true)
  draw.content(P(1330, 250), text(size: 18pt, "f(x)"), anchor: "center", padding: 0pt)
  draw.content(P(690, 40), text(size: 18pt, "x"), anchor: "center", padding: 0pt)
  draw.line(P(660, 80), P(1350, 80), stroke: (paint: rgb("#cccccc"), thickness: 0.8pt, dash: (4pt, 3pt)))
  draw.line(P(660, 500), P(1350, 500), stroke: (paint: rgb("#cccccc"), thickness: 0.8pt, dash: (4pt, 3pt)))
  let pts = range(41).map(i => {
    let xv = -10 + 20 * i / 40
    let yv = calc.tanh(xv)
    (660 + xv * 66, 290 - yv * 210)
  })
  poly(P, pts, color: rgb("#1f4e9a"), w: 6pt, stroke: rgb("#1f4e9a"))
})
