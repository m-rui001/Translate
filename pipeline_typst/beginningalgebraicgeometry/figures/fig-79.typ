// =====================================================================
// 图 12.1 —— A^2 在原点的爆破 Bl_0(A^2) 及爆破映射 π（CeTZ 手绘）
// 原图：fig-79.png（311×623 px）—— 上方橙黄渐变扇形曲面（带黑色直母线与
//       蓝色竖直射线）、下方橙色椭圆盘（带 16 条放射状直线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 311
#let Wp = 311
#let Hp = 623
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-orange = rgb("#e89020")
#let bez(p0, p1, p2, t) = (
  (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * p1.at(0) + t * t * p2.at(0),
  (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * p1.at(1) + t * t * p2.at(1),
)
// 扇形外边界（右上 → 下尖）与内边界（左顶点 → 下尖）
#let B(t) = bez((305, 0), (328, 185), (180, 390), t)
#let C(t) = bez((4, 150), (138, 168), (180, 390), t)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 扇形曲面：按条带渲染由亮黄到深橙的渐变
  let n = 40
  for i in range(0, n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let c = if t0 < 0.42 { c-orange.lighten(calc.min(48%, (0.42 - t0) * 120%)) } else { c-orange.darken(calc.min(55%, (t0 - 0.42) * 110%)) }
    let poly = (C(t0), C(t1), B(t1), B(t0))
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), closed: true, fill: c, stroke: (paint: c, thickness: 0.3pt))
  }
  // 黑色直母线（从顶点射向右侧外边界）
  for t in (0.10, 0.28, 0.46, 0.64, 0.82) {
    let b = B(t)
    draw.line(P(4, 150), P(b.at(0), b.at(1)), stroke: (paint: rgb("#1a1a1a"), thickness: 2.6pt))
  }
  // 蓝色竖直射线（爆破中心纤维）
  draw.line(P(152, 18), P(157, 305), stroke: (paint: rgb("#1a3fd0"), thickness: 2.2pt))
  // 下方橙色椭圆盘
  let disk = range(0, 61).map(i => {
    let a = 360deg * i / 60
    P(155 + 132 * calc.cos(a), 500 + 98 * calc.sin(a))
  })
  draw.line(..disk, closed: true, fill: rgb("#f0a020"), stroke: none)
  // 盘上 16 条放射状直线
  for k in range(0, 16) {
    let a = 360deg * k / 16
    let ex = 155 + 132 * calc.cos(a)
    let ey = 500 + 98 * calc.sin(a)
    draw.line(P(155, 500), P(ex, ey), stroke: (paint: rgb("#1a1a1a"), thickness: 1.6pt))
  }
})
