// =====================================================================
// 图 2.5 —— 复双曲线 V(xy - 1) ⊂ A_C^2 在 R^3 中的表示（CeTZ 手绘三维示意）
// 原图：fig-24.png（484×525 px）—— 橙色上下两片曲面、中心蓝/灰闭曲线、
//       虚部黑色虚线弧、立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
// 中心圆（半径 0.85，z=0）分成前后两半：前蓝后灰
#let circ-half(z, r, a0, a1) = range(0, 61).map(i => {
  let t = a0 + (a1 - a0) * i / 60
  (r * calc.cos(t), r * calc.sin(t), z)
})
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: (
      // 上半环带曲面（碗形，带中心孔）
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), 0.18 + 0.62 * r * r),
       u0: 0.40, u1: 1.0, v0: 0deg, v1: 360deg, nu: 8, nv: 36, color: c-orange, opacity: 1),
      // 下半环带曲面（倒扣碗形）
      (fn: (r, t) => (r * calc.cos(t), r * calc.sin(t), -0.18 - 0.62 * r * r),
       u0: 0.40, u1: 1.0, v0: 0deg, v1: 360deg, nu: 8, nv: 36, color: c-orange, opacity: 1),
    ),
    lines: (
      (pts: circ-half(0, 0.85, 0deg, 180deg), color: rgb("#3f6fd0"), width: 2.0pt, bias: 0.6),
      (pts: circ-half(0, 0.85, 180deg, 360deg), color: rgb("#8a8a8a"), width: 2.0pt, bias: 0.5),
      // 下方虚部虚线弧
      (pts: circ-half(-0.45, 0.80, 200deg, 340deg), color: rgb("#111111"), width: 1.4pt, dash: "dashed", bias: 0.55),
    ),
  ))
})
