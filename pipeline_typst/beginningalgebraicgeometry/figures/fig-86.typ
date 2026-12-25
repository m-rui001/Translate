// =====================================================================
// 图 12.7 —— 光滑二次曲面 V(2x_0^2-2x_1^2-2x_2^2+x_3^2) 的仿射限制及两族直线
// 原图：fig-86.png（415×450 px）—— 橙色单叶双曲面 + 两族深蓝/黑色直母线（无立方体）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 415
#let W = 415 * u
#let H = 450 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 3.6, cx: W / 2, cy: H / 2)
// 单叶双曲面 x^2+y^2-z^2=1 上的两族直母线
#let rulings = {
  let arr = ()
  for k in range(0, 12) {
    let th = 360deg * k / 12
    let cx = calc.cos(th)
    let sy = calc.sin(th)
    // 第一族：(cosθ + t sinθ, sinθ - t cosθ, t)
    let l1 = (-0.85, -0.42, 0, 0.42, 0.85).map(t => (cx + t * sy, sy - t * cx, t))
    // 第二族：(cosθ - t sinθ, sinθ + t cosθ, t)
    let l2 = (-0.85, -0.42, 0, 0.42, 0.85).map(t => (cx - t * sy, sy + t * cx, t))
    arr.push((pts: l1, color: rgb("#2b3f8f"), width: 0.75pt, bias: 0.3))
    arr.push((pts: l2, color: rgb("#1b1b4a"), width: 0.75pt, bias: 0.32))
  }
  arr
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: none,
    surfaces: ((
      fn: (t, z) => (calc.sqrt(1 + z * z) * calc.cos(t), calc.sqrt(1 + z * z) * calc.sin(t), z),
      u0: 0deg, u1: 360deg, v0: -0.85, v1: 0.85, nu: 36, nv: 14,
      color: c-orange, opacity: 1,
    ),),
    lines: rulings,
  ))
})
