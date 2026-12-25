// 图 10.12  螺旋扇区 FFAG 大稳定性极限（1000 圈）：左 R'(rad) vs R(m)；右 y'(rad) vs y(m)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 4.96cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 1356
#let H = 448
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
#let gauss(seed) = rnd(seed * 2 + 3) + rnd(seed * 2 + 7) - 1
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：R' vs R =================
  let x0 = 52
  let x1 = 652
  let y0 = 36
  let y1 = 404
  let yc = (y0 + y1) / 2 + 8
  let X(r) = x0 + (r - 2.7) / 0.82 * (x1 - x0)
  let Y(v) = yc - v / 0.48 * ((y1 - y0) / 2)
  draw.content(P(350, 6), anchor: "north", text(10pt)[R'  (rad) 随 R   (m) 变化])
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(x0, yc), P(x1, yc), stroke: (paint: black, thickness: 0.8pt))
  // x 轴 2.7..3.5（步长 0.1）
  for k in range(0, 9) {
    let r = 2.7 + k * 0.1
    draw.line(P(X(r), y1), P(X(r), y1 - 6), stroke: 0.5pt)
    draw.line(P(X(r), y0), P(X(r), y0 + 6), stroke: 0.5pt)
    draw.content(P(X(r), y1 + 16), anchor: "center", text(8pt)[#(if k == 0 { "2.7" } else { str(calc.round(r, digits: 1)) })])
  }
  // y 轴 −0.2..0.4
  for (v, lab) in ((0.4, [0.4]), (0.3, [0.3]), (0.2, [0.2]), (0.1, [0.1]), (0.0, [0.0]), (-0.1, [−0.1]), (-0.2, [−0.2])) {
    draw.line(P(x0, Y(v)), P(x0 + 6, Y(v)), stroke: 0.5pt)
    draw.line(P(x1, Y(v)), P(x1 - 6, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(8pt)[#lab])
  }
  // 外稳定性极限边界（大弧线：从左 (2.7,0.26) 上翘至 (2.9,0.45)，再下降至 (3.5,-0.1) 等）
  let limit(pts) = draw.line(..pts.map(p => P(X(p.at(0)), Y(p.at(1)))), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  limit(((2.7, 0.26), (2.76, 0.34), (2.84, 0.40), (2.92, 0.42), (2.96, 0.40)))
  limit(((2.87, 0.10), (2.92, 0.21), (3.00, 0.31), (3.08, 0.39), (3.16, 0.40)))
  limit(((3.08, 0.25), (3.15, 0.20), (3.20, 0.12), (3.25, 0.04), (3.35, 0.0), (3.45, -0.05), (3.52,-0.22)))
  limit(((3.10, -0.13), (3.20, -0.12), (3.30, -0.09), (3.40, -0.03), (3.50, 0.02), (3.52,-0.22)))
  limit(((2.7, -0.11), (2.78, -0.05), (2.86, 0.05), (2.92, 0.10), (2.98, 0.15)))
  limit(((2.7, -0.06), (2.78, 0.0), (2.86, 0.10), (2.92, 0.14), (3.0, 0.2)))
  // 三个能量内岛（倾斜椭圆，虚线点云边界）
  let ell(cx, cy, rx, ry, th) = {
    let pts = ()
    for k in range(0, 81) {
      let t = k / 80 * 2 * calc.pi
      let ex = rx * calc.cos(t)
      let ey = ry * calc.sin(t)
      pts.push(P(X(cx + ex * calc.cos(th) - ey * calc.sin(th)), Y(cy + ex * calc.sin(th) + ey * calc.cos(th))))
    }
    draw.line(..pts, close: true, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
    // 岛内散点
    for i in range(120) {
      let t = rnd(11 + i * 3) * 2 * calc.pi
      let rr = 0.82 + 0.16 * rnd(21 + i * 5)
      let ex = rx * rr * calc.cos(t)
      let ey = ry * rr * calc.sin(t)
      draw.circle(P(X(cx + ex * calc.cos(th) - ey * calc.sin(th)), Y(cy + ex * calc.sin(th) + ey * calc.cos(th))), radius: 0.7 * u, fill: black, stroke: none)
    }
  }
  ell(2.86, 0.30, 0.065, 0.045, 0.35rad)
  ell(2.99, 0.155, 0.06, 0.075, 0.15rad)
  ell(3.36, 0.04, 0.075, 0.055, -0.35rad)
  // 标签
  draw.content(P(X(2.80), Y(0.43)), anchor: "center", text(10pt)[15 MeV])
  draw.content(P(X(2.99), Y(0.33)), anchor: "center", text(10pt)[60 MeV])
  draw.content(P(X(3.37), Y(0.17)), anchor: "center", text(10pt)[180 MeV])

  // ================= 右：y' vs y =================
  let rx0 = 736
  let rx1 = 1340
  let ry0 = 36
  let ry1 = 404
  let ryc = (ry0 + ry1) / 2
  let RX(y) = rx0 + (y + 0.088) / 0.176 * (rx1 - rx0)
  let RY(v) = ryc - v / 0.13 * ((ry1 - ry0) / 2)
  draw.content(P(1040, 6), anchor: "north", text(10pt)[y'  (rad) 随 y   (m) 变化])
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(rx0, ryc), P(rx1, ryc), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(RX(0), ry0), P(RX(0), ry1), stroke: (paint: black, thickness: 0.8pt))
  for k in range(-2, 3) {
    let yv = k * 0.04
    draw.line(P(RX(yv), ry1), P(RX(yv), ry1 - 6), stroke: 0.5pt)
    draw.line(P(RX(yv), ry0), P(RX(yv), ry0 + 6), stroke: 0.5pt)
    draw.content(P(RX(yv), ry1 + 16), anchor: "center", text(8pt)[#(if k < 0 { "−" + str(calc.round(-yv, digits: 2)) } else if k == 0 { "0.0" } else { str(calc.round(yv, digits: 2)) })])
  }
  for (v, lab) in ((0.06, [0.06]), (0.04, [0.04]), (0.02, [0.02]), (0.0, [0.0]), (-0.02, [−0.02]), (-0.04, [−0.04]), (-0.06, [−0.06])) {
    draw.line(P(rx0, RY(v)), P(rx0 + 6, RY(v)), stroke: 0.5pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 6, RY(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 6, RY(v)), anchor: "east", text(8pt)[#lab])
  }
  // 15 MeV 与 180 MeV 的散点带（正相关椭圆带）
  for (amp, cy, lab, tx, ty) in ((0.055, 0.010, "15MeV", -0.048, 0.030), (0.045, -0.010, "180MeV", 0.025, -0.025)) {
    let th = 32deg
    for i in range(700) {
      let u1 = gauss(101 + i * 3)
      let u2 = gauss(201 + i * 5)
      let ex = 0.045 * u1
      let ey = 0.010 * u2 + 0.008 * calc.sin(ex * 40) * 0.3
      let yv = cy + ex * calc.cos(th) + amp * 0.1 * u2
      let ypv = cy * 0.9 + ex * calc.sin(th) + ey * calc.cos(th) * 0.9
      draw.circle(P(RX(yv), RY(ypv)), radius: 0.65 * u, fill: black, stroke: none)
    }
    draw.content(P(RX(tx), RY(ty)), anchor: "center", text(10pt, weight: "bold")[#lab])
  }
})
