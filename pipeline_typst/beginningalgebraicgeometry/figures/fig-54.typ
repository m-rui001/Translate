// =====================================================================
// 图 8.2 —— 可约乘积 X × Y = V(x) ∪ V(y) ⊂ A^3（CeTZ 手绘三维示意）
// 原图：fig-54.png（260×355 px）—— 两张互相垂直的紫色平面，无立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 260
#let W = 260 * u
#let H = 355 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -42deg, el: 24deg, s: 5.0, cx: W / 2, cy: H / 2)
#let c-purp = rgb("#3a1058")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: none,
    surfaces: (
      // 平面 y = 0
      (fn: (x, z) => (x, 0, z),
       u0: -1.35, u1: 1.35, v0: -1.1, v1: 1.1, nu: 8, nv: 8, color: c-purp, opacity: 1, shade: false),
      // 平面 x = 0
      (fn: (y, z) => (0, y, z),
       u0: -1.35, u1: 1.35, v0: -1.1, v1: 1.1, nu: 8, nv: 8, color: c-purp, opacity: 1, shade: false, bias: 0.02),
    ),
    lines: (
      (pts: ((0, 0, -1), (0, 0, 1)), color: rgb("#1a0528"), width: 0.9pt, bias: 0.1),
    ),
  ))
})
