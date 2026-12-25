// =====================================================================
// 图 9.5 —— 仿射锥 V_A(I) ⊂ A^3 及其与平面 x_0 = 1 的交（CeTZ 手绘三维示意）
// 原图：fig-65.png（484×525 px）—— 橙色双锥面 + 上部蓝色交圆 + 立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
#let circ(z, r) = range(0, 91).map(i => {
  let t = 360deg * i / 90
  (r * calc.cos(t), r * calc.sin(t), z)
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: (
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), r),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 8, nv: 32, color: c-orange, opacity: 1),
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), -r),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 8, nv: 32, color: c-orange, opacity: 1),
    ),
    lines: ((
      pts: circ(0.62, 0.62), closed: true, color: c-blue-deep, width: 2.6pt, bias: 0.35,
    ),),
  ))
})
