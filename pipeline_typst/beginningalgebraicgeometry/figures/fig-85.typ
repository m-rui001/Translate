// =====================================================================
// 图 12.6 —— 费马三次曲面 V(x_0^3+x_1^3+x_2^3+x_3^3) 的仿射限制与直线 L
// 原图：fig-85.png（418×452 px）—— 橙色曲面（x_0=1 仿射片：1+x^3+y^3+z^3=0）
//       及其上一条蓝色直线 L（x=-1, y=-z）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 418
#let W = 418 * u
#let H = 452 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
// 实立方根
#let cbrt(v) = if v < 0 { -calc.pow(-v, 0.3333333) } else { calc.pow(v, 0.3333333) }
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: ((
      fn: (x, y) => (x, y, -cbrt(1 + x * x * x + y * y * y)),
      u0: -1, u1: 1, v0: -1, v1: 1, nu: 30, nv: 30,
      color: c-orange, opacity: 1,
      clip: p => calc.abs(p.at(2)) <= 1.02,
    ),),
    lines: ((
      pts: range(0, 21).map(i => {
        let t = -0.95 + 1.90 * i / 20
        (t, -t, -1)
      }),
      color: c-blue-deep, width: 2.4pt, bias: 0.45,
    ),),
  ))
})
