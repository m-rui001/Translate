// =====================================================================
// 图 2.2 —— 仿射簇 X = X_1 ∪ X_2 ∪ X_3 的实图像（CeTZ 手绘）
// 原图：fig-21.png（491×307 px）—— 蓝色抛物线、橙色水平直线、紫色孤立点。
// 拟合：抛物线顶点在 (245,287)：y = 287 - 0.00487 (x-245)^2；
//       橙色直线 y = 153；紫色点在 (364,88)，半径约 10 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 491
#let Wp = 491
#let Hp = 307
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-orange = rgb("#e09b24")
#let c-axis = rgb("#777777")
#let c-purple = rgb("#7030a0")
#let para = range(0, 231).map(i => {
  let x = 9 + 474 * i / 230
  let y = 287 - 0.00487 * calc.pow(x - 245, 2)
  (x, calc.max(8, y))
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(4, 287), P(487, 287), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(245, 4), P(245, 302), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(..para.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
  draw.line(P(10, 153), P(480, 153), stroke: (paint: c-orange, thickness: 3.0pt))
  draw.circle(P(364, 88), radius: 5.8 * u, fill: c-purple, stroke: none)
})
