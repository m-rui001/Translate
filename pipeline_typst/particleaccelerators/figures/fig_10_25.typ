// 图 10.26  多圈跟踪：FFAG 三重态单元末端（漂移段中点）的径向（左）与轴向（右）相空间；上行 12 MeV、下行 150 MeV
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 9.71cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#let W = 1358
#let H = 879
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 用密集小点描椭圆/轨迹
#let dotted-ell(X, Y, cx, cy, rx, ry, n: 340, th: 0pt) = {
  for k in range(0, n) {
    let t = k / n * 2 * calc.pi
    draw.circle(P(X(cx + rx * calc.cos(t)), Y(cy + ry * calc.sin(t))), radius: 0.55 * u, fill: black, stroke: none)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左列：Y' vs Y =================
  // 上：12 MeV
  let lx0 = 54
  let lx1 = 620
  let y0 = 30
  let y1 = 408
  let X1(r) = lx0 + (r - 4.442) / 0.0165 * (lx1 - lx0)
  let Y1(v) = y1 - (v + 0.014) / 0.0285 * (y1 - y0)
  draw.content(P((lx0 + lx1) / 2, 4), anchor: "north", text(8.5pt)[Zgoubi | Zpop])
  draw.content(P((lx0 + lx1) / 2, 20), anchor: "north", text(8.5pt)[Y'  (rad) 随 Y  (m) 变化])
  draw.rect(P(lx0, y0), P(lx1, y1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  draw.line(P(lx0, Y1(0)), P(lx1, Y1(0)), stroke: (paint: black, thickness: 0.7pt))
  for k in range(0, 5) {
    let r = 4.442 + k * 0.004
    draw.line(P(X1(r), y1), P(X1(r), y1 - 6), stroke: 0.5pt)
    draw.line(P(X1(r), y0), P(X1(r), y0 + 6), stroke: 0.5pt)
    draw.content(P(X1(r), y1 + 13), anchor: "center", text(7pt)[#(str(calc.round(r, digits: 3)))])
  }
  for (v, lab) in ((0.01, [0.01]), (0.005, [0.005]), (0.0, [0.0]), (-0.005, [−0.005]), (-0.01, [−0.01])) {
    draw.line(P(lx0, Y1(v)), P(lx0 - 5, Y1(v)), stroke: 0.5pt)
    draw.line(P(lx1, Y1(v)), P(lx1 + 5, Y1(v)), stroke: 0.5pt)
    draw.content(P(lx0 - 8, Y1(v)), anchor: "east", text(7pt)[#lab])
  }
  // 大椭圆（由离散点组成）+ 中心小椭圆
  dotted-ell(X1, Y1, 4.4522, 0.0, 0.0073, 0.0135, n: 520)
  dotted-ell(X1, Y1, 4.4522, 0.0, 0.0013, 0.0015, n: 90)
  // 下：150 MeV
  let b0 = 472
  let b1 = 846
  let X2(r) = lx0 + (r - 5.164) / 0.018 * (lx1 - lx0)
  let Y2(v) = b1 - (v + 0.014) / 0.0285 * (b1 - b0)
  draw.content(P((lx0 + lx1) / 2, 452), anchor: "north", text(8.5pt)[Zgoubi | Zpop])
  draw.content(P((lx0 + lx1) / 2, 468), anchor: "north", text(8.5pt)[Y'  (rad) 随 Y  (m) 变化])
  draw.rect(P(lx0, b0), P(lx1, b1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  draw.line(P(lx0, Y2(0)), P(lx1, Y2(0)), stroke: (paint: black, thickness: 0.7pt))
  for k in range(0, 5) {
    let r = 5.165 + k * 0.0045
    draw.line(P(X2(r), b1), P(X2(r), b1 - 6), stroke: 0.5pt)
    draw.line(P(X2(r), b0), P(X2(r), b0 + 6), stroke: 0.5pt)
    draw.content(P(X2(r), b1 + 13), anchor: "center", text(7pt)[#(str(calc.round(r, digits: 3)))])
  }
  for (v, lab) in ((0.01, [0.01]), (0.005, [0.005]), (0.0, [0.0]), (-0.005, [−0.005]), (-0.01, [−0.01])) {
    draw.line(P(lx0, Y2(v)), P(lx0 - 5, Y2(v)), stroke: 0.5pt)
    draw.line(P(lx1, Y2(v)), P(lx1 + 5, Y2(v)), stroke: 0.5pt)
    draw.content(P(lx0 - 8, Y2(v)), anchor: "east", text(7pt)[#lab])
  }
  dotted-ell(X2, Y2, 5.174, 0.0, 0.0082, 0.0125, n: 520)
  dotted-ell(X2, Y2, 5.174, 0.0, 0.0012, 0.0013, n: 90)

  // ================= 右列：z' vs z =================
  let rx0 = 790
  let rx1 = 1330
  draw.content(P((rx0 + rx1) / 2, 4), anchor: "north", text(8.5pt)[Zgoubi | Zpop])
  let ZX(v) = rx0 + (v + 0.02) / 0.04 * (rx1 - rx0)
  let ZY1(v) = y1 - (v + 0.00045) / 0.0009 * (y1 - y0)
  draw.rect(P(rx0, y0), P(rx1, y1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  draw.line(P(rx0, ZY1(0)), P(rx1, ZY1(0)), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(ZX(0), y0), P(ZX(0), y1), stroke: (paint: black, thickness: 0.7pt))
  for (v, lab) in ((0.02, [−0.02]), (0.01, [−0.01]), (0.0, [0.0]), (-0.01, [0.01]), (-0.02, [0.02])) {
    draw.line(P(ZX(v), y0), P(ZX(v), y0 - 5), stroke: 0.5pt)
    draw.line(P(ZX(v), y1), P(ZX(v), y1 + 5), stroke: 0.5pt)
    draw.content(P(ZX(v), y1 + 13), anchor: "center", text(7pt)[#lab])
  }
  // 清理：按原图坐标重标 x 轴（左 −0.02 → 右 0.02）
  for (v, lab) in ((0.004, [0.004]), (0.003, [0.003]), (0.002, [0.002]), (0.001, [0.001]), (0.0, [0.0]), (-0.001, [−0.001]), (-0.002, [−0.002]), (-0.003, [−0.003]), (-0.004, [−0.004])) {
    draw.line(P(rx0, ZY1(v)), P(rx0 - 5, ZY1(v)), stroke: 0.5pt)
    draw.line(P(rx1, ZY1(v)), P(rx1 + 5, ZY1(v)), stroke: 0.5pt)
    if calc.rem(calc.round(v * 1000), 2) == 0 { draw.content(P(rx0 - 8, ZY1(v)), anchor: "east", text(7pt)[#lab]) }
  }
  // 大字圆（z 幅 ±0.02，z' 幅 ±0.00037）
  dotted-ell(ZX, ZY1, 0.0, 0.0, 0.0198, 0.00036, n: 560)
  dotted-ell(ZX, ZY1, 0.0, 0.0, 0.0016, 0.00006, n: 90)
  // 下：150 MeV
  let ZY2(v) = b1 - (v + 0.00045) / 0.0009 * (b1 - b0)
  draw.content(P((rx0 + rx1) / 2, 452), anchor: "north", text(8.5pt)[Zgoubi | Zpop])
  draw.content(P((rx0 + rx1) / 2, 468), anchor: "north", text(8.5pt)[z'  (rad) 随 z  (m) 变化])
  draw.rect(P(rx0, b0), P(rx1, b1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  draw.line(P(rx0, ZY2(0)), P(rx1, ZY2(0)), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(ZX(0), b0), P(ZX(0), b1), stroke: (paint: black, thickness: 0.7pt))
  for (v, lab) in ((0.02, [−0.02]), (0.01, [−0.01]), (0.0, [0.0]), (-0.01, [0.01]), (-0.02, [0.02])) {
    draw.line(P(ZX(v), b0), P(ZX(v), b0 - 5), stroke: 0.5pt)
    draw.line(P(ZX(v), b1), P(ZX(v), b1 + 5), stroke: 0.5pt)
    draw.content(P(ZX(v), b1 + 13), anchor: "center", text(7pt)[#lab])
  }
  for (v, lab) in ((0.004, [0.004]), (0.003, [0.003]), (0.002, [0.002]), (0.001, [0.001]), (0.0, [0.0]), (-0.001, [−0.001]), (-0.002, [−0.002]), (-0.003, [−0.003]), (-0.004, [−0.004])) {
    draw.line(P(rx0, ZY2(v)), P(rx0 - 5, ZY2(v)), stroke: 0.5pt)
    draw.line(P(rx1, ZY2(v)), P(rx1 + 5, ZY2(v)), stroke: 0.5pt)
    if calc.rem(calc.round(v * 1000), 2) == 0 { draw.content(P(rx0 - 8, ZY2(v)), anchor: "east", text(7pt)[#lab]) }
  }
  // 底部：大圆带轻微畸变（14 边形感）
  for k in range(0, 560) {
    let t = k / 560 * 2 * calc.pi
    let rad = 0.0198 * (1 + 0.035 * calc.sin(14 * t + 0.6) + 0.015 * calc.cos(28 * t))
    draw.circle(P(ZX(rad * calc.cos(t)), ZY2(0.00036 * calc.sin(t) * (1 + 0.04 * calc.sin(14 * t + 0.6)))), radius: 0.55 * u, fill: black, stroke: none)
  }
  dotted-ell(ZX, ZY2, 0.0, 0.0, 0.0017, 0.00006, n: 90)
})
