// =====================================================================
// 图 12.4 —— 仿射圆锥面 X = V(x_1^2 + x_2^2 - x_3^2) 的爆破（CeTZ 手绘三维）
// 原图：fig-82.png（423×759 px）—— 上方倾斜橙黄圆柱（带网格与蓝色圆环）、
//       下方两个对接的橙黄圆锥面（带网格）。用正交投影 + 网格重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fig_common.typ": *
#let u = 12 / 423
#let W = 423 * u
#let H = 759 * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let pj = mk-proj(az: -58deg, el: 22deg, s: 4.3, cx: W / 2, cy: H / 2)
// 倾斜轴方向 a（指向右上）及与其正交的两个基向量 e1、e2
#let ax = (0.8, 0.0, 0.6)
#let e1 = (0.6, 0.0, -0.8)
#let e2 = (0.0, 1.0, 0.0)
#let cen(p) = (p.at(0) * ax.at(0) + p.at(1) * e1.at(0) + p.at(2) * e2.at(0),
              p.at(0) * ax.at(1) + p.at(1) * e1.at(1) + p.at(2) * e2.at(1),
              p.at(0) * ax.at(2) + p.at(1) * e1.at(2) + p.at(2) * e2.at(2))
// 圆柱参数：t∈[-1.15,1.15] 沿轴向，v 为圆周角；半径 0.72
// 为把圆柱放在画面上方，沿轴平移 +0.55；圆锥顶点在下方 -0.85 处
#let cyl(t, v) = {
  let p = (1.0 + t, 0.68 * calc.cos(v), 0.68 * calc.sin(v))
  cen(p)
}
// 上锥：从顶点出发向 +轴 方向张开，半径随 r 线性增长
#let cone-up(r, v) = {
  let p = (-1.10 + 0.92 * r, 0.78 * r * calc.cos(v), 0.78 * r * calc.sin(v))
  cen(p)
}
// 下锥：向 -轴 方向张开（r∈[0,1] 对应负方向）
#let cone-dn(r, v) = {
  let p = (-1.10 - 0.92 * r, 0.78 * r * calc.cos(v), 0.78 * r * calc.sin(v))
  cen(p)
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 曲面
  draw-scene(pj, (
    box: none,
    surfaces: (
      (fn: cyl, u0: -0.88, u1: 0.88, v0: 0deg, v1: 360deg, nu: 14, nv: 30, color: rgb("#f0a020"), opacity: 1),
      (fn: cone-up, u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 10, nv: 30, color: rgb("#f0a020"), opacity: 1),
      (fn: cone-dn, u0: 0, u1: 1, v0: 0deg, v1: 360deg, nu: 10, nv: 30, color: rgb("#f0a020"), opacity: 1),
    ),
  ))
  // 网格线：圆柱的轴向母线与纬圆
  let gl = color => (paint: color, thickness: 0.55pt)
  for k in range(0, 10) {
    let v = 360deg * k / 10
    let pts = range(0, 25).map(i => {
      let q = pj(cyl(-0.88 + 1.76 * i / 24, v)); (q.at(0), q.at(1))
    })
    draw.line(..pts, stroke: gl(rgb("#2a2a2a")))
  }
  for k in range(-4, 5) {
    let t = k * 0.21
    let pts = range(0, 37).map(i => {
      let q = pj(cyl(t, 360deg * i / 36)); (q.at(0), q.at(1))
    })
    draw.line(..pts, closed: true, stroke: gl(rgb("#2a2a2a")))
  }
  // 蓝色圆环：圆柱上一条纬圆
  let ring = range(0, 61).map(i => {
    let q = pj(cyl(-0.15, 360deg * i / 60)); (q.at(0), q.at(1))
  })
  draw.line(..ring, closed: true, stroke: (paint: rgb("#1a2fd0"), thickness: 2.4pt))
  // 上下圆锥网格：径向线与纬圆
  for (fn, sign) in ((cone-up, 1), (cone-dn, -1)) {
    for k in range(0, 10) {
      let v = 360deg * k / 10
      let pts = range(0, 13).map(i => {
        let q = pj(fn(i / 12, v)); (q.at(0), q.at(1))
      })
      draw.line(..pts, stroke: gl(rgb("#2a2a2a")))
    }
    for k in range(1, 5) {
      let r = k / 4.5
      let pts = range(0, 37).map(i => {
        let q = pj(fn(r, 360deg * i / 36)); (q.at(0), q.at(1))
      })
      draw.line(..pts, closed: true, stroke: gl(rgb("#2a2a2a")))
    }
  }
})
