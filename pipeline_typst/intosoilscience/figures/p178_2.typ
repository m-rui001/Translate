// 图：四面体的球棍与几何轮廓组合模型
// 原图：figures/p178_2.jpg（223×215 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 6.5
#let PW = 223
#let PH = 215
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let T = (94, 22)
  let L = (16, 125)
  let R = (158, 138)
  let B = (48, 170)
  let C = (89, 104)
  // 外部实线棱
  for (a, b) in ((T, L), (T, R), (L, B), (B, R), (L, R)) {
    draw.line(P(..a), P(..b), stroke: 1.6pt + black)
  }
  // 中心到四个顶点的灰色虚线
  for v in (T, L, R, B) {
    draw.line(P(..C), P(..v), stroke: (paint: rgb(150, 150, 150), thickness: 1.1pt, dash: (2pt, 1.5pt)))
  }
  // 四个黑色顶点球
  for v in (T, L, R, B) {
    draw.circle(P(..v), radius: 5 * u, fill: black, stroke: none)
  }
  // 中心红色球
  draw.circle(P(..C), radius: 13 * u, fill: rgb(200, 20, 30), stroke: 0.5pt + rgb(120, 0, 10))
  draw.circle(P(C.at(0) - 4, C.at(1) - 4), radius: 5 * u, fill: rgb(255, 160, 160).transparentize(40%), stroke: none)
})
