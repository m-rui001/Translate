// =====================================================================
// 图 12.8 —— 塞格雷曲面 V(x_0 x_3 - x_1 x_2)（P^1×P^1）的仿射限制及两族直线
// 原图：fig-87.png（415×450 px）—— 橙色马鞍面 + 两族蓝色/深色直母线（无立方体）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 415
#let W = 415 * u
#let H = 450 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.5, cx: W / 2, cy: H / 2)
#let rulings = {
  let arr = ()
  for k in range(-4, 5) {
    let c = k * 0.2
    arr.push((
      pts: ((-1, c, -c), (0, c, 0), (1, c, c)),
      color: rgb("#2f55c8"), width: 0.85pt, bias: 0.3,
    ))
    arr.push((
      pts: ((c, -1, -c), (c, 0, 0), (c, 1, c)),
      color: rgb("#1b2f8f"), width: 0.85pt, bias: 0.32,
    ))
  }
  arr
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: none,
    surfaces: ((
      fn: (x, y) => (x, y, x * y),
      u0: -1, u1: 1, v0: -1, v1: 1, nu: 22, nv: 22, color: c-orange, opacity: 1,
    ),),
    lines: rulings,
  ))
})
