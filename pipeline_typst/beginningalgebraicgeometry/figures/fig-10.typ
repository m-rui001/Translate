// =====================================================================
// 图 1.3(a) —— 单位球面 V(x^2+y^2+z^2-1)（CeTZ 手绘三维示意）
// 原图：fig-10.png（415×450 px）—— 橙色球面置于灰色立方体线框中。
// 说明：用正交投影 + 四边形网格 + 法向量明暗重建，不嵌入任何位图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *

#let u = 12 / 415
#let W = 415 * u
#let H = 450 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)

// 相机：从左前上方俯视（与原图立方体朝向一致）；坐标单位为 cm
#let pj = mk-proj(az: -52deg, el: 24deg, s: 4.15, cx: W / 2, cy: H / 2)

#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1, 1, -1, 1, -1, 1),
    box-color: rgb("#3c3c3c"),
    box-width: 0.55pt,
    surfaces: ((
      // 球面：(cos v cos u, cos v sin u, sin v)，v 为纬度
      fn: (a, b) => (calc.cos(b) * calc.cos(a), calc.cos(b) * calc.sin(a), calc.sin(b)),
      u0: 0deg, u1: 360deg, v0: -90deg, v1: 90deg,
      nu: 36, nv: 18,
      color: c-orange,
      opacity: 1,
    ),),
  ))
})
