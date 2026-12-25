// =====================================================================
// 图 7.2 —— 球面 V(x^2+y^2+z^2-1) 在 (0,0,-1) 与 (1/√3,1/√3,1/√3) 处的切平面
// 原图：fig-45.png（484×525 px）—— 蓝色球面、底部橙色切平面、右上绿色切平面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 484
#let W = 484 * u
#let H = 525 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.0, cx: W / 2, cy: H / 2)
// 由中心 c 与两个正交切向量 e1、e2 生成切平面正方形（半边长 a）
#let plane-pts(c, e1, e2, a) = {
  (
    (c.at(0) - a * e1.at(0) - a * e2.at(0), c.at(1) - a * e1.at(1) - a * e2.at(1), c.at(2) - a * e1.at(2) - a * e2.at(2)),
    (c.at(0) + a * e1.at(0) - a * e2.at(0), c.at(1) + a * e1.at(1) - a * e2.at(1), c.at(2) + a * e1.at(2) - a * e2.at(2)),
    (c.at(0) + a * e1.at(0) + a * e2.at(0), c.at(1) + a * e1.at(1) + a * e2.at(1), c.at(2) + a * e1.at(2) + a * e2.at(2)),
    (c.at(0) - a * e1.at(0) + a * e2.at(0), c.at(1) - a * e1.at(1) + a * e2.at(1), c.at(2) - a * e1.at(2) + a * e2.at(2)),
  )
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw-scene(pj, (
    box: (-1.15, 1.15, -1.15, 1.15, -1.15, 1.15),
    box-color: rgb("#555555"), box-width: 0.55pt,
    surfaces: ((
      fn: (a, b) => (calc.cos(b) * calc.cos(a), calc.cos(b) * calc.sin(a), calc.sin(b)),
      u0: 0deg, u1: 360deg, v0: -90deg, v1: 90deg, nu: 36, nv: 18,
      color: rgb("#3f6fd0"), opacity: 1,
    ),),
  ))
  // 底部切平面 z = -1（橙色）
  let p1 = plane-pts((0, 0, -1), (1, 0, 0), (0, 1, 0), 0.82).map(p => {
    let q = pj(p); (q.at(0), q.at(1))
  })
  // 斜切平面 x+y+z = √3（绿色），切点 (1/√3,1/√3,1/√3)
  let p2 = plane-pts(
    (0.5774, 0.5774, 0.5774),
    (0.7071, -0.7071, 0),
    (0.4082, 0.4082, -0.8165),
    0.58,
  ).map(p => {
    let q = pj(p); (q.at(0), q.at(1))
  })
  draw.line(..p1, closed: true, fill: rgb("#e8952d").transparentize(8%), stroke: (paint: rgb("#b56a12"), thickness: 0.7pt))
  draw.line(..p2, closed: true, fill: rgb("#6fae3a").transparentize(8%), stroke: (paint: rgb("#3f7a22"), thickness: 0.7pt))
})
