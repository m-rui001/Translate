// =====================================================================
// 图 2.1 —— 单叶双曲面 V(x^2+y^2-z^2-1) 及位于其上的直线 V(x-z, y-1)
// 原图：fig-20.png（484×525 px）—— 橙色单叶双曲面 + 深色直母线 + 立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: ((
      fn: (t, z) => (calc.sqrt(1 + z * z) * calc.cos(t), calc.sqrt(1 + z * z) * calc.sin(t), z),
      u0: 0deg, u1: 360deg, v0: -0.85, v1: 0.85, nu: 36, nv: 14,
      color: c-orange, opacity: 1,
    ),),
    lines: ((
      pts: ((-0.85, 1, -0.85), (-0.4, 1, -0.4), (0, 1, 0), (0.4, 1, 0.4), (0.85, 1, 0.85)),
      color: rgb("#202020"), width: 1.7pt, bias: 0.35,
    ),),
  ))
})
