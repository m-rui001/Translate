// =====================================================================
// 图 0.1 —— 单位圆 x^2 + y^2 - 1 = 0 的实数解集（CeTZ 手绘）
// 原图：fig-7.png（422×422 px）—— 蓝灰色圆周 + 灰色坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 422
#let Wp = 422
#let Hp = 422
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b4")
#let c-axis = rgb("#777777")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 坐标轴（穿过原点中心）
  draw.line(P(4, 211), P(418, 211), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(211, 4), P(211, 418), stroke: (paint: c-axis, thickness: 0.75pt))
  // 单位圆：圆心 (211,211)，半径 156 px
  draw.circle(P(211, 211), radius: 156 * u, stroke: (paint: c-blue, thickness: 3.2pt))
})
