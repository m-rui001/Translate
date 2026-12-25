// 图 10.27  从 10 到 200 MeV 的加速：RF 相位、dp/p、垂直偏移 z、垂直角 p 随圈数（Pass\#）的变化
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 9.59cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1358
#let H = 868
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
#let gauss(seed) = rnd(seed * 2 + 3) + rnd(seed * 2 + 7) - 1
#let title(x0, x1, text-str) = draw.content(P((x0 + x1) / 2, 14), anchor: "north", text(8.5pt)[#text-str])
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ 左上：Phase (rad) vs Pass\# ============
  let x0 = 60
  let x1 = 640
  let y0 = 30
  let y1 = 390
  let X(pass) = x0 + pass / 12000 * (x1 - x0)
  let Yp(v) = y1 - (v - 0.315) / 0.06 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  title(x0, x1, [Zgoubi | Zpop    Phase  (rad)  vs.  Pass\#])
  for k in range(0, 6) {
    let pass = k * 2000
    draw.line(P(X(pass), y1), P(X(pass), y1 - 6), stroke: 0.5pt)
    draw.line(P(X(pass), y0), P(X(pass), y0 + 6), stroke: 0.5pt)
  }
  for (pass, lab) in ((2000, [2000.]), (4000, [4000.]), (6000, [6000.]), (8000, [8000.]), (10000, [1.E+4]), (12000, [1.2E+4])) {
    draw.content(P(X(pass), y1 + 12), anchor: "north", text(7pt)[#lab])
  }
  for (v, lab) in ((0.32, [0.32]), (0.33, [0.33]), (0.34, [0.34]), (0.35, [0.35]), (0.36, [0.36]), (0.37, [0.37])) {
    draw.line(P(x0, Yp(v)), P(x0 - 6, Yp(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Yp(v)), anchor: "east", text(7pt)[#lab])
  }
  // 束团系综：围绕 0.347 的振荡带，包络从 ±0.031 收缩到 ±0.016
  for i in range(1400) {
    let pass = rnd(11 + i * 3) * 11500
    let env = 0.016 + 0.016 * calc.exp(-pass / 4200)
    let v = 0.347 + env * (rnd(21 + i * 5) * 2 - 1) * 0.98 + 0.002 * calc.sin(pass / 60 + i)
    draw.circle(P(X(pass), Yp(v)), radius: 0.5 * u, fill: black, stroke: none)
  }
  // 明显的等间隔竖条（每圈采样）
  for k in range(0, 90) {
    let pass = 350 + k * 125
    let env = 0.016 + 0.016 * calc.exp(-pass / 4200)
    draw.circle(P(X(pass), Yp(0.347 + env * 0.96)), radius: 0.7 * u, fill: black, stroke: none)
    draw.circle(P(X(pass), Yp(0.347 - env * 0.96)), radius: 0.7 * u, fill: black, stroke: none)
  }

  // ============ 右上：dp/p vs Pass\# ============
  let rx0 = 850
  let rx1 = 1310
  let Yd(v) = y1 - (v + 4.2e-4) / 8.6e-4 * (y1 - y0)
  let RX(pass) = rx0 + pass / 12000 * (rx1 - rx0)
  draw.rect(P(rx0, y0), P(rx1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  title(rx0, rx1, [Zgoubi | Zpop    dp/p  vs.  Pass\#])
  for k in range(0, 6) {
    let pass = k * 2000
    draw.line(P(RX(pass), y1), P(RX(pass), y1 - 6), stroke: 0.5pt)
    draw.line(P(RX(pass), y0), P(RX(pass), y0 + 6), stroke: 0.5pt)
  }
  for (pass, lab) in ((2000, [2000.]), (4000, [4000.]), (6000, [6000.]), (8000, [8000.]), (10000, [1.E+4]), (12000, [1.2E+4])) {
    draw.content(P(RX(pass), y1 + 12), anchor: "north", text(7pt)[#lab])
  }
  for (v, lab) in ((4e-4, [4E-4]), (2e-4, [2E-4]), (0.0, [0.0]), (-2e-4, [−2E−4]), (-4e-4, [−4E−4])) {
    draw.line(P(rx0, Yd(v)), P(rx0 - 6, Yd(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 8, Yd(v)), anchor: "east", text(7pt)[#lab])
  }
  draw.line(P(rx0, Yd(0)), P(rx1, Yd(0)), stroke: 0.5pt)
  // 阻尼振荡包络：第一批粒子（spike 在左侧）
  for i in range(1300) {
    let pass = rnd(31 + i * 3) * 11500
    let env = 0.9e-4 + 2.7e-4 * calc.exp(-pass / 4300)
    let v = env * (rnd(41 + i * 5) * 2 - 1) * 0.98
    draw.circle(P(RX(pass), Yd(v)), radius: 0.5 * u, fill: black, stroke: none)
  }
  for k in range(0, 40) {
    let pass = 120 + k * 270
    let env = 0.9e-4 + 2.7e-4 * calc.exp(-pass / 4300)
    draw.circle(P(RX(pass), Yd(env * 0.98)), radius: 0.7 * u, fill: black, stroke: none)
    draw.circle(P(RX(pass), Yd(-env * 0.98)), radius: 0.7 * u, fill: black, stroke: none)
  }

  // ============ 左下：z (m) vs Pass\# ============
  let z0 = 470
  let z1 = 836
  let X2(pass) = x0 + pass / 12000 * (x1 - x0)
  let Yz(v) = z1 - (v + 0.004) / 0.008 * (z1 - z0)
  draw.rect(P(x0, z0), P(x1, z1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  title(x0, x1, [Zgoubi | Zpop    z  (m)  vs.  Pass\#])
  for k in range(0, 6) {
    let pass = k * 2000
    draw.line(P(X2(pass), z1), P(X2(pass), z1 - 6), stroke: 0.5pt)
    draw.line(P(X2(pass), z0), P(X2(pass), z0 + 6), stroke: 0.5pt)
  }
  for (pass, lab) in ((2000, [2000.]), (4000, [4000.]), (6000, [6000.]), (8000, [8000.]), (10000, [1.E+4]), (12000, [1.2E+4])) {
    draw.content(P(X2(pass), z1 + 12), anchor: "north", text(7pt)[#lab])
  }
  for (v, lab) in ((0.004, [0.004]), (0.003, [0.003]), (0.002, [0.002]), (0.001, [0.001]), (0.0, [0.0]), (-0.001, [−0.001]), (-0.002, [−0.002]), (-0.003, [−0.003]), (-0.004, [−0.004])) {
    draw.line(P(x0, Yz(v)), P(x0 - 6, Yz(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Yz(v)), anchor: "east", text(7pt)[#lab])
  }
  draw.line(P(x0, Yz(0)), P(x1, Yz(0)), stroke: 0.5pt)
  // 填充带：包络从 ±0.0042 收缩至 ±0.0020
  for i in range(2200) {
    let pass = rnd(51 + i * 3) * 11500
    let env = 0.0020 + 0.0022 * calc.exp(-pass / 3600)
    let frac = rnd(61 + i * 5) * 2 - 1
    let v = frac * env
    draw.circle(P(X2(pass), Yz(v)), radius: 0.5 * u, fill: black, stroke: none)
  }
  // 边沿亮线（稀疏点）
  for k in range(0, 150) {
    let pass = rnd(71 + k * 3) * 11500
    let env = 0.0020 + 0.0022 * calc.exp(-pass / 3600)
    for sgn in (-1, 1) {
      draw.circle(P(X2(pass), Yz(sgn * env * (0.995 + 0.02 * (rnd(81 + k * 5) - 0.5)))), radius: 0.7 * u, fill: black, stroke: none)
    }
  }

  // ============ 右下：p (rad) vs Pass\# ============
  let Yq(v) = z1 - (v + 9e-4) / 1.8e-3 * (z1 - z0)
  draw.rect(P(rx0, z0), P(rx1, z1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  title(rx0, rx1, [Zgoubi | Zpop    p  (rad)  vs.  Pass\#])
  for k in range(0, 6) {
    let pass = k * 2000
    draw.line(P(RX(pass), z1), P(RX(pass), z1 - 6), stroke: 0.5pt)
    draw.line(P(RX(pass), z0), P(RX(pass), z0 + 6), stroke: 0.5pt)
  }
  for (pass, lab) in ((2000, [2000.]), (4000, [4000.]), (6000, [6000.]), (8000, [8000.]), (10000, [1.E+4]), (12000, [1.2E+4])) {
    draw.content(P(RX(pass), z1 + 12), anchor: "north", text(7pt)[#lab])
  }
  for (v, lab) in ((8e-4, [8E-4]), (6e-4, [6E-4]), (4e-4, [4E-4]), (2e-4, [2E-4]), (0.0, [0.0]), (-2e-4, [−2E−4]), (-4e-4, [−4E-4]), (-6e-4, [−6E-4]), (-8e-4, [−8E−4])) {
    draw.line(P(rx0, Yq(v)), P(rx0 - 6, Yq(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 8, Yq(v)), anchor: "east", text(7pt)[#lab])
  }
  draw.line(P(rx0, Yq(0)), P(rx1, Yq(0)), stroke: 0.5pt)
  for i in range(2200) {
    let pass = rnd(91 + i * 3) * 11500
    let env = 4.0e-4 + 4.0e-4 * calc.exp(-pass / 3800)
    let v = (rnd(101 + i * 5) * 2 - 1) * env
    draw.circle(P(RX(pass), Yq(v)), radius: 0.5 * u, fill: black, stroke: none)
  }
  for k in range(0, 150) {
    let pass = rnd(111 + k * 3) * 11500
    let env = 4.0e-4 + 4.0e-4 * calc.exp(-pass / 3800)
    for sgn in (-1, 1) {
      draw.circle(P(RX(pass), Yq(sgn * env * (0.99 + 0.02 * (rnd(121 + k * 5) - 0.5)))), radius: 0.7 * u, fill: black, stroke: none)
    }
  }
})
