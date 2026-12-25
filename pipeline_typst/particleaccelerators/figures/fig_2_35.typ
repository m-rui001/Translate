// 图 2.35  纵向相空间：蓝色椭圆弧与红色能量斑块分布
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 215
#let H = 142
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#d0332b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(32, 16), P(180, 112), stroke: (paint: black, thickness: 0.5pt), fill: none)
  draw.content(P(106, 4), anchor: "center", text(5pt)[纵向相空间])
  // 横轴 -0.004..0.004
  for k in range(5) {
    let x = 32 + k * 37
    draw.line(P(x, 112), P(x, 107), stroke: 0.4pt)
    draw.content(P(x, 120), anchor: "center", text(4pt)[#(("-0.004", "-0.002", "0", "0.002", "0.004").at(k))])
  }
  // 纵轴 0..0.4
  for k in range(5) {
    let y = 112 - k * 24
    draw.line(P(32, y), P(37, y), stroke: 0.4pt)
    draw.content(P(28, y), anchor: "east", text(4pt)[#(k * 0.1)])
  }
  draw.content(P(106, 132), anchor: "center", text(5pt)[$Z$ [m]])
  draw.content(P(12, 62), anchor: "center", text(5pt, rotate(-90deg)[$delta p / p$]))
  // 蓝色椭圆拱形的上/下支
  let up = ()
  let dn = ()
  for k in range(41) {
    let t = k / 40
    let x = 32 + t * 148
    let a = (t - 0.5) * 2
    let yy = 12 + 78 * calc.sqrt(calc.max(0, 1 - a * a))
    up.push(P(x, 112 - yy))
    dn.push(P(x, 112 - 4 - 8 * calc.sqrt(calc.max(0, 1 - a * a))))
  }
  draw.line(..up, stroke: (paint: blue, thickness: 0.8pt))
  draw.line(..dn, stroke: (paint: blue, thickness: 0.8pt))
  // 蓝色点
  for k in range(20) {
    let t = k / 19
    let a = (t - 0.5) * 2
    draw.circle(P(32 + t * 148, 112 - (12 + 78 * calc.sqrt(calc.max(0, 1 - a * a)))), radius: 0.6 * u, fill: blue, stroke: none)
  }
  // 红色平缓上升线
  let rp = ()
  for k in range(41) {
    let t = k / 40
    let x = 32 + t * 148
    let yy = 40 + 14 * t
    rp.push(P(x, 112 - yy))
  }
  draw.line(..rp, stroke: (paint: red, thickness: 0.7pt))
  for k in range(20) {
    let t = k / 19
    draw.circle(P(32 + t * 148, 112 - (40 + 14 * t)), radius: 0.7 * u, fill: red, stroke: none)
  }
  // 图例
  draw.line(P(110, 10), P(120, 10), stroke: (paint: blue, thickness: 0.6pt))
  draw.content(P(122, 10), anchor: "west", text(4pt)[$Z_{"max"}$ ...])
  draw.line(P(160, 10), P(170, 10), stroke: (paint: red, thickness: 0.6pt))
  draw.content(P(172, 10), anchor: "west", text(4pt)[$d p$ ...])
})
