// =====================================================================
// 图 9.3 —— 射影二次曲线的实点（CeTZ 手绘）
// 原图：fig-62.png（422×421 px）—— 带刻度的灰色坐标轴、蓝灰色结点三次曲线
//       （左环 + 右两支）、4 个彩色标记点（红/绿/蓝/品红）及切线箭头。
// 曲线参数：X = t^2 - 1, Y = t(t^2 - 1)；像素比例 x: 69 px/单位, y: 101 px/单位，
// 结点在 (211,210)，曲线在坐标轴刻度下呈现竖直方向略拉长的视觉效果。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 422
#let Wp = 422
#let Hp = 421
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-axis = rgb("#777777")
#let c-red = rgb("#ff0000")
#let c-green = rgb("#00a000")
#let c-blue-dot = rgb("#0000ff")
#let c-mag = rgb("#ff00ff")
#let c-black = rgb("#000000")
// 曲线像素坐标（t 参数，截断到绘图区）
#let curve = {
  let pts = ()
  for i in range(0, 321) {
    let t = -1.53 + 3.06 * i / 320
    let X = t * t - 1
    let Y = t * (t * t - 1)
    let px = 211 + 69 * X
    let py = 210 - 101 * Y
    pts.push((px, py))
  }
  pts
}
// 在指定斜率方向画短切线箭头（沿曲线参数递增方向的切向量）
#let tangent-arrow(cx, cy, dx, dy) = {
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let p0 = (cx + 22 * ux, cy + 22 * uy)
  let p1 = (cx - 22 * ux, cy - 22 * uy)
  draw.line(
    P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
    stroke: (paint: c-black, thickness: 1.4pt),
    mark: (end: "stealth", scale: 0.55),
  )
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(4, 210), P(418, 210), stroke: (paint: c-axis, thickness: 0.8pt))
  draw.line(P(211, 4), P(211, 417), stroke: (paint: c-axis, thickness: 0.8pt))
  // 刻度：每 13.1 px 一格，每 5 格加长
  for k in range(-15, 16) {
    let x = 211 + 13.1 * k
    let l = if calc.rem(k, 5) == 0 { 6.5 } else { 3.5 }
    draw.line(P(x, 210 - l), P(x, 210 + l), stroke: (paint: c-axis, thickness: 0.7pt))
  }
  for k in range(-15, 16) {
    let y = 210 + 13.1 * k
    let l = if calc.rem(k, 5) == 0 { 6.5 } else { 3.5 }
    draw.line(P(211 - l, y), P(211 + l, y), stroke: (paint: c-axis, thickness: 0.7pt))
  }
  // 结点三次曲线（在绘图区内分段以避免越界折线）
  let seg = ()
  for p in curve {
    if p.at(0) >= 4 and p.at(0) <= 418 and p.at(1) >= 4 and p.at(1) <= 417 {
      seg.push(P(p.at(0), p.at(1)))
    } else if seg.len() > 1 {
      draw.line(..seg, stroke: (paint: c-blue, thickness: 3.0pt))
      seg = ()
    } else {
      seg = ()
    }
  }
  if seg.len() > 1 { draw.line(..seg, stroke: (paint: c-blue, thickness: 3.0pt)) }
  // 四个标记点（取自原图像素坐标）
  draw.circle(P(177.5, 177), radius: 6 * u, fill: c-red, stroke: none)
  draw.circle(P(177.5, 243), radius: 6 * u, fill: c-green, stroke: none)
  draw.circle(P(277, 77), radius: 6 * u, fill: c-blue-dot, stroke: none)
  draw.circle(P(277, 342.5), radius: 6 * u, fill: c-mag, stroke: none)
  // 切线方向短箭头（红/绿在环上，蓝/品红在右支）
  tangent-arrow(177.5, 177, -99, -55)
  tangent-arrow(177.5, 243, 99, 55)
  tangent-arrow(277, 77, 1, -1.6)
  tangent-arrow(277, 342.5, 1, 1.6)
})
