// =====================================================================
// 图 11.1 —— Y_0 = V(1 - xy) 与 X_0 = A^1 \ {0} 之间的拟射影同构
// 原图：fig-72.png（472×472 px）—— 无坐标轴的蓝灰色双曲线两支。
// 拟合：中心 (236,236)，像素比例 s = 47.5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 472
#let Wp = 472
#let Hp = 472
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let s = 47.5
#let branch(t0, t1, n) = range(0, n + 1).map(i => {
  let t = t0 + (t1 - t0) * i / n
  (236 + s * t, 236 - s / t)
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(..branch(0.12, 6.5, 220).map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.2pt))
  draw.line(..branch(-6.5, -0.12, 220).map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.2pt))
})
