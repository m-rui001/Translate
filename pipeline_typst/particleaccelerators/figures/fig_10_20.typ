// 图 10.21  12 单元径向扇区 FFAG 环中 10 条闭合轨道（12–200 MeV，颜色按单元区分，来自 zgoubi.plt）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 13.96cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt)
#let W = 1063
#let H = 1060
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
// 12 个单元的颜色（按原图每 30° 扇形着色）
#let cellcols = (rgb("#4a9ad6"), rgb("#5a3a9a"), rgb("#e8c820"), rgb("#2e9e5a"), rgb("#e8a020"), rgb("#111111"),
  rgb("#5a3a9a"), rgb("#d43c2a"), rgb("#2f6fd0"), rgb("#4a9ad6"), rgb("#2e9e5a"), rgb("#e8c820"))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 74
  let x1 = 1034
  let y0 = 14
  let y1 = 1004
  let X(v) = x0 + (v + 6) / 12 * (x1 - x0)
  let Y(v) = y1 - (v + 6) / 12 * (y1 - y0)
  let cx = X(0)
  let cy = Y(0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1.1pt), fill: none)
  // 坐标轴
  draw.line(P(x0, cy), P(x1, cy), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(cx, y0), P(cx, y1), stroke: (paint: black, thickness: 0.9pt))
  // 刻度：−6..6，步长 2（上下 / 左右）
  for k in range(-6, 7).filter(q => calc.rem(q - (-6), 2) == 0) {
    draw.line(P(X(k), y1), P(X(k), y1 - 9), stroke: 0.7pt)
    draw.line(P(X(k), y0), P(X(k), y0 + 9), stroke: 0.7pt)
    if k != 0 { draw.content(P(X(k), y1 + 22), anchor: "center", text(10pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })]) }
    draw.line(P(x0, Y(k)), P(x0 + 9, Y(k)), stroke: 0.7pt)
    draw.line(P(x1, Y(k)), P(x1 - 9, Y(k)), stroke: 0.7pt)
    if k != 0 { draw.content(P(x0 - 10, Y(k)), anchor: "east", text(10pt)[#(if k < 0 { "−" + str(-k) } else { str(k) })]) }
  }
  draw.content(P(cx, cy + 26), anchor: "north", text(11pt)[0])
  draw.content(P((x0 + x1) / 2, y1 + 50), anchor: "center", text(12pt)[X [m]])
  draw.content(P(30, (y0 + y1) / 2), anchor: "center", text(12pt, rotate(-90deg)[Y [m]]))
  draw.content(P(120, 70), anchor: "west", text(12pt)[来自 zgoubi.plt])
  // 极坐标点线网格：圆 R=2,4,6 与 12 条径向线
  for R in (2, 4, 6) {
    let pts = ()
    for k in range(0, 181) {
      let a = k / 180 * 2 * calc.pi
      pts.push(P(X(R * calc.cos(a)), Y(R * calc.sin(a))))
    }
    draw.line(..pts, close: true, stroke: (paint: black, thickness: 0.9pt, dash: "dotted"))
  }
  for k in range(0, 12) {
    let a = k * 30deg
    draw.line(P(X(0), Y(0)), P(X(6 * calc.cos(a)), Y(6 * calc.sin(a))), stroke: (paint: black, thickness: 0.8pt, dash: "dotted"))
  }
  // 10 条闭合轨道 × 12 个单元：每单元为半径 r 的圆弧，单元边界处径向连接
  for e in range(0, 10) {
    // 能量从低到高：半径 4.55 → 5.0，形变幅度略增
    let Re = 4.53 + e * 0.050
    let bump = 0.07 + 0.006 * e
    for k in range(0, 12) {
      let a0 = k * 30deg + 4.2deg
      let a1 = (k + 1) * 30deg - 4.2deg
      let col = cellcols.at(k)
      let pts = ()
      for j in range(0, 25) {
        let a = a0 + (a1 - a0) * j / 24
        // 单元内圆弧半径随角度略增（螺旋扇区漂移），并在两端略收
        let rr = Re * (1 + bump * calc.sin((j / 24) * calc.pi) * 0.6 + 0.012 * calc.cos(12 * a))
        pts.push(P(X(rr * calc.cos(a)), Y(rr * calc.sin(a))))
      }
      // 与下一单元径向连接段：下一单元起点
      let a2 = (k + 1) * 30deg + 4.2deg
      let rr2 = Re * (1 + 0.012 * calc.cos(12 * a2))
      pts.push(P(X(rr2 * calc.cos(a2)), Y(rr2 * calc.sin(a2))))
      draw.line(..pts, stroke: (paint: col, thickness: 1.0pt))
    }
  }
})
