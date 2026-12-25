// =====================================================================
// 图 12.2 —— 节点曲线 X = V(x_1^2 + x_1^3 - x_2^2) 的爆破（CeTZ 手绘）
// 原图：fig-80.png（311×621 px）—— 上方橙黄曲面 + 黑色节点曲线 + 蓝色竖线；
//       下方橙色椭圆盘 + 节点曲线与三条细直线。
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
  draw.line(P(148, 35), P(157, 305), stroke: (paint: rgb("#1a3fd0"), thickness: 2.2pt))
  // 上方节点曲线（环 + 长分支）
  let top-curve = (
    (298, 52), (255, 72), (210, 90), (160, 108), (110, 118), (65, 122), (42, 132),
    (38, 146), (55, 160), (90, 165), (125, 172), (145, 192), (155, 225), (165, 265),
    (172, 300), (175, 330),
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
  // 盘中节点曲线：左侧环 + 右支 + 下支
  let loop = range(0, 61).map(i => {
    let a = 360deg * i / 60
    let x = 113 + 34 * calc.cos(a)
    let y = 492 + 24 * calc.sin(a)
    (x, y)
  })
  draw.line(..loop.map(p => P(p.at(0), p.at(1))), closed: true, stroke: (paint: rgb("#111111"), thickness: 2.8pt))
  // 右支（从环右侧切点附近出发）
  let br = ((150, 493), (170, 490), (200, 482), (235, 475), (270, 468), (290, 464))
  draw.line(..br.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#111111"), thickness: 2.8pt))
  // 下支
  let bd = ((154, 505), (158, 530), (160, 560), (162, 585), (164, 602))
  draw.line(..bd.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#111111"), thickness: 2.8pt))
})
