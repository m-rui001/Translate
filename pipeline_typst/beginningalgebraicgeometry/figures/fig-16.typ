// =====================================================================
// 图 1.2(c) —— 尖点曲线 V(y^2 - (x+1)^3)（CeTZ 手绘）
// 原图：fig-16.png（422×421 px）—— 半三次抛物线 + 灰色坐标轴。
// 拟合：尖点在 (4,210)，向右开口：y = 210 ± 0.0345 (x-4)^1.5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 422
#let Wp = 422
#let Hp = 421
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-blue = rgb("#5d81b4")
#let c-axis = rgb("#777777")
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  draw.line(P(3, 210), P(417, 210), stroke: (paint: c-axis, thickness: 0.75pt))
  draw.line(P(210, 3), P(210, 417), stroke: (paint: c-axis, thickness: 0.75pt))
  // 上下两支
  let up = ()
  let dn = ()
  for i in range(0, 151) {
    let x = 4 + 328 * i / 150
    let h = 0.0345 * calc.pow(x - 4, 1.5)
    up.push((x, 210 - h))
    dn.push((x, 210 + h))
  }
  draw.line(..up.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
  draw.line(..dn.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-blue, thickness: 3.0pt))
})
