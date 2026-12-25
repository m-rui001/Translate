// =====================================================================
// 图 7.5 —— 尖点曲线 V(x^2 - y^3) 在原点处奇异（CeTZ 手绘三维示意）
// 原图：fig-50.png（373×373 px）—— 立方体线框中的金黄色双锥面（上下顶点相接）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 373
#let W = 373 * u
#let H = 373 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#555555"), box-width: 0.55pt,
    surfaces: (
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), r),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 8, nv: 32, color: rgb("#f7c31b"), opacity: 1),
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), -r),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 8, nv: 32, color: rgb("#f7c31b"), opacity: 1),
    ),
  ))
})
