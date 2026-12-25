// =====================================================================
// 图 1.3(b) —— 双曲锥面 V(x^2+y^2-z^2)（CeTZ 手绘三维示意）
// 原图：fig-11.png（415×450 px）—— 橙色双锥面（上下两个锥面顶点相接）+ 立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 415
#let W = 415 * u
#let H = 450 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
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
  ))
})
