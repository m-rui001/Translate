// 图 3.42  两面板：左：同心环状轨道（彩色）；右：R 随 Bρ 的近线性增长
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 326
#let H = 135
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 左：彩虹同心环
#let rings = {
  draw.rect(P(8, 18), P(146, 122), stroke: 0.5pt, fill: none)
  let cols = (rgb("#5a2d9c"), rgb("#7a48b8"), rgb("#aa76d2"), rgb("#d0a0c0"), rgb("#f0b888"), rgb("#f6cc58"))
  for k in range(14) {
    let r = 6 + k * 3.2
    let pts = ()
    for j in range(37) {
      let a = j / 36 * 2 * calc.pi
      pts.push(P(76 + r * calc.cos(a), 70 + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: cols.at(calc.rem(k, 6)), thickness: 0.55pt))
  }
  draw.content(P(76, 12), anchor: "center", text(4pt)[$Y_("Lab")$])
  draw.content(P(150, 70), anchor: "west", text(4pt)[$X_("Lab")$])
}
// 右：线性曲线
#let lin = {
  draw.rect(P(184, 18), P(318, 110), stroke: 0.5pt, fill: none)
  draw.line(P(190, 106), P(314, 26), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  for k in range(12) {
    let t = k / 11
    draw.circle(P(190 + t * 122, 106 - t * 78), radius: 0.7 * u, fill: rgb("#c0392b"), stroke: none)
  }
  draw.content(P(250, 126), anchor: "center", text(4pt)[$B rho$])
  draw.content(P(178, 64), anchor: "center", text(4pt, rotate(-90deg)[$R$]))
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rings
  lin
})
