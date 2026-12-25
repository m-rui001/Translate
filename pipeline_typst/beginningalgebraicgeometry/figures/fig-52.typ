// =====================================================================
// 图 8.1 —— 圆柱面 X × Y = V(x^2 + y^2 - 1)（CeTZ 手绘三维示意）
// 原图：fig-52.png（296×376 px）—— 紫色圆柱面（含上下底盖），无立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 296
#let W = 296 * u
#let H = 376 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -40deg, el: 22deg, s: 4.7, cx: W / 2, cy: H / 2)
#let c-purp = rgb("#4a1a6e")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    surfaces: (
      // 侧面
      (fn: (t, z) => (calc.cos(t), calc.sin(t), z),
       u0: 0deg, u1: 360deg, v0: -1, v1: 1, nu: 36, nv: 10, color: c-purp, opacity: 1),
      // 上底盖
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), 1),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 6, nv: 36, color: c-purp, opacity: 1, shade: false),
      // 下底盖
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), -1),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 6, nv: 36, color: c-purp, opacity: 1, shade: false),
    ),
  ))
})
