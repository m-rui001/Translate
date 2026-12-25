// =====================================================================
// 图 1.3(c) —— 惠特尼伞面 V(x^2 + y^2 z)（CeTZ 手绘三维示意）
// 原图：fig-12.png（415×450 px）—— 橙色伞状曲面 + 立方体线框。
// 参数化：x = u v, y = u, z = -v^2（恒满足 x^2 + y^2 z = 0）。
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
    surfaces: ((
      fn: (a, b) => (a * b, a, -b * b),
      u0: -1, u1: 1, v0: -1, v1: 1, nu: 22, nv: 22,
      color: c-orange, opacity: 1,
    ),),
  ))
})
