// =====================================================================
// 图 1.4 —— 两个曲面 V(x^2+y^2-1) 与 V(x^2-y^2-z) 的交曲线
// 原图：fig-17.png（415×480 px）—— 橙色圆柱面 + 橙色马鞍面 + 蓝色交线。
// 交线：x=cos t, y=sin t, z=x^2-y^2=cos(2t)（圆柱面上的闭合曲线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 415
#let W = 415 * u
#let H = 480 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
#let curve = range(0, 121).map(i => {
  let t = 360deg * i / 120
  (calc.cos(t), calc.sin(t), calc.cos(2 * t))
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: (
      (fn: (t, z) => (calc.cos(t), calc.sin(t), z),
       u0: 0deg, u1: 360deg, v0: -1, v1: 1, nu: 36, nv: 8, color: c-orange, opacity: 1),
      (fn: (x, y) => (x, y, x * x - y * y),
       u0: -1, u1: 1, v0: -1, v1: 1, nu: 20, nv: 20, color: c-orange, opacity: 1),
    ),
    lines: ((
      pts: curve, closed: true, color: c-blue-deep, width: 2.2pt, bias: 0.25,
    ),),
  ))
})
