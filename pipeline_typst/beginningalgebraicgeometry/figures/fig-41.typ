// =====================================================================
// 图 6.1 —— R^3 中的三个标准基向量（坐标轴方向）（CeTZ 手绘三维示意）
// 原图：fig-41.png（399×434 px）—— 深蓝色立方体（可见三面），
//       从中心原点射出的三个黑色箭头（上、右下、左下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 399
#let W = 399 * u
#let H = 434 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.1, cx: W / 2, cy: H / 2)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 立方体三个可见面
  let top = ((-1, -1, 1), (1, -1, 1), (1, 1, 1), (-1, 1, 1))
  let front = ((-1, -1, -1), (1, -1, -1), (1, -1, 1), (-1, -1, 1))
  let right = ((1, -1, -1), (1, 1, -1), (1, 1, 1), (1, -1, 1))
  let Q(p) = {
    let q = pj(p); (q.at(0), q.at(1))
  }
  draw.line(..top.map(Q), closed: true, fill: rgb("#151d96"), stroke: (paint: rgb("#101010"), thickness: 0.7pt))
  draw.line(..front.map(Q), closed: true, fill: rgb("#00007a"), stroke: (paint: rgb("#101010"), thickness: 0.7pt))
  draw.line(..right.map(Q), closed: true, fill: rgb("#1a25c8"), stroke: (paint: rgb("#101010"), thickness: 0.7pt))
  // 三个标准基向量箭头（从原点出发）
  for p in ((1.35, 0, 0), (0, -1.35, 0), (0, 0, 1.35)) {
    draw.line(
      Q((0, 0, 0)), Q(p),
      stroke: (paint: rgb("#000000"), thickness: 1.8pt),
      mark: (end: "stealth", scale: 0.6),
    )
  }
})
