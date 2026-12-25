// =====================================================================
// 图 10.1 —— 线性映射 H 把双叶双曲面竖直投影到水平坐标平面
// 原图：fig-67.png（484×525 px）—— 橙色双叶双曲面（上下两碗）+ 蓝色水平面 z=0。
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
    surfaces: (
      // 上叶：z = +sqrt(0.09 + r^2)
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), calc.sqrt(0.09 + r * r)),
       u0: 0, u1: 0.95, v0: 0deg, v1: 360deg, nu: 10, nv: 36, color: c-orange, opacity: 1),
      // 下叶：z = -sqrt(0.09 + r^2)
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), -calc.sqrt(0.09 + r * r)),
       u0: 0, u1: 0.95, v0: 0deg, v1: 360deg, nu: 10, nv: 36, color: c-orange, opacity: 1),
      // 蓝色水平投影平面 z = 0
      (fn: (x, y) => (x, y, 0),
       u0: -1, u1: 1, v0: -1, v1: 1, nu: 6, nv: 6, color: rgb("#2f55c8"), opacity: 0.82, bias: 0.25, shade: false),
    ),
  ))
})
