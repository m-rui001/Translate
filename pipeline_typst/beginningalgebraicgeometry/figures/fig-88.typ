// =====================================================================
// 图 12.9 —— 奇异二次曲面 V(x_1^2 + x_2^2 - x_3^2) 的仿射限制及直线族
// 原图：fig-88.png（415×450 px）—— 橙色双锥面 + 从顶点出发的直母线（无立方体）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 415
#let W = 415 * u
#let H = 450 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.2, cx: W / 2, cy: H / 2)
#let rulings = {
  let arr = ()
  for k in range(0, 12) {
    let th = 360deg * k / 12
    let c = calc.cos(th)
    let s = calc.sin(th)
    arr.push((pts: ((0, 0, 0), (c, s, 1)), color: rgb("#2f55c8"), width: 0.8pt, bias: 0.3))
    arr.push((pts: ((0, 0, 0), (c, s, -1)), color: rgb("#2f55c8"), width: 0.8pt, bias: 0.3))
  }
  arr
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: none,
    surfaces: (
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), r),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 8, nv: 32, color: c-orange, opacity: 1),
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), -r),
       u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 8, nv: 32, color: c-orange, opacity: 1),
    ),
    lines: rulings,
  ))
})
