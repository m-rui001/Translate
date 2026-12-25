// =====================================================================
// 图 12.3 —— 尖点曲线 X = V(x_1^2 - x_2^3) 的爆破（CeTZ 手绘）
// 原图：fig-81.png（311×621 px）—— 上方橙黄曲面 + 黑色尖点曲线 + 蓝色竖线；
//       下方橙色椭圆盘 + 尖点曲线与三条细直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 311
#let Wp = 311
#let Hp = 621
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-orange = rgb("#e89020")
#let bez(p0, p1, p2, t) = (
  (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * p1.at(0) + t * t * p2.at(0),
  (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * p1.at(1) + t * t * p2.at(1),
)
#let B(t) = bez((305, 0), (328, 185), (180, 390), t)
#let C(t) = bez((4, 150), (138, 168), (180, 390), t)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  let n = 40
  for i in range(0, n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let c = if t0 < 0.42 { c-orange.lighten(calc.min(48%, (0.42 - t0) * 120%)) } else { c-orange.darken(calc.min(55%, (t0 - 0.42) * 110%)) }
    let poly = (C(t0), C(t1), B(t1), B(t0))
    draw.line(..poly.map(p => P(p.at(0), p.at(1))), closed: true, fill: c, stroke: (paint: c, thickness: 0.3pt))
  }
  // 蓝色竖直线
  draw.line(P(149, 35), P(157, 305), stroke: (paint: rgb("#1a3fd0"), thickness: 2.2pt))
  // 上方尖点曲线：右上支下行到尖点，再沿下方分支下降
  let top-curve = (
    (302, 38), (270, 60), (235, 88), (200, 118), (175, 142), (160, 164), (155, 180),
    (156, 200), (162, 230), (168, 265), (173, 300), (176, 330),
  )
  draw.line(..top-curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#111111"), thickness: 3.4pt))
  // 下方椭圆盘
  let disk = range(0, 61).map(i => {
    let a = 360deg * i / 60
    P(155 + 132 * calc.cos(a), 498 + 98 * calc.sin(a))
  })
  draw.line(..disk, closed: true, fill: rgb("#f0a020"), stroke: none)
  // 盘中三条细直线
  draw.line(P(40, 430), P(275, 590), stroke: (paint: rgb("#1a1a1a"), thickness: 1.1pt))
  draw.line(P(8, 478), P(300, 528), stroke: (paint: rgb("#1a1a1a"), thickness: 1.1pt))
  draw.line(P(110, 408), P(208, 598), stroke: (paint: rgb("#1a1a1a"), thickness: 1.1pt))
  // 盘中尖点曲线：右上支 → 尖点 → 下方分支
  let cusp = (
    (286, 464), (250, 474), (215, 484), (185, 493), (165, 499), (155, 505),
    (158, 525), (162, 552), (166, 580), (169, 600),
  )
  draw.line(..cusp.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#111111"), thickness: 2.8pt))
})
