// =====================================================================
// 图 6.3 —— V(x^3 + y^3 + 1) ⊂ A_CC^2 的实点图像（CeTZ 手绘）
// 原图：fig-43.png（422×423 px）—— 单调下降的蓝灰色三次曲线 + 坐标轴。
// 拟合：原点 (211,211)，96 px/单位；曲线 y = -(x^3+1)^(1/3)，在 (-1,0) 处有竖直切线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 422
#let Wp = 422
#let Hp = 423
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-axis = rgb("#777777")
#let s = 96
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(4, 211), P(418, 211), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(211, 4), P(211, 418), stroke: (paint: c-axis, thickness: 0.75pt))
  // 采样 x_pixel → X = (x-211)/96，y_pixel = 211 + 96*(X^3+1)^(1/3)
  let pts = range(0, 281).map(i => {
    let px = 8 + 400 * i / 280
    let X = (px - 211) / s
    let v = X * X * X + 1
    let Y = if v < 0 { -calc.pow(-v, 0.3333333) } else { calc.pow(v, 0.3333333) }
    (px, 211 + s * Y)
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
})
