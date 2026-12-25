// 图 9.36  电子轨迹穿过一对同号偶极子：Y(mm) 随 s(m) 的 U 形偏转
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.17cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt)
#let W = 887
#let H = 602
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(8, 4), anchor: "north-west", text(9pt)[Zgoubi | Zpop])
  draw.content(P(8, 22), anchor: "north-west", text(7pt)[29-11-2023])
  draw.content(P(W / 2 + 40, 5), anchor: "north", text(9pt)[Y  (mm) 随 s  (m) 变化])
  let x0 = 96
  let x1 = 878
  let y0 = 38
  let y1 = 566
  let X(s) = x0 + (s + 0.14) / 1.50 * (x1 - x0)
  let Y(v) = y1 - (v + 0.22) / 0.77 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.8pt))
  // 横轴 s：0.0..1.2（步长 0.2），上下两侧刻度
  for k in range(0, 7) {
    let s = k * 0.2
    draw.line(P(X(s), y1), P(X(s), y1 - 8), stroke: 0.6pt)
    draw.line(P(X(s), y0), P(X(s), y0 + 8), stroke: 0.6pt)
    draw.content(P(X(s), y1 + 16), anchor: "center", text(8.5pt)[#(if k == 0 { "0.0" } else if k == 6 { "1.2" } else { "0." + str(k * 2) })])
  }
  for k in range(0, 14) {
    let s = -0.1 + k * 0.1
    if s > -0.14 and s < 1.36 and calc.rem(k, 2) != 0 {
      draw.line(P(X(s), y1), P(X(s), y1 - 4), stroke: 0.4pt)
      draw.line(P(X(s), y0), P(X(s), y0 + 4), stroke: 0.4pt)
    }
  }
  // 纵轴：-0.2..0.5
  for (v, lab) in ((-0.2, [−0.2]), (-0.1, [−0.1]), (0.0, [0.0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5])) {
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 8, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(v)), anchor: "east", text(8.5pt)[#lab])
  }
  // 轨迹：左端陡降过零，中段 U 形谷底约 −0.2，右端上升至 0.5
  let pts = ()
  for k in range(0, 601) {
    let s = -0.08 + k / 600 * 1.38
    let v = if s <= 0 { -6.25 * s }
      else if s <= 1.05 { -0.2 * (1 - calc.pow((s - 0.525) / 0.525, 2)) }
      else { 2.0 * (s - 1.05) }
    pts.push(P(X(s), Y(v)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 1.4pt))
})
