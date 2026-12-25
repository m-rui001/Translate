// 图 10.23  平均闭合轨道半径 R 对相对动量的依赖（12–200 MeV）：追踪标记与 k=7.6 理论曲线
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.55cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 1063
#let H = 752
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 88
  let x1 = 1034
  let y0 = 14
  let y1 = 660
  let X(p) = x0 + (p - 0.2) / 1.0 * (x1 - x0)
  let Y(r) = y1 - (r - 4.6) / 0.9 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1pt), fill: none)
  // x 轴 momentum (rel.)：0.2..1.2（步长 0.1）
  for k in range(0, 11) {
    let p = 0.2 + k * 0.1
    draw.line(P(X(p), y1), P(X(p), y1 - 9), stroke: (paint: black, thickness: 0.8pt))
    draw.line(P(X(p), y0), P(X(p), y0 + 9), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(X(p), y1 + 24), anchor: "center", text(9.9pt)[#(if k == 0 { "0.2" } else { str(calc.round(p, digits: 1)) })])
  }
  draw.content(P((x0 + x1) / 2, y1 + 60), anchor: "center", text(12pt)[动量 (rel.)])
  // y 轴 Average orbit radius, R [m]：4.6..5.5（步长 0.1）
  for k in range(0, 10) {
    let r = 4.6 + k * 0.1
    draw.line(P(x0, Y(r)), P(x0 - 9, Y(r)), stroke: (paint: black, thickness: 0.8pt))
    draw.line(P(x1, Y(r)), P(x1 + 9, Y(r)), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 14, Y(r)), anchor: "east", text(9.9pt)[#(str(calc.round(r, digits: 1)))])
  }
  draw.content(P(30, 330), anchor: "center", text(12pt, rotate(-90deg)[平均轨道半径, R [m]]))
  // 理论曲线（红）：R(p) = 4.0 + 1.3 p? 由数据拟合 R ≈ 4.0 + 1.25 p - ...; 用幂律 R = 4.0 + 1.3*(p^0.68)
  let red = rgb("#e03030")
  let pts = ()
  for k in range(0, 121) {
    let p = 0.262 + k / 120 * (1.19 - 0.262)
    let r = 4.0 + 1.35 * calc.pow(p, 0.66)
    pts.push(P(X(p), Y(r)))
  }
  draw.line(..pts, stroke: (paint: red, thickness: 1.6pt))
  // 追踪标记（紫色空心圆）
  let purp = rgb("#5a3a9a")
  let data = ((0.268, 4.60), (0.372, 4.775), (0.470, 4.910), (0.566, 5.018), (0.664, 5.112), (0.762, 5.198),
    (0.862, 5.270), (0.960, 5.338), (1.060, 5.400), (1.156, 5.456))
  for (p, r) in data {
    draw.circle(P(X(p), Y(r)), radius: 7 * u, fill: white, stroke: (paint: purp, thickness: 1.5pt))
  }
  // 图例
  draw.content(P(140, 36), anchor: "west", text(11pt)[跟踪])
  draw.circle(P(X(0.325), Y(5.458)), radius: 7 * u, fill: white, stroke: (paint: purp, thickness: 1.5pt))
  draw.content(P(236, 36), anchor: "west", text(11pt)[k=7.6])
  draw.line(P(X(0.218), Y(5.415)), P(X(0.385), Y(5.415)), stroke: (paint: red, thickness: 1.5pt))
})
