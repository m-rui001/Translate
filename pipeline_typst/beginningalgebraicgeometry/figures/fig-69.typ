// =====================================================================
// 图 10.2 —— 双直纹曲面 V_A(z_11 - z_01 z_10) ⊂ A^3（CeTZ 手绘三维示意）
// 原图：fig-69.png（484×525 px）—— 橙色马鞍面 + 两族蓝色直母线 + 立方体线框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
// 两族直母线：x=c 或 y=c，位于 z=xy 上
#let rulings = {
  let arr = ()
  for k in range(-3, 4) {
    let c = k * 0.25
    arr.push((
      pts: ((-1, c, -c), (0, c, 0), (1, c, c)),
      color: rgb("#2f55c8"), width: 0.85pt, bias: 0.3,
    ))
    arr.push((
      pts: ((c, -1, -c), (c, 0, 0), (c, 1, c)),
      color: rgb("#2f55c8"), width: 0.85pt, bias: 0.3,
    ))
  }
  arr
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"), box-width: 0.55pt,
    surfaces: ((
      fn: (x, y) => (x, y, x * y),
      u0: -1, u1: 1, v0: -1, v1: 1, nu: 22, nv: 22, color: c-orange, opacity: 1,
    ),),
    lines: rulings,
  ))
})
