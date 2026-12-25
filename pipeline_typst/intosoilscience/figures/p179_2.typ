// 图：八面体的球棍与几何轮廓组合模型
// 原图：figures/p179_2.jpg（176×180 px）
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 6
#let PW = 176
#let PH = 180
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let T = (89, 18)
  let B = (89, 166)
  let L = (15, 84)
  let R = (158, 84)
  let F = (135, 111)
  let K = (68, 62)
  let C = (85, 86)
  // 可见实线棱
  for (a, b) in ((T, L), (T, R), (T, F), (L, B), (R, B), (B, F), (L, R), (R, F), (F, L)) {
    draw.line(P(..a), P(..b), stroke: 1.4pt + black)
  }
  // 被遮挡的虚线棱
  for (a, b) in ((L, K), (K, R), (K, F), (K, B), (T, K)) {
    draw.line(P(..a), P(..b), stroke: (paint: rgb(170, 170, 170), thickness: 0.9pt, dash: (2pt, 1.4pt)))
  }
  // 顶点小球
  for v in (T, B, L, R, F, K) {
    draw.circle(P(..v), radius: 4 * u, fill: black, stroke: none)
  }
  // 中心红色球
  draw.circle(P(..C), radius: 9.5 * u, fill: rgb(200, 20, 30), stroke: 0.5pt + rgb(120, 0, 10))
  draw.circle(P(C.at(0) - 3, C.at(1) - 3), radius: 3.8 * u, fill: rgb(255, 160, 160).transparentize(40%), stroke: none)
})
