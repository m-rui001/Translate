// =====================================================================
// 图 1.2(b) —— 结点曲线 V(y^2 - x^3 - x^2)（CeTZ 手绘）
// 原图：fig-15.png（422×421 px）—— 带结点的环状三次曲线 + 坐标轴。
// 参数方程：X = t^2 - 1, Y = t(t^2 - 1)（结点在原点，环在左侧）；
// 像素映射：原点 (210,210)，x 方向 201 px/单位，y 方向 201 px/单位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 422
#let Wp = 422
#let Hp = 421
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b4")
#let c-axis = rgb("#777777")
#let curve = {
  let pts = ()
  for i in range(0, 361) {
    let t = -1.33 + 2.66 * i / 360
    let X = t * t - 1
    let Y = t * (t * t - 1)
    pts.push((210 + 201 * X, 210 - 201 * Y))
  }
  pts
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(3, 210), P(417, 210), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(210, 3), P(210, 417), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
})
