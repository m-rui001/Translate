// 图 10.25  穿过 FFAG 三重态单元的束流轨迹：左径向 Y(X)、右轴向 z(X)；上行 12 MeV、下行 150 MeV（zpop）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.27cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#let W = 1358
#let H = 749
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
// 面板：标题 + 框 + 刻度
#let fr(x0, x1, y0, y1, title, yticks, yrange, ystep: 0.001) = {
  draw.content(P((x0 + x1) / 2, y0 - 4), anchor: "south", text(8.5pt)[#title])
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.6pt), fill: none)
  for k in range(-3, 3) {
    let x = x0 + (k + 3) / 5 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.5pt)
    draw.line(P(x, y0), P(x, y0 - 5), stroke: 0.5pt)
    draw.content(P(x, y1 + 12), anchor: "north", text(7pt)[#(if k == 0 { "0.0" } else if k < 0 { "−0." + str(-k) } else { "0." + str(k) })])
  }
  draw.content(P(x1, y1 + 12), anchor: "north", text(7pt)[0.2])
  draw.content(P(x0 - 2, y1 + 12), anchor: "north", text(7pt)[−0.3])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 纵向参考线（X=0）
  let vline(x0, y0, y1) = draw.line(P(x0 + 0.6 * (x0 + 0), y0), P(x0, y0), stroke: none)
  // ============== 左上：Y vs X（12 MeV） ==============
  let y0 = 36
  let y1 = 340
  let x0 = 58
  let x1 = 524
  fr(x0, x1, y0, y1, [Zgoubi | Zpop      Y  (m) 随 X  (m) 变化], none, none)
  let Yt(v) = y1 - (v - 4.45) / 0.20 * (y1 - y0)
  for k in range(0, 5) {
    let v = 4.45 + k * 0.05
    draw.line(P(x0, Yt(v)), P(x0 - 5, Yt(v)), stroke: 0.5pt)
    draw.line(P(x1, Yt(v)), P(x1 + 5, Yt(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Yt(v)), anchor: "east", text(7pt)[#(str(calc.round(v, digits: 2)))])
    if k > 0 { draw.content(P(x1 + 8, Yt(v)), anchor: "west", text(7pt)[#(str(calc.round(v, digits: 2)))]) }
  }
  // X=0 竖线
  draw.line(P(x0 + 0.6 * (x1 - x0), y0), P(x0 + 0.6 * (x1 - x0), y1), stroke: (paint: black, thickness: 0.5pt))
  // 轨迹：主弧 Y(X) ≈ 4.47 + 0.20*exp(-((X+0.06)/0.13)^2)，并画分段的竖直小点（FODO 振荡）
  for i in range(0, 46) {
    let xv = -0.30 + i * 0.0109
    let yc = 4.468 + 0.198 * calc.exp(-calc.pow((xv + 0.045) / 0.14, 2))
    let amp = 0.012 + 0.016 * calc.exp(-calc.pow((xv + 0.05) / 0.11, 2))
    for j in range(0, 7) {
      let yv = yc + amp * (j / 6 * 2 - 1)
      draw.circle(P(x0 + (xv + 0.3) / 0.5 * (x1 - x0), Yt(yv)), radius: 0.7 * u, fill: black, stroke: none)
    }
  }
  // ============== 右上：z vs X（12 MeV） ==============
  let r0 = 34
  let r1 = 338
  let rx0 = 850
  let rx1 = 1314
  fr(rx0, rx1, r0, r1, [Zgoubi | Zpop      z  (m) 随 X  (m) 变化], none, none)
  let Zt(v) = r1 - (v + 0.02) / 0.04 * (r1 - r0)
  for (v, lab) in ((0.02, [0.02]), (0.015, [0.015]), (0.01, [0.01]), (0.005, [0.005]), (0.0, [0.0]), (-0.005, [−0.005]), (-0.01, [−0.01]), (-0.015, [−0.015]), (-0.02, [−0.02])) {
    draw.line(P(rx0, Zt(v)), P(rx0 - 5, Zt(v)), stroke: 0.5pt)
    draw.line(P(rx1, Zt(v)), P(rx1 + 5, Zt(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 8, Zt(v)), anchor: "east", text(7pt)[#lab])
  }
  draw.line(P(rx0 + 0.6 * (rx1 - rx0), r0), P(rx0 + 0.6 * (rx1 - rx0), r1), stroke: 0.5pt)
  // 7 条波形线（各轨道段）
  for j in range(0, 7) {
    let zamp = 0.0155 + 0.003 * calc.rem(j, 3)
    let ph = j * 0.9
    for k in range(0, 55) {
      let xv = -0.30 + k * 0.0093
      let zv = (0.018 - 0.002 * calc.exp(-calc.pow((xv + 0.05) / 0.12, 2))) * calc.sin(2.6 * xv * 10 / 3 + ph + 0.4 * calc.sin(xv * 8)) * (0.6 + 0.4 * j / 6)
      draw.circle(P(rx0 + (xv + 0.3) / 0.5 * (rx1 - rx0), Zt(zv)), radius: 0.65 * u, fill: black, stroke: none)
    }
  }
  // ============== 左下：Y vs X（150 MeV） ==============
  let b0 = 420
  let b1 = 720
  fr(x0, x1, b0, b1, [Zgoubi | Zpop      Y  (m) 随 X  (m) 变化], none, none)
  let Yb(v) = b1 - (v - 5.18) / 0.25 * (b1 - b0)
  for k in range(0, 5) {
    let v = 5.20 + k * 0.05
    draw.line(P(x0, Yb(v)), P(x0 - 5, Yb(v)), stroke: 0.5pt)
    draw.line(P(x1, Yb(v)), P(x1 + 5, Yb(v)), stroke: 0.5pt)
    draw.content(P(x0 - 8, Yb(v)), anchor: "east", text(7pt)[#(str(calc.round(v, digits: 2)))])
    draw.content(P(x1 + 8, Yb(v)), anchor: "west", text(7pt)[#(str(calc.round(v, digits: 2)))])
  }
  draw.line(P(x0 + 0.6 * (x1 - x0), b0), P(x0 + 0.6 * (x1 - x0), b1), stroke: 0.5pt)
  for i in range(0, 46) {
    let xv = -0.30 + i * 0.0109
    let yc = 5.185 + 0.245 * calc.exp(-calc.pow((xv + 0.045) / 0.145, 2))
    let amp = 0.014 + 0.020 * calc.exp(-calc.pow((xv + 0.05) / 0.11, 2))
    for j in range(0, 7) {
      let yv = yc + amp * (j / 6 * 2 - 1)
      draw.circle(P(x0 + (xv + 0.3) / 0.5 * (x1 - x0), Yb(yv)), radius: 0.7 * u, fill: black, stroke: none)
    }
  }
  // ============== 右下：z vs X（150 MeV） ==============
  fr(rx0, rx1, b0, b1, [Zgoubi | Zpop      z  (m) 随 X  (m) 变化], none, none)
  let Zb(v) = b1 - (v + 0.02) / 0.04 * (b1 - b0)
  for (v, lab) in ((0.02, [0.02]), (0.015, [0.015]), (0.01, [0.01]), (0.005, [0.005]), (0.0, [0.0]), (-0.005, [−0.005]), (-0.01, [−0.01]), (-0.015, [−0.015]), (-0.02, [−0.02])) {
    draw.line(P(rx0, Zb(v)), P(rx0 - 5, Zb(v)), stroke: 0.5pt)
    draw.line(P(rx1, Zb(v)), P(rx1 + 5, Zb(v)), stroke: 0.5pt)
    draw.content(P(rx0 - 8, Zb(v)), anchor: "east", text(7pt)[#lab])
  }
  draw.line(P(rx0 + 0.6 * (rx1 - rx0), b0), P(rx0 + 0.6 * (rx1 - rx0), b1), stroke: 0.5pt)
  for j in range(0, 8) {
    let ph = j * 0.8 + 1.2
    for k in range(0, 55) {
      let xv = -0.30 + k * 0.0093
      let zv = (0.018 - 0.002 * calc.exp(-calc.pow((xv + 0.05) / 0.12, 2))) * calc.sin(2.6 * xv * 10 / 3 + ph + 0.5 * calc.sin(xv * 9)) * (0.55 + 0.45 * j / 7)
      draw.circle(P(rx0 + (xv + 0.3) / 0.5 * (rx1 - rx0), Zb(zv)), radius: 0.65 * u, fill: black, stroke: none)
    }
  }
})
