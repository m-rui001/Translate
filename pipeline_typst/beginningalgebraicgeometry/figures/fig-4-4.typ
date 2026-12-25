// =====================================================================
// 图 4.4 —— V(xy)（两条相交直线）与 A^1（一条直线）不同构（CeTZ 手绘）
// 原图：fig-4-4.png（722×371 px）—— 左侧蓝色十字（两条相交直线）、
//       右侧橙色竖线（一条直线）、中间黑色“≇”符号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 722
#let Wp = 722
#let Hp = 371
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-orange = rgb("#e09b24")
#let c-ink = rgb("#111111")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 左侧：两条相交直线（十字）
  draw.line(P(18, 190), P(418, 190), stroke: (paint: c-blue, thickness: 3.2pt))
  draw.line(P(216, 17), P(216, 354), stroke: (paint: c-blue, thickness: 3.2pt))
  // 中间：不同构符号 ≇
  draw.content(P(556, 190), text(size: 42pt, fill: c-ink)[$tilde.equiv.not$])
  // 右侧：一条直线
  draw.line(P(689, 14), P(689, 354), stroke: (paint: c-orange, thickness: 3.2pt))
})
