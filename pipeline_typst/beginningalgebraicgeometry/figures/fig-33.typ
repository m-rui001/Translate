// =====================================================================
// 图 4.3 —— 尖点曲线 V(x^2 - y^3) 与仿射直线之间的双射多项式映射
// 原图：fig-33.png（472×309 px）—— 蓝色尖点曲线、底部橙色直线、7 条箭头。
// 拟合：尖点在 (234,204)，y = 204 - 201 (|x-234|/234)^(2/3)；直线 y = 304。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 472
#let Wp = 472
#let Hp = 309
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-orange = rgb("#e09b24")
#let c-dark = rgb("#1a1a1a")
#let curve-y(x) = 204 - 201 * calc.pow(calc.abs(x - 234) / 234, 2 / 3)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 尖点曲线（左右对称）
  let pts = range(0, 261).map(i => {
    let x = 0 + 468 * i / 260
    (x, curve-y(x))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
  // 底部橙色直线
  draw.line(P(0, 304), P(471, 304), stroke: (paint: c-orange, thickness: 3.2pt))
  // 7 条箭头：中间 5 条竖直、两侧 2 条斜向
  for x in (169, 220, 235, 251, 302) {
    draw.line(
      P(x, 298), P(x, curve-y(x) + 12),
      stroke: (paint: c-dark, thickness: 0.9pt),
      mark: (end: "stealth", scale: 0.42),
    )
  }
  draw.line(P(62, 298), P(16, 28), stroke: (paint: c-dark, thickness: 0.9pt), mark: (end: "stealth", scale: 0.42))
  draw.line(P(410, 298), P(455, 28), stroke: (paint: c-dark, thickness: 0.9pt), mark: (end: "stealth", scale: 0.42))
})
