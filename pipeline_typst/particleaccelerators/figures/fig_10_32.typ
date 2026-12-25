// 图 10.33  16 单元螺旋扇形 FFAG 环中 10 条闭合轨道（多能量颜色分层，X_Lab–Y_Lab 平面）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 13.46cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 1063
#let H = 1060
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let cmap(t) = {
  if t < 0.25 { rgb("#30123b") }
  else if t < 0.5 { rgb("#4662d7") }
  else if t < 0.7 { rgb("#2ab7ca") }
  else if t < 0.85 { rgb("#f4a331") }
  else { rgb("#f6e61e") }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 531
  let cy = 536
  let S = 232 // 每 4 m 对应像素
  let X(v) = cx + v * S / 4
  let Y(v) = cy - v * S / 4
  // 坐标框与刻度 -4..4（步长 1）
  draw.rect(P(X(-4), Y(4)), P(X(4), Y(-4)), stroke: (paint: black, thickness: 0.8pt), fill: none)
  for k in range(-4, 5) {
    draw.line(P(X(k), Y(4)), P(X(k), Y(4) - 8), stroke: 0.6pt)
    draw.line(P(X(k), Y(-4)), P(X(k), Y(-4) + 8), stroke: 0.6pt)
    draw.line(P(X(-4), Y(k)), P(X(-4) + 8, Y(k)), stroke: 0.6pt)
    draw.line(P(X(4), Y(k)), P(X(4) - 8, Y(k)), stroke: 0.6pt)
    if k > 0 {
      draw.content(P(X(k), Y(4) - 14), anchor: "north", text(8.5pt)[#k])
      draw.content(P(X(-4) - 8, Y(k)), anchor: "east", text(8.5pt)[#k])
    }
  }
  draw.content(P(cx, Y(-4) - 34), anchor: "north", text(10pt)[X_Lab [m]])
  draw.content(P(X(-4) - 40, cy), anchor: "center", text(10pt, rotate(-90deg)[Y_Lab [m]]))
  // 10 条闭合轨道：半径 2.9..3.5，16 单元圆弧 + 单元边界处短直段
  for k in range(10) {
    let t = k / 9
    let Re = 2.95 + 0.50 * t
    let col = cmap(0.08 + 0.84 * t)
    for j in range(16) {
      let a0 = j * 22.5deg + 2.2deg
      let a1 = (j + 1) * 22.5deg - 2.2deg
      let pts = ()
      for i in range(0, 9) {
        let a = a0 + i / 8 * (a1 - a0)
        let rr = Re * (1 + 0.012 * calc.sin(16 * a + 0.8 * t * 1deg))
        pts.push(P(X(rr * calc.cos(a)), Y(rr * calc.sin(a))))
      }
      draw.line(..pts, stroke: (paint: col, thickness: 1.0pt))
    }
  }
})
