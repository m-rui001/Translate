// 图 9.24  SATURNE 2 的准零闭轨（左）与 TWISS 光学函数（右）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.16cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#let W = 1358
#let H = 467
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#c0392b")
  let blue = rgb("#2c3e8f")
  // ================= 左：准零闭轨 =================
  let lx0 = 90
  let lx1 = 660
  let ly0 = 42
  let ly1 = 396
  draw.content(P(360, 16), anchor: "center", text(10.5pt)[轨道， 来自 zgoubi.TWISS.out])
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let X(s) = lx0 + s / 120 * (lx1 - lx0)
  // 左轴 x,y [m]：−1.5E−5 .. 1.5E−5
  let yc = (ly0 + ly1) / 2
  for i in range(-3, 4) {
    let v = i * 0.5
    let y = yc - v / 1.5 * ((ly1 - ly0) / 2)
    draw.line(P(lx0, y), P(lx0 + 7, y), stroke: 0.5pt)
    draw.line(P(lx1, y), P(lx1 - 7, y), stroke: 0.5pt)
    let lab = if i == 0 { "0" } else if i == 1 { "5x10⁻⁶" } else if i == -1 { "−5x10⁻⁶" } else if i == 3 { "1.5x10⁻⁵" } else if i == -3 { "−1.5x10⁻⁵" } else { "1x10⁻⁵" }
    draw.content(P(lx0 - 6, y), anchor: "east", text(6.5pt)[#lab])
  }
  // 横轴 s [m] 0..120
  for i in range(0, 13) {
    let x = X(i * 10)
    draw.line(P(x, ly1), P(x, ly1 - 7), stroke: 0.5pt)
    if calc.rem(i, 2) == 0 { draw.content(P(x, ly1 + 14), anchor: "center", text(6.5pt)[#(i * 10)]) }
  }
  draw.content(P(375, ly1 + 36), anchor: "center", text(8pt)[s \u{2009} [m]])
  draw.content(P(32, 220), anchor: "center", text(8pt, rotate(-90deg)[x, y [m]]))
  // 曲线：x（红，三角波，周期 25.6 m，幅值 1.1e-5）、y（蓝，≈0）
  let xpts = ()
  for k in range(0, 201) {
    let s = k / 200 * 105
    let ph = calc.rem(s / 25.6, 1.0)
    let tri = if ph < 0.5 { -1 + 4 * ph } else { 3 - 4 * ph }
    // 实际形状：缓升+陡降（顶点在 13.5 m 附近），采用带谐波的三角近似
    let v = (tri * 0.85 + 0.15 * calc.sin(2 * calc.pi * s / 25.6)) * 1.1e-5
    xpts.push(P(X(s), yc - v / 1.5 * ((ly1 - ly0) / 2)))
  }
  draw.line(..xpts, stroke: (paint: red, thickness: 0.8pt))
  draw.line(P(X(0), yc), P(X(105), yc), stroke: (paint: blue, thickness: 0.8pt))
  // 图例
  draw.line(P(330, 60), P(356, 60), stroke: (paint: red, thickness: 0.8pt))
  draw.content(P(362, 60), anchor: "west", text(7pt)[x])
  draw.line(P(400, 60), P(426, 60), stroke: (paint: blue, thickness: 0.8pt))
  draw.content(P(432, 60), anchor: "west", text(7pt)[y])

  // ================= 右：光学函数 =================
  let rx0 = 760
  let rx1 = 1332
  let ry0 = 40
  let ry1 = 396
  draw.content(P(1046, 16), anchor: "center", text(10.5pt)[光学函数， 来自 zgoubi.TWISS.out])
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let RX(s) = rx0 + s / 120 * (rx1 - rx0)
  let RY(v) = ry1 - v / 16 * (ry1 - ry0)
  for i in range(0, 9) {
    let v = i * 2
    draw.line(P(rx0, RY(v)), P(rx0 + 7, RY(v)), stroke: 0.5pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 7, RY(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 6, RY(v)), anchor: "east", text(6.5pt)[#v])
    draw.content(P(rx1 + 6, RY(v)), anchor: "west", text(6.5pt)[#v])
  }
  for i in range(0, 13) {
    let x = RX(i * 10)
    draw.line(P(x, ry1), P(x, ry1 - 7), stroke: 0.5pt)
    if calc.rem(i, 2) == 0 { draw.content(P(x, ry1 + 14), anchor: "center", text(6.5pt)[#(i * 10)]) }
  }
  draw.content(P(1046, ry1 + 36), anchor: "center", text(8pt)[s \u{2009} [m]])
  draw.content(P(720, 220), anchor: "center", text(8pt, rotate(-90deg)[βx, βy [m]]))
  draw.content(P(1350, 220), anchor: "center", text(8pt, rotate(90deg)[ηx, ηy [m]]))
  // βx（红）、βy（蓝）：4 周期 FODO 晶格，峰 16、谷 1.6
  let bx = ()
  let by = ()
  for k in range(0, 301) {
    let s = k / 300 * 105
    bx.push(P(RX(s), RY(8.8 + 7.1 * calc.abs(calc.cos(calc.pi * s / 12.8)) * (0.9 + 0.1 * calc.abs(calc.cos(calc.pi * s / 12.8))))))
    by.push(P(RX(s), RY(8.8 - 7.1 * calc.abs(calc.cos(calc.pi * s / 12.8)))))
  }
  // 更贴近原图的尖峰形状：用 |cos| 的 0.5 次幂
  let bx2 = ()
  let by2 = ()
  for k in range(0, 301) {
    let s = k / 300 * 105
    let sh = calc.pow(calc.abs(calc.cos(calc.pi * (s - 6.4) / 12.8)), 0.55)
    bx2.push(P(RX(s), RY(1.8 + 14.2 * sh)))
    by2.push(P(RX(s), RY(16.0 - 14.2 * calc.pow(calc.abs(calc.sin(calc.pi * (s - 6.4) / 12.8)), 0.55))))
  }
  draw.line(..bx2, stroke: (paint: red, thickness: 0.8pt))
  draw.line(..by2, stroke: (paint: blue, thickness: 0.8pt))
  // 图例
  draw.line(P(1000, 60), P(1026, 60), stroke: (paint: red, thickness: 0.8pt))
  draw.content(P(1032, 60), anchor: "west", text(7pt)[$β_x$])
  draw.line(P(1080, 60), P(1106, 60), stroke: (paint: blue, thickness: 0.8pt))
  draw.content(P(1112, 60), anchor: "west", text(7pt)[$β_y$])
})
