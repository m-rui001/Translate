// =====================================================================
// 图 2.6 —— 单叶双曲面 Y_1 与圆柱面 Y_2 的交由两个圆 X_1、X_2 组成
// 原图：fig-26.png（484×525 px）—— 橙色双曲面 + 半透明蓝色圆柱面 + 两个黑圆。
// 拟合：双曲面 r = sqrt(0.55 + 0.45 z^2)（z=±1 时 r=1），圆柱面 r=1，交圆在 z=±1。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
#let circ(z) = range(0, 91).map(i => {
  let t = 360deg * i / 90
  (calc.cos(t), calc.sin(t), z)
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: (
      (fn: (t, z) => (calc.sqrt(0.55 + 0.45 * z * z) * calc.cos(t), calc.sqrt(0.55 + 0.45 * z * z) * calc.sin(t), z),
       u0: 0deg, u1: 360deg, v0: -1, v1: 1, nu: 36, nv: 16, color: c-orange, opacity: 1),
      (fn: (t, z) => (calc.cos(t), calc.sin(t), z),
       u0: 0deg, u1: 360deg, v0: -1, v1: 1, nu: 36, nv: 8, color: c-blue, opacity: 0.34, bias: 0.5),
    ),
    lines: (
      (pts: circ(1), closed: true, color: rgb("#1a1a1a"), width: 1.6pt, bias: 0.8),
      (pts: circ(-1), closed: true, color: rgb("#1a1a1a"), width: 1.6pt, bias: 0.8),
    ),
  ))
})
