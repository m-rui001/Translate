// 图 9.36（正文内大图）同号偶极子情形的多粒子运动：(a) Y [m]、(b) Z [m]、(c) dp/p 随圈数（0–6000）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.44cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1181
#let H = 822
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================== (a) Y [m] vs turn ==================
  let x0 = 100
  let x1 = 1158
  let X(t) = x0 + t / 6000 * (x1 - x0)
  let p1y0 = 28
  let p1y1 = 190
  let Y1(v) = p1y1 - (v + 0.03) / 0.075 * (p1y1 - p1y0)
  draw.rect(P(x0, p1y0), P(x1, p1y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for k in range(0, 7) {
    let t = k * 1000
    draw.line(P(X(t), p1y1), P(X(t), p1y1 - 7), stroke: 0.5pt)
    draw.line(P(X(t), p1y0), P(X(t), p1y0 + 7), stroke: 0.5pt)
    draw.content(P(X(t), p1y1 + 16), anchor: "center", text(9pt)[#t])
  }
  for (v, lab) in ((0.03, [0.03]), (0.02, [0.02]), (0.01, [0.01]), (0.0, [0]), (-0.01, [−0.01]), (-0.02, [−0.02]), (-0.03, [−0.03])) {
    draw.line(P(x0, Y1(v)), P(x0 + 7, Y1(v)), stroke: 0.5pt)
    draw.line(P(x1, Y1(v)), P(x1 - 7, Y1(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Y1(v)), anchor: "east", text(9pt)[#lab])
  }
  draw.content(P(38, 110), anchor: "center", text(10pt, rotate(-90deg)[Y [m]]))
  draw.content(P(626, p1y1 + 36), anchor: "center", text(10pt)[圈数])
  draw.content(P(112, 52), anchor: "west", text(11pt)[Y])
  draw.content(P(1150, 40), anchor: "east", text(12pt)[(a)])
  // 多条彩色轨迹（黄、橙、蓝、绿），拟周期振荡
  let cols1 = (rgb("#e8d020"), rgb("#e8a020"), rgb("#2b9ad6"), rgb("#2e9e4a"), rgb("#e8d020"), rgb("#e8a020"), rgb("#2b9ad6"))
  for j in range(7) {
    let pts = ()
    let ph = j * 0.9
    let per = 520 + j * 85
    let amp = 0.0105 + 0.0045 * calc.rem(j, 3)
    for k in range(0, 241) {
      let t = k / 240 * 6000
      let mod = 0.55 + 0.45 * calc.sin(2 * calc.pi * t / (1900 + j * 130) + ph)
      let v = amp * mod * calc.sin(2 * calc.pi * t / per + ph) + 0.0035 * calc.sin(2 * calc.pi * t / (870 + 40 * j) + 2 * ph) + 0.0045 * calc.sin(2 * calc.pi * t / 420 + ph * 0.5)
      pts.push(P(X(t), Y1(v)))
    }
    draw.line(..pts, stroke: (paint: cols1.at(j), thickness: 0.55pt))
  }
  // 少数轨迹用点状（模拟原图点线）
  for j in range(2) {
    let pts = ()
    let ph = 2.2 + j
    for k in range(0, 121) {
      let t = k / 120 * 6000
      let v = 0.02 * calc.sin(2 * calc.pi * t / 640 + ph) * (0.6 + 0.4 * calc.sin(2 * calc.pi * t / 1500 + 1.2))
      pts.push(P(X(t), Y1(v)))
      if calc.rem(k, 3) == 0 { draw.circle(pts.last(), radius: 1.1 * u, fill: rgb("#e8d020"), stroke: none) }
    }
  }

  // ================== (b) Z [m] vs turn ==================
  let p2y0 = 278
  let p2y1 = 438
  let Y2(v) = p2y1 - (v + 0.005) / 0.010 * (p2y1 - p2y0)
  draw.rect(P(x0, p2y0), P(x1, p2y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for k in range(0, 7) {
    let t = k * 1000
    draw.line(P(X(t), p2y1), P(X(t), p2y1 - 7), stroke: 0.5pt)
    draw.line(P(X(t), p2y0), P(X(t), p2y0 + 7), stroke: 0.5pt)
    draw.content(P(X(t), p2y1 + 16), anchor: "center", text(9pt)[#t])
  }
  for (v, lab) in ((0.005, [0.005]), (0.003, [0.003]), (0.001, [0.001]), (0.0, [0]), (-0.001, [−0.001]), (-0.003, [−0.003]), (-0.005, [−0.005])) {
    draw.line(P(x0, Y2(v)), P(x0 + 7, Y2(v)), stroke: 0.5pt)
    draw.line(P(x1, Y2(v)), P(x1 - 7, Y2(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Y2(v)), anchor: "east", text(9pt)[#lab])
  }
  draw.content(P(38, 350), anchor: "center", text(10pt, rotate(-90deg)[Z [m]]))
  draw.content(P(626, p2y1 + 36), anchor: "center", text(10pt)[圈数])
  draw.content(P(112, p2y0 + 24), anchor: "west", text(11pt)[Z])
  draw.content(P(1150, p2y0 + 14), anchor: "east", text(12pt)[(b)])
  // 稀疏点云：蓝、绿、橙三色均匀分布在 ±0.005 m
  let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
  let rnd(seed) = lcg(seed) / 2147483648
  let cc = (rgb("#2b9ad6"), rgb("#2e9e4a"), rgb("#e8a020"))
  for i in range(1500) {
    let t = rnd(101 + i * 3) * 6000
    let v = (rnd(201 + i * 5) * 2 - 1) * 0.0048
    draw.circle(P(X(t), Y2(v)), radius: 1.0 * u, fill: cc.at(calc.rem(i, 3)), stroke: none)
  }

  // ================== (c) dp/p vs turn ==================
  let p3y0 = 566
  let p3y1 = 726
  let Y3(v) = p3y1 - (v + 0.002) / 0.004 * (p3y1 - p3y0)
  draw.rect(P(x0, p3y0), P(x1, p3y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for k in range(0, 7) {
    let t = k * 1000
    draw.line(P(X(t), p3y1), P(X(t), p3y1 - 7), stroke: 0.5pt)
    draw.line(P(X(t), p3y0), P(X(t), p3y0 + 7), stroke: 0.5pt)
    draw.content(P(X(t), p3y1 + 16), anchor: "center", text(9pt)[#t])
  }
  for (v, lab) in ((0.002, [0.002]), (0.001, [0.001]), (0.0, [0]), (-0.001, [−0.001]), (-0.002, [−0.002])) {
    draw.line(P(x0, Y3(v)), P(x0 + 7, Y3(v)), stroke: 0.5pt)
    draw.line(P(x1, Y3(v)), P(x1 - 7, Y3(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Y3(v)), anchor: "east", text(9pt)[#lab])
  }
  draw.content(P(38, 640), anchor: "center", text(10pt, rotate(-90deg)[dp/p]))
  draw.content(P(626, p3y1 + 36), anchor: "center", text(10pt)[圈数])
  draw.content(P(112, p3y0 + 24), anchor: "west", text(11pt)[dp/p])
  draw.content(P(1150, p3y0 + 14), anchor: "east", text(12pt)[(c)])
  // 三条曲线：绿=0；蓝 sin 周期 ~1450、幅 0.0005；橙/黄周期 ~1550、幅 0.0015（相位略异）
  draw.line(P(x0, Y3(0)), P(x1, Y3(0)), stroke: (paint: rgb("#1f9a52"), thickness: 1pt))
  let curve3(amp, per, ph, col, th: 1pt) = {
    let pts = ()
    for k in range(0, 241) {
      let t = k / 240 * 6000
      let v = amp * calc.sin(2 * calc.pi * t / per + ph)
      pts.push(P(X(t), Y3(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: th))
  }
  curve3(0.00048, 1450, 0.35, rgb("#2b9ad6"))
  curve3(0.00145, 1560, 1.9, rgb("#e8d020"), th: 1.1pt)
  curve3(0.00105, 1470, 2.1, rgb("#e8a020"), th: 1.1pt)
})
