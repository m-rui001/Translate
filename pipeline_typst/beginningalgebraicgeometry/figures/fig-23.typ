// =====================================================================
// 图 2.4 —— 双曲线 V(xy - 1) 在 R 上的两个实分支（CeTZ 手绘）
// 原图：fig-23.png（491×491 px）—— 蓝灰色双曲线 + 灰色坐标轴。
// 拟合：中心 (245,245)，xy = 1 的像素比例为 s^2 = 58.3^2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 491
#let Wp = 491
#let Hp = 491
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-axis = rgb("#777777")
// 双曲线参数：X = t, Y = 1/t，像素 = 中心 + s*(X, -Y)
#let s = 58.3
#let branch(t0, t1, n) = range(0, n + 1).map(i => {
  let t = t0 + (t1 - t0) * i / n
  (245 + s * t, 245 - s / t)
})
#let b1 = branch(0.12, 5.5, 200)   // 右支：x>0
#let b2 = branch(-5.5, -0.12, 200) // 左支：x<0
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(4, 245), P(487, 245), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(245, 4), P(245, 487), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(..b1.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
  draw.line(..b2.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
})
