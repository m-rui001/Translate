// =====================================================================
// 图 1.1 —— 抛物线 y = x^2 的实数点集（CeTZ 手绘）
// 原图：fig-13.png（422×264 px）—— 蓝灰色抛物线 + 灰色坐标轴。
// 拟合：顶点在 (211,247)，开口向上 y = 247 - 0.00588 (x-211)^2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 422
#let Wp = 422
#let Hp = 264
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b4")
#let c-axis = rgb("#777777")
// 抛物线采样点（像素坐标）
#let para = range(0, 221).map(i => {
  let x = 8 + 405 * i / 220
  let y = 247 - 0.00588 * calc.pow(x - 211, 2)
  (x, calc.max(4, y))
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(3, 247), P(417, 247), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(211, 4), P(211, 259), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(..para.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.2pt))
})
