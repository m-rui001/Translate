// =====================================================================
// 图 2.3 —— X = V(x^2 - y^2) 分解为两条直线（CeTZ 手绘）
// 原图：fig-22.png（491×307 px）—— 蓝、橙两条斜线交于原点 (245,153)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 491
#let Wp = 491
#let Hp = 307
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b5")
#let c-orange = rgb("#e09b24")
#let c-axis = rgb("#777777")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(4, 153), P(487, 153), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(245, 4), P(245, 302), stroke: (paint: c-axis, thickness: 0.75pt))
  // 两条直线：x + y = 0（蓝）与 x - y = 0（橙），均过 (245,153)
  draw.line(P(9, 291), P(481, 14), stroke: (paint: c-blue, thickness: 3.0pt))
  draw.line(P(9, 33), P(481, 287), stroke: (paint: c-orange, thickness: 3.0pt))
})
