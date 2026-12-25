// =====================================================================
// 图 4.2 —— 仿射直线与抛物线 V(x_2 - x_1^2) 之间的互逆多项式映射
// 原图：fig-32.png（473×277 px）—— 蓝色抛物线、底部橙色直线、5 条双向箭头。
// 拟合：抛物线顶点 (234,183)，y = 183 - 0.00329 (x-234)^2；直线 y = 273。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 473
#let Wp = 473
#let Hp = 277
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-orange = rgb("#e09b24")
#let c-axis = rgb("#777777")
#let c-dark = rgb("#1a1a1a")
#let curve-y(x) = 183 - 0.003287 * calc.pow(x - 234, 2)
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 左右两侧浅灰边框线
  draw.line(P(3, 17), P(3, 263), stroke: (paint: c-axis, thickness: 0.65pt))
  draw.line(P(468, 17), P(468, 263), stroke: (paint: c-axis, thickness: 0.65pt))
  // 抛物线
  let pts = range(0, 231).map(i => {
    let x = 0 + 472 * i / 230
    (x, calc.max(3, curve-y(x)))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
  // 底部橙色直线
  draw.line(P(0, 273), P(471, 273), stroke: (paint: c-orange, thickness: 3.2pt))
  // 5 条双向箭头：连接直线与抛物线（等距 x = 3,119,235,352,468）
  for x in (3, 119, 235, 352, 468) {
    let ytop = calc.max(18, curve-y(x) + 10)
    draw.line(
      P(x, 264), P(x, ytop),
      stroke: (paint: c-dark, thickness: 0.9pt),
      mark: (start: "stealth", end: "stealth", scale: 0.42),
    )
  }
})
