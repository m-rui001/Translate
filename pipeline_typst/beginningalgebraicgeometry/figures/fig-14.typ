// =====================================================================
// 图 1.2(a) —— 单位圆 V(x^2+y^2-1)（CeTZ 手绘）
// 原图：fig-14.png（421×421 px）—— 蓝灰色圆周 + 灰色坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 421
#let Wp = 421
#let Hp = 421
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b4")
#let c-axis = rgb("#777777")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(3, 210), P(417, 210), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(210, 3), P(210, 417), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.circle(P(210, 210), radius: 156 * u, stroke: (paint: c-blue, thickness: 3.2pt))
})
