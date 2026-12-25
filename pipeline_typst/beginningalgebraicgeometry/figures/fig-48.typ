// =====================================================================
// 图 7.4 —— 尖点曲线 V(x^2 - y^3) 在原点处的线性化为整个平面 A^2
// 原图：fig-48.png（491×284 px）—— 关于竖直轴对称的尖点曲线 + 坐标轴。
// 拟合：尖点在 (245,274)，向上开口：y = 274 - 6.9 |x-245|^(2/3)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 491
#let Wp = 491
#let Hp = 284
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-axis = rgb("#777777")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(3, 274), P(488, 274), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(245, 4), P(245, 280), stroke: (paint: c-axis, thickness: 0.75pt))
  let pts = range(0, 321).map(i => {
    let x = 4 + 483 * i / 320
    let y = 274 - 6.9 * calc.pow(calc.abs(x - 245), 2 / 3)
    (x, calc.max(5, y))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
})
