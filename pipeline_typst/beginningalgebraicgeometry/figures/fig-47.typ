// =====================================================================
// 图 7.3 —— 单位球面在 a=(0,0,-1) 处的切平面及切向量
// 原图：fig-47.png（484×525 px）—— 蓝色球面、底部橙色切平面、平面上的黑色向量箭头。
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
    box: (-1.15, 1.15, -1.15, 1.15, -1.15, 1.15),
    box-color: rgb("#555555"), box-width: 0.55pt,
    surfaces: (
      (fn: (a, b) => (calc.cos(b) * calc.cos(a), calc.cos(b) * calc.sin(a), calc.sin(b)),
       u0: 0deg, u1: 360deg, v0: -90deg, v1: 90deg, nu: 36, nv: 18,
       color: rgb("#3f6fd0"), opacity: 1),
      // 底部切平面 z = -1
      (fn: (x, y) => (x, y, -1),
       u0: -0.9, u1: 0.9, v0: -0.9, v1: 0.9, nu: 6, nv: 6,
       color: c-orange, opacity: 1, bias: 0.35, shade: false),
    ),
    // 切平面上的切向量箭头（从原点 a=(0,0,-1) 出发）
    lines: (
      (pts: ((0, 0, -1), (0.75, 0, -1)), color: rgb("#111111"), width: 1.4pt, bias: 0.9, mark: (end: "stealth", scale: 0.5)),
      (pts: ((0, 0, -1), (-0.65, 0.35, -1)), color: rgb("#111111"), width: 1.4pt, bias: 0.9, mark: (end: "stealth", scale: 0.5)),
      (pts: ((0, 0, -1), (0.25, 0.65, -1)), color: rgb("#111111"), width: 1.4pt, bias: 0.9, mark: (end: "stealth", scale: 0.5)),
      (pts: ((0, 0, -1), (-0.35, -0.6, -1)), color: rgb("#111111"), width: 1.4pt, bias: 0.9, mark: (end: "stealth", scale: 0.5)),
    ),
  ))
})
