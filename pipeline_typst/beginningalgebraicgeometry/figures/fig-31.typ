// =====================================================================
// 图 4.1 —— 双曲抛物面 Y = V(y_1 y_2 - y_3) 及多项式映射 F 的像曲线
// 原图：fig-31.png（484×525 px）—— 橙色马鞍面 + 蓝色像曲线 + 立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
#let curve = range(0, 61).map(i => {
  let t = -0.9 + 1.8 * i / 60
  (t, t, t * t)
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: ((
      fn: (x, y) => (x, y, x * y),
      u0: -1, u1: 1, v0: -1, v1: 1, nu: 22, nv: 22, color: c-orange, opacity: 1,
    ),),
    lines: ((
      pts: curve, color: c-blue-deep, width: 2.2pt, bias: 0.3,
    ),),
  ))
})
