// =====================================================================
// 图 9.1 —— P_R^1 = A_R^1 ⊔ {∞} 的环状描绘（CeTZ 手绘）
// 原图：fig-58.png（717×170 px）—— 黑色虚线椭圆、顶部蓝点、底部蓝色双向箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 717
#let Wp = 717
#let Hp = 170
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#0a0aab")
#let c-ink = rgb("#111111")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 虚线椭圆：中心 (358,84)，半轴 353 × 78
  let pts = range(0, 181).map(i => {
    let a = 2 * calc.pi * i / 180
    (358 + 353 * calc.cos(a), 84 + 78 * calc.sin(a))
  })
  draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))),
    closed: true,
    stroke: (paint: c-ink, thickness: 1.4pt, dash: (array: (4pt, 4pt), phase: 0pt)),
  )
  // 顶部无穷远点
  draw.circle(P(358, 8), radius: 10 * u, fill: c-blue, stroke: none)
  // 底部蓝色双向箭头（代表整条仿射直线）
  draw.line(
    P(62, 160), P(654, 160),
    stroke: (paint: c-blue, thickness: 4.0pt),
    mark: (start: "stealth", end: "stealth", scale: 0.65),
  )
})
