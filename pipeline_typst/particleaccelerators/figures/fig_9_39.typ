// 图 9.28  Cornell RCS 的准零闭轨（左）与 TWISS 光学函数（右，βx、βy、ηx、ηy）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 4.71cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#let W = 1358
#let H = 426
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let purp = rgb("#5e3a99")
#let blue = rgb("#2b9ad6")
#let teal = rgb("#2c9b83")
#let gold = rgb("#d8a020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：闭轨 =================
  let lx0 = 80
  let lx1 = 592
  let ly0 = 42
  let ly1 = 386
  draw.content(P(335, 16), anchor: "center", text(9pt)[轨道， 来自 zgoubi.TWISS.out])
  draw.rect(P(lx0, ly0), P(lx1, ly1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X(s) = lx0 + s / 800 * (lx1 - lx0)
  let yc = (ly0 + ly1) / 2
  let Y(v) = yc - v / 4e-6 * ((ly1 - ly0) / 2)
  // 刻度：横 0..800 步长 50；纵 ±1,2,3,4 ×10^-6
  for k in range(0, 17) {
    let s = k * 50
    let len = if calc.rem(k, 2) == 0 { 7 } else { 4 }
    draw.line(P(X(s), ly1), P(X(s), ly1 - len), stroke: 0.5pt)
    draw.line(P(X(s), ly0), P(X(s), ly0 + len), stroke: 0.5pt)
    if calc.rem(k, 2) == 0 { draw.content(P(X(s), ly1 + 13), anchor: "center", text(6.5pt)[#s]) }
  }
  for i in range(-8, 9) {
    let v = i * 0.5e-6
    let len = if calc.rem(i, 2) == 0 { 7 } else { 4 }
    draw.line(P(lx0, Y(v)), P(lx0 + len, Y(v)), stroke: 0.5pt)
    draw.line(P(lx1, Y(v)), P(lx1 - len, Y(v)), stroke: 0.5pt)
    if calc.rem(i, 4) == 0 and i != 0 {
      let lab = if i > 0 { "4x10⁻⁶" } else if i == 4 { "2x10⁻⁶" } else if i == -4 { "−2x10⁻⁶" } else if i == -8 { "−4x10⁻⁶" } else { "" }
    }
  }
  draw.content(P(lx0 - 8, Y(4e-6)), anchor: "east", text(6.5pt)[4x10⁻⁶])
  draw.content(P(lx0 - 8, Y(2e-6)), anchor: "east", text(6.5pt)[2x10⁻⁶])
  draw.content(P(lx0 - 8, Y(0)), anchor: "east", text(6.5pt)[0])
  draw.content(P(lx0 - 8, Y(-2e-6)), anchor: "east", text(6.5pt)[−2x10⁻⁶])
  draw.content(P(lx0 - 8, Y(-3e-6)), anchor: "east", text(6.5pt)[−3x10⁻⁶])
  draw.content(P(335, ly1 + 34), anchor: "center", text(8pt)[s \u{2009} [m]])
  draw.content(P(28, 214), anchor: "center", text(8pt, rotate(-90deg)[x, y [m]]))
  // x 曲线（紫）：多周期锯齿振荡，幅值约 3e-6
  let xs = ()
  for k in range(0, 400) {
    let s = k / 400 * 786
    let ph = calc.rem(s / 100.0, 1.0)
    let base = 2.2e-6 * calc.sin(2 * calc.pi * s / 100) * (0.55 + 0.45 * calc.abs(calc.sin(2 * calc.pi * s / 37)))
    base += 0.6e-6 * calc.sin(2 * calc.pi * s / 220)
    xs.push(P(X(s), Y(base)))
  }
  draw.line(..xs, stroke: (paint: purp, thickness: 0.6pt))
  // y 曲线（蓝）：≈0 平线
  draw.line(P(X(0), Y(0.15e-6)), P(X(790), Y(0.1e-6)), stroke: (paint: blue, thickness: 0.7pt))
  // 图例
  draw.content(P(158, 352), anchor: "west", text(6.5pt)[x])
  draw.content(P(268, 352), anchor: "west", text(6.5pt)[y])
  draw.line(P(180, 356), P(206, 356), stroke: (paint: purp, thickness: 0.7pt))
  draw.line(P(286, 356), P(312, 356), stroke: (paint: blue, thickness: 0.7pt))

  // ================= 右：光学函数 =================
  let rx0 = 700
  let rx1 = 1300
  let ry0 = 55
  let ry1 = 386
  draw.content(P(1002, 16), anchor: "center", text(9pt)[光学函数， 来自 zgoubi.TWISS.out])
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let RX(s) = rx0 + s / 800 * (rx1 - rx0)
  let RY(v) = ry1 - v / 30 * (ry1 - ry0)        // 左轴 β [m] 0..30
  let RYE(v) = ry1 - (v - 0.5) / 3.0 * (ry1 - ry0)  // 右轴 η 0.5..3.5
  // 横轴（上下）：0..800 步长 100/50
  for k in range(0, 17) {
    let s = k * 50
    let len = if calc.rem(k, 2) == 0 { 7 } else { 4 }
    draw.line(P(RX(s), ry1), P(RX(s), ry1 - len), stroke: 0.5pt)
    draw.line(P(RX(s), ry0), P(RX(s), ry0 + len), stroke: 0.5pt)
    if calc.rem(k, 2) == 0 and k > 0 { draw.content(P(RX(s), ry0 - 10), anchor: "center", text(6.5pt)[#s]) }
    if calc.rem(k, 2) == 0 { draw.content(P(RX(s), ry1 + 13), anchor: "center", text(6.5pt)[#s]) }
  }
  // 左轴 β 0..30，步长 5
  for i in range(0, 7) {
    let v = i * 5
    draw.line(P(rx0, RY(v)), P(rx0 + 7, RY(v)), stroke: 0.5pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 7, RY(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 6, RY(v)), anchor: "east", text(6.5pt)[#v])
  }
  // 右轴 η 0.5..3.5，步长 0.5
  for i in range(0, 7) {
    let v = 0.5 + i * 0.5
    draw.line(P(rx1, RYE(v)), P(rx1 - 7, RYE(v)), stroke: 0.5pt)
    draw.content(P(rx1 + 6, RYE(v)), anchor: "west", text(6.5pt)[#(if i == 0 { "0.5" } else { str(v) })])
  }
  draw.content(P(1002, ry1 + 34), anchor: "center", text(8pt)[s \u{2009} [m]])
  draw.content(P(654, 220), anchor: "center", text(8pt, rotate(-90deg)[$β_x, β_y$ [m]]))
  draw.content(P(1348, 220), anchor: "center", text(8pt, rotate(90deg)[$η_x, η_y$]))
  // βx（紫）、βy（蓝）：高频率尖峰 4..29 m
  let bx = ()
  let by = ()
  for k in range(0, 1201) {
    let s = k / 1200 * 786
    let c = calc.abs(calc.cos(calc.pi * s / 28.0))
    let vx = 6 + 22 * calc.pow(c, 0.7) * (0.8 + 0.2 * calc.abs(calc.sin(2 * calc.pi * s / 140)))
    bx.push(P(RX(s), RY(vx)))
    let vy = 13 + 15 * calc.pow(calc.abs(calc.sin(calc.pi * s / 28.0)), 0.6) * (0.55 + 0.45 * calc.abs(calc.cos(2 * calc.pi * s / 170)))
    by.push(P(RX(s), RY(vy)))
  }
  draw.line(..bx, stroke: (paint: purp, thickness: 0.45pt))
  draw.line(..by, stroke: (paint: blue, thickness: 0.45pt))
  // ηx（青）：约 1.2–1.5，慢起伏；ηy（金）：≈0.28 平线
  let ex = ()
  for k in range(0, 201) {
    let s = k / 200 * 786
    ex.push(P(RX(s), RYE(1.25 + 0.16 * calc.sin(2 * calc.pi * s / 190) + 0.04 * calc.sin(2 * calc.pi * s / 37))))
  }
  draw.line(..ex, stroke: (paint: teal, thickness: 0.7pt))
  draw.line(P(RX(0), RYE(0.27)), P(RX(786), RYE(0.27)), stroke: (paint: gold, thickness: 0.8pt))
  // 图例（底部中央）
  let leg(x, lab, col) = { draw.line(P(x, 364), P(x + 26, 364), stroke: (paint: col, thickness: 0.8pt)); draw.content(P(x + 32, 364), anchor: "west", text(7pt)[#lab]) }
  leg(880, $β_x$, purp)
  leg(960, $β_y$, blue)
  leg(1040, $η_x$, teal)
  leg(1120, $η_y$, gold)
})
