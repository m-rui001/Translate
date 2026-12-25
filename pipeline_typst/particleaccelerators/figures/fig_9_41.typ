// 图 9.30  Cornell RCS 加速过程（5 GeV 处，5000 圈）Y、Z、dp/p 随圈数演化
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 3.14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#let W = 1358
#let H = 284
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
#let gauss(seed) = rnd(seed * 2 + 3) + rnd(seed * 2 + 7) - 1
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============== 面板 1：Y vs turn ==============
  draw.content(P(8, 4), anchor: "north-west", text(8pt)[Zgoubi | Zpop])
  draw.content(P(8, 17), anchor: "north-west", text(6pt)[06-10-2017])
  draw.content(P(205, 6), anchor: "north", text(8.5pt)[Y 随 圈数 变化])
  let x0 = 40
  let x1 = 446
  let y0 = 22
  let y1 = 268
  let yc = 145
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X1(t) = x0 + t / 7900 * (x1 - x0)
  let Y1(v) = yc - v / 0.006 * ((y1 - y0) / 2)
  draw.line(P(x0, yc), P(x1, yc), stroke: (paint: black, thickness: 0.5pt))
  for k in range(1, 8) {
    let t = k * 1000
    draw.line(P(X1(t), y1), P(X1(t), y1 - 6), stroke: 0.5pt)
    draw.line(P(X1(t), y0), P(X1(t), y0 + 6), stroke: 0.5pt)
    if k <= 7 { draw.content(P(X1(t), y1 + 12), anchor: "center", text(6pt)[#t]) }
  }
  for (v, lab) in ((0.006, [0.006]), (0.004, [0.004]), (0.002, [0.002]), (0.0, [0.0]), (-0.002, [−0.002]), (-0.004, [−0.004]), (-0.006, [−0.006])) {
    draw.content(P(x0 - 4, Y1(v)), anchor: "east", text(6pt)[#lab])
    draw.line(P(x0, Y1(v)), P(x0 + 5, Y1(v)), stroke: 0.4pt)
  }
  // 蓝色竖线 5000 圈（5 GeV）
  draw.line(P(X1(5000), y0), P(X1(5000), y1), stroke: (paint: rgb("#2b5fd0"), thickness: 1pt))
  draw.content(P(X1(5000) - 10, 220), anchor: "east", text(6.5pt, fill: rgb("#2b5fd0"))[5 GeV])
  // 粒子数据：0–2500 圈相干振荡（虚线感），2500–5000 圈平稳，5000 圈后反阻尼增长
  for i in range(900) {
    let t = rnd(11 + i * 3) * 7800
    let env = if t < 2600 { 0.0018 + 0.0020 * calc.exp(-t / 1400) } else if t < 5000 { 0.0022 + 0.0002 * calc.sin(t / 90) } else { 0.0020 + 0.0022 * ((t - 5000) / 2800) }
    let yv = env * calc.sin(t / 18 + i * 0.7) + 0.0006 * gauss(21 + i * 3)
    if t < 2600 { yv *= (0.6 + 0.4 * calc.abs(calc.sin(t / 70))) }
    draw.circle(P(X1(t), Y1(yv)), radius: 0.9 * u, fill: black, stroke: none)
  }

  // ============== 面板 2：Z vs turn ==============
  draw.content(P(478, 4), anchor: "north-west", text(8pt)[Zgoubi | Zpop])
  draw.content(P(478, 17), anchor: "north-west", text(6pt)[27-09-2017])
  draw.content(P(680, 6), anchor: "north", text(8.5pt)[Z 随 圈数 变化])
  let zx0 = 488
  let zx1 = 892
  let zy0 = 22
  let zy1 = 268
  let zyc = 145
  draw.rect(P(zx0, zy0), P(zx1, zy1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X2(t) = zx0 + (t - 50) / 1850 * (zx1 - zx0)
  let Y2(v) = zyc - v / 0.022 * ((zy1 - zy0) / 2)
  draw.line(P(zx0, zyc), P(zx1, zyc), stroke: (paint: black, thickness: 0.5pt))
  for k in range(1, 5) {
    let t = k * 400
    draw.line(P(X2(t), zy1), P(X2(t), zy1 - 6), stroke: 0.5pt)
    draw.line(P(X2(t), zy0), P(X2(t), zy0 + 6), stroke: 0.5pt)
    draw.content(P(X2(t), zy1 + 12), anchor: "center", text(6pt)[#t])
  }
  for (v, lab) in ((0.02, [0.02]), (0.015, [0.015]), (0.01, [0.01]), (0.005, [0.005]), (0.0, [0.0]), (-0.005, [−0.005]), (-0.01, [−0.01]), (-0.015, [−0.015]), (-0.02, [−0.02])) {
    draw.content(P(zx0 - 4, Y2(v)), anchor: "east", text(6pt)[#lab])
    draw.line(P(zx0, Y2(v)), P(zx0 + 5, Y2(v)), stroke: 0.4pt)
  }
  // Z 粒子云：包络约 0.012 → 0.008 缓慢收缩
  for i in range(900) {
    let t = 50 + rnd(31 + i * 3) * 1800
    let env = 0.010 * calc.exp(-t / 1400) + 0.0045
    let zv = env * gauss(41 + i * 5) * 1.3
    draw.circle(P(X2(t), Y2(zv)), radius: 0.9 * u, fill: black, stroke: none)
  }

  // ============== 面板 3：dp/p vs turn ==============
  draw.content(P(946, 4), anchor: "north-west", text(8pt)[Zgoubi | Zpop])
  draw.content(P(946, 17), anchor: "north-west", text(6pt)[06-10-2017])
  draw.content(P(1145, 6), anchor: "north", text(8.5pt)[dp/p 随 圈数 变化])
  let px0 = 958
  let px1 = 1330
  let py0 = 22
  let py1 = 268
  let pyc = 145
  draw.rect(P(px0, py0), P(px1, py1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X3(t) = px0 + t / 7900 * (px1 - px0)
  let Y3(v) = pyc - v / 0.0014 * ((py1 - py0) / 2)
  draw.line(P(px0, pyc), P(px1, pyc), stroke: (paint: black, thickness: 0.5pt))
  for k in range(1, 8) {
    let t = k * 1000
    draw.line(P(X3(t), py1), P(X3(t), py1 - 6), stroke: 0.5pt)
    draw.line(P(X3(t), py0), P(X3(t), py0 + 6), stroke: 0.5pt)
    draw.content(P(X3(t), py1 + 12), anchor: "center", text(6pt)[#t])
  }
  for (v, lab) in ((0.001, [0.001]), (0.0, [0.0]), (-0.001, [−0.001])) {
    draw.content(P(px0 - 4, Y3(v)), anchor: "east", text(6pt)[#lab])
    draw.line(P(px0, Y3(v)), P(px0 + 5, Y3(v)), stroke: 0.4pt)
  }
  draw.line(P(X3(5000), py0), P(X3(5000), py1), stroke: (paint: rgb("#2b5fd0"), thickness: 1pt))
  draw.content(P(X3(5000) - 10, 220), anchor: "east", text(6.5pt, fill: rgb("#2b5fd0"))[5 GeV])
  for i in range(900) {
    let t = rnd(51 + i * 3) * 7800
    let env = if t < 2600 { 0.00075 * calc.exp(-t / 1900) + 0.00008 } else if t < 5000 { 0.00015 } else { 0.00012 + 0.00115 * ((t - 5000) / 2800) }
    let dv = env * calc.sin(t / 19 + i * 0.6) + 0.00012 * gauss(61 + i * 3)
    if t < 2600 { dv *= (0.5 + 0.5 * calc.abs(calc.sin(t / 75))) }
    draw.circle(P(X3(t), Y3(dv)), radius: 0.9 * u, fill: black, stroke: none)
  }
})
