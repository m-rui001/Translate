// 图 10.34  RACCAM 平均闭合轨道半径 R [m] 对相对动量的依赖：追踪（紫空心圆）与理论（红线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 6.96cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)
#let W = 1057
#let H = 545
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let purp = rgb("#5b2d8e")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 96
  let x1 = 1040
  let y0 = 34
  let y1 = 492
  let X(v) = x0 + (v - 0.25) / 0.80 * (x1 - x0)
  let Y(v) = y1 - (v - 2.7) / 0.8 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  // x 轴 0.3..1（步长 0.1）
  for k in range(3, 11) {
    let v = k / 10
    draw.line(P(X(v), y1), P(X(v), y1 - 8), stroke: 0.7pt)
    draw.line(P(X(v), y0), P(X(v), y0 + 8), stroke: 0.7pt)
    draw.content(P(X(v), y1 + 16), anchor: "north", text(10pt)[#(if k == 10 { "1" } else { str(v) })])
  }
  // y 轴 2.7..3.5（步长 0.1）
  for k in range(0, 9) {
    let v = 2.7 + k * 0.1
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 0.7pt)
    draw.line(P(x1, Y(v)), P(x1 - 8, Y(v)), stroke: 0.7pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(10pt)[#(if k == 0 { "2.7" } else if k == 8 { "3.5" } else { str(calc.round(v, digits: 1)) })])
  }
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "north", text(11pt)[动量 (rel.)])
  draw.content(P(18, (y0 + y1) / 2), anchor: "center", text(11pt, rotate(-90deg)[平均轨道半径, R [m]]))
  // 理论曲线：R(p) 单调凹向下
  let theory(p) = 2.755 + 0.68 * (1 - calc.exp(-2.2 * (p - 0.25))) + 0.06 * (p - 0.3)
  let pts = ()
  for i in range(0, 101) {
    let p = 0.26 + i / 100 * 0.775
    pts.push(P(X(p), Y(theory(p))))
  }
  draw.line(..pts, stroke: (paint: rgb("#e02020"), thickness: 2pt))
  // 追踪数据点（13 个紫空心圆）
  let data = ((0.266, 2.78), (0.333, 2.862), (0.385, 2.932), (0.430, 2.992), (0.480, 3.055),
    (0.535, 3.112), (0.587, 3.155), (0.638, 3.197), (0.688, 3.245), (0.741, 3.283),
    (0.790, 3.325), (0.848, 3.355), (0.900, 3.387), (0.955, 3.418), (1.006, 3.448))
  for p in data {
    draw.circle(P(X(p.at(0)), Y(p.at(1))), radius: 6.5 * u, fill: white, stroke: (paint: purp, thickness: 1.6pt))
  }
  // 图例（左上）
  draw.content(P(X(0.262) + 8, Y(3.47)), anchor: "west", text(10pt)[跟踪])
  draw.circle(P(X(0.330), Y(3.47)), radius: 6.5 * u, fill: white, stroke: (paint: purp, thickness: 1.6pt))
  draw.content(P(X(0.262) + 8, Y(3.385)), anchor: "west", text(10pt)[理论])
  draw.line(P(X(0.295), Y(3.385)), P(X(0.355), Y(3.385)), stroke: (paint: rgb("#e02020"), thickness: 2pt))
})
