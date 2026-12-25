// 图 9.17  桶动量接受度 √[2cosφs − (π − 2φs) sinφs] 随 sin φs 的依赖
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 6.09cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 887
#let H = 400
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 870
  let y0 = 22
  let y1 = 320
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = y1 - v / 1.4 * (y1 - y0)
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  // 横轴刻度 0..1（步长 0.2）
  for i in range(6) {
    let x = X(i * 0.2)
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 0.7pt)
    draw.content(P(x, y1 + 28), anchor: "center", text(9pt)[#(i * 0.2)])
  }
  // 顶部刻度（仅向内的刻度线）
  for i in range(1, 10) {
    let x = X(i * 0.1)
    draw.line(P(x, y0), P(x, y0 + 6), stroke: 0.6pt)
  }
  // 纵轴刻度 0..1.4（步长 0.2）
  for i in range(8) {
    let y = Y(i * 0.2)
    draw.line(P(x0, y), P(x0 - 8, y), stroke: 0.7pt)
    draw.content(P(x0 - 12, y), anchor: "east", text(9pt)[#(i * 0.2)])
  }
  // 曲线：y = sqrt(2 cos φs - (π - 2φs) sin φs), sinφs = v
  let pts = ()
  for k in range(0, 201) {
    let v = k / 200
    let ph = calc.asin(calc.min(1, v)).rad()
    let yv = calc.sqrt(calc.max(0, 2 * calc.cos(ph) - (calc.pi - 2 * ph) * calc.sin(ph)))
    pts.push(P(X(v), Y(yv)))
  }
  draw.line(..pts, stroke: (paint: rgb("#5b2ca0"), thickness: 1pt))
  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 62), anchor: "center", text(12pt)[$sin phi_s$])
  draw.content(P(30, (y0 + y1) / 2), anchor: "center", text(10.5pt, rotate(-90deg)[$sqrt(2 cos φ_s - (π - 2 φ_s) sin φ_s)$]))
})
