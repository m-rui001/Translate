// 图 10.36  垂直运动：左 z [m] 对 X [rad]；右 z²/inv_Z [m] 对 X [rad]（15 与 180 MeV，多粒子）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.43cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1358
#let H = 492
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 非线性哈希伪随机
#let rnd(seed) = {
  let x = calc.sin(seed * 12.9898 + 78.233) * 43758.5453
  x - calc.floor(x)
}
#let dots(cx, cy, col, r: 0.55) = draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：z vs X =================
  let x0 = 66
  let x1 = 654
  let y0 = 24
  let y1 = 462
  let X(v) = x0 + (v + 0.08) / 0.76 * (x1 - x0)
  let Y(v) = y1 - (v + 1.75e-4) / 3.5e-4 * (y1 - y0)
  draw.content(P(126, 2), anchor: "north-west", text(9pt)[Zgoubi | Zpop])
  draw.content(P((x0 + x1) / 2, 2), anchor: "north", text(9pt)[z  (m) 随 X  (rad) 变化])
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: (paint: black, thickness: 0.9pt))
  // x 轴刻度 0.0 0.2 0.4 0.6
  for k in range(0, 5) {
    let v = k * 0.2
    draw.line(P(X(v), y1), P(X(v), y1 - 6), stroke: 0.5pt)
    draw.line(P(X(v), y0), P(X(v), y0 + 6), stroke: 0.5pt)
    draw.content(P(X(v), y1 + 12), anchor: "north", text(8pt)[#(if k == 0 { "0.0" } else { str(calc.round(v, digits: 1)) })])
  }
  // y 轴刻度 ±0.5, 1.0, 1.5 (×1e-4)
  for (v, lab) in ((-1.5e-4, [−1.5]), (-1.0e-4, [−1.]), (-0.5e-4, [−0.5]), (-0.25e-4, [−0.5]), (0.0, [0.0]), (0.5e-4, [0.5]), (1.0e-4, [1.]), (1.5e-4, [1.5])) {
    draw.line(P(x0, Y(v)), P(x0 + 6, Y(v)), stroke: 0.5pt)
    draw.line(P(x1, Y(v)), P(x1 - 6, Y(v)), stroke: 0.5pt)
  }
  for (v, lab) in ((-1.5e-4, [1.5]), (-1.0e-4, [1]), (-0.5e-4, [0.5]), (0.0, [0.0]), (0.5e-4, [0.5]), (1.0e-4, [1]), (1.5e-4, [1.5])) {
    draw.content(P(x0 - 22, Y(v)), anchor: "center", text(7.5pt)[#lab])
    draw.content(P(x0 - 12, Y(v) + 10), anchor: "center", text(6.5pt)[E−4])
  }
  draw.content(P(x0 + 68, Y(2.0e-4)), anchor: "center", text(11pt)[15 MeV])
  draw.content(P((x0 + x1) / 2, Y(2.05e-4)), anchor: "center", text(13pt)[180 MeV])
  // 粒子分布：两束能量各 70 条轨迹，形成上下包络；沿 X 离散采样（垂直线状）
  let trace(E) = {
    let e = if E == 15 { 0 } else { 1 }
    let amp = if e == 0 { 0.85 } else { 1.45 }
    let xc = 0.30
    for j in range(0, 70) {
      let ph = rnd(1000 + j * 13 + e * 7)
      let a = (0.15 + 0.85 * rnd(2000 + j * 17 + e * 3)) * amp
      let pts = ()
      for i in range(0, 125) {
        let xv = -0.04 + i * 0.0061
        // 包络：在 x=0.30 附近收束（V 形）
        let env = 0.25 + 0.75 * calc.abs(xv - xc) / 0.36
        let z = a * 1e-4 * env * (0.45 + 0.55 * calc.cos(7.5 * xv + ph * 0.3)) * (0.65 + 0.35 * calc.sin(ph * 6))
        if calc.rem(i, 2) == 0 { draw.circle(P(X(xv), Y(z)), radius: 0.45 * u, fill: black, stroke: none) }
      }
    }
  }
  trace(15)
  trace(180)
  // x 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 30), anchor: "north", text(9pt)[X (rad)])

  // ================= 右：z^2/inv_Z vs X =================
  let rx0 = 758
  let rx1 = 1340
  let RX(v) = rx0 + (v + 0.08) / 0.76 * (rx1 - rx0)
  let RY(v) = y1 - (v - 0.1) / 3.65 * (y1 - y0)
  draw.content(P(800, 2), anchor: "north-west", text(9pt)[Zgoubi | Zpop])
  draw.content(P((rx0 + rx1) / 2, 2), anchor: "north", text(9pt)[z²/inv_Z  (m) 随 X  (rad) 变化])
  draw.rect(P(rx0, y0), P(rx1, y1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  for k in range(0, 5) {
    let v = k * 0.2
    draw.line(P(RX(v), y1), P(RX(v), y1 - 6), stroke: 0.5pt)
    draw.line(P(RX(v), y0), P(RX(v), y0 + 6), stroke: 0.5pt)
    draw.content(P(RX(v), y1 + 12), anchor: "north", text(8pt)[#(if k == 0 { "0.0" } else { str(calc.round(v, digits: 1)) })])
  }
  for k in range(0, 8) {
    let v = 0.5 + k * 0.5
    draw.line(P(rx0, RY(v)), P(rx0 + 6, RY(v)), stroke: 0.5pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 6, RY(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 8, RY(v)), anchor: "east", text(8pt)[#(str(calc.round(v, digits: 1)))])
  }
  draw.content(P(rx0 + 76, RY(3.4)), anchor: "center", text(11pt)[15 MeV])
  draw.content(P((rx0 + rx1) / 2 + 20, RY(3.4)), anchor: "center", text(13pt)[180 MeV])
  // 曲线族：两能量交汇的 X 形扇面（离散点）
  for E in (15, 180) {
    let e = if E == 15 { 0 } else { 1 }
    for j in range(0, 26) {
      let frac = j / 25
      let pts = ()
      for i in range(0, 150) {
        let xv = -0.04 + i * 0.0051
        let r = (if e == 0 {
          1.5 + 1.15 * (0.55 + 0.45 * calc.cos(xv * 11 + frac * 3)) * calc.exp(-calc.pow((xv - 0.07) / 0.13, 2)) + 0.55 * frac
        } else {
          1.75 + 1.65 * (0.5 + 0.5 * calc.sin(xv * 9 + frac * 0.8)) * calc.exp(-calc.pow((xv - 0.35) / 0.16, 2)) - 0.35 * frac
        })
        if calc.rem(i, 2) == 0 { draw.circle(P(RX(xv), RY(r * 0.98)), radius: 0.5 * u, fill: black, stroke: none) }
      }
    }
  }
  draw.content(P((rx0 + rx1) / 2, y1 + 30), anchor: "north", text(9pt)[X (rad)])
})
