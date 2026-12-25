// 图 10.22  左：DFD 三重态聚焦偶极子曲率半径 ρ(θ)（10 种能量）；右：聚焦偶极子中心区域 R/ρ(θ)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.24cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1358
#let H = 474
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let cmap(t) = {
  let t = calc.max(0, calc.min(1, t))
  if t < 0.25 { color.mix((rgb("#1f6f4a"), (1 - (t * 4)) * 100%), (rgb("#2a8fd0"), (t * 4) * 100%)) }
  else if t < 0.5 { color.mix((rgb("#2a8fd0"), (1 - ((t - 0.25) * 4)) * 100%), (rgb("#e8c820"), ((t - 0.25) * 4) * 100%)) }
  else if t < 0.75 { color.mix((rgb("#e8c820"), (1 - ((t - 0.5) * 4)) * 100%), (rgb("#d8502a"), ((t - 0.5) * 4) * 100%)) }
  else { color.mix((rgb("#d8502a"), (1 - ((t - 0.75) * 4)) * 100%), (rgb("#7a1f6a"), ((t - 0.75) * 4) * 100%)) }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：ρ [cm] vs θ [deg] =================
  let x0 = 56
  let x1 = 650
  let y0 = 12
  let y1 = 408
  let X(t) = x0 + (t - 10) / 10 * (x1 - x0)
  let Y(v) = y1 - (v - 90) / 40 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for k in range(0, 11) {
    let t = 10 + k
    draw.line(P(X(t), y1), P(X(t), y1 - 7), stroke: 0.6pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 7), stroke: 0.6pt)
    draw.content(P(X(t), y1 + 18), anchor: "center", text(8pt)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 40), anchor: "center", text(9.5pt)[θ (deg)])
  for k in range(0, 9) {
    let v = 90 + k * 5
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 7, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 7, Y(v)), anchor: "east", text(8pt)[#v])
  }
  draw.content(P(20, 210), anchor: "center", text(10pt, rotate(-90deg)[ρ [cm]]))
  // 10 条 U 形曲线：θ∈[10.7, 19.3]，最小值 95..124（自下而上），边缘陡降/升
  for j in range(10) {
    let t = j / 9
    let vmin = 95 + t * 30
    let col = cmap(1 - t)
    let pts = ()
    for k in range(0, 121) {
      let th = 10.7 + k / 120 * 8.6
      let inside = 0.5 - 0.5 * calc.cos(calc.pi * (k / 120))
      // 边缘快速抬升，中央平缓 U 形
      let v = vmin + (4 + t * 5) * calc.pow(calc.abs(th - 15) / 4.3, 2.6) * 2.2 + (5 + t * 3) * (1 - inside) * 0.6
      let edge = 20 * calc.pow(calc.max(0, (calc.abs(th - 15) - 3.9) / 0.45), 2)
      v += edge
      pts.push(P(X(th), Y(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.1pt))
  }

  // ================= 右：R/ρ vs θ =================
  let rx0 = 742
  let rx1 = 1340
  let ry0 = 12
  let ry1 = 408
  let RX(t) = rx0 + (t - 12) / 6 * (rx1 - rx0)
  let RY(v) = ry1 - (v - 4.65) / 0.25 * (ry1 - ry0)
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for k in range(0, 7) {
    let t = 12 + k
    draw.line(P(RX(t), ry1), P(RX(t), ry1 - 7), stroke: 0.6pt)
    draw.line(P(RX(t), ry0), P(RX(t), ry0 + 7), stroke: 0.6pt)
    draw.content(P(RX(t), ry1 + 18), anchor: "center", text(8pt)[#t])
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 40), anchor: "center", text(9.5pt)[θ (deg)])
  for k in range(0, 6) {
    let v = 4.65 + k * 0.05
    draw.line(P(rx0, RY(v)), P(rx0 + 7, RY(v)), stroke: 0.6pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 7, RY(v)), stroke: 0.6pt)
    draw.content(P(rx0 - 7, RY(v)), anchor: "east", text(8pt)[#(str(calc.round(v, digits: 2)))])
    if k > 0 { draw.content(P(rx1 + 7, RY(v)), anchor: "west", text(8pt)[#(str(calc.round(v, digits: 2)))]) }
  }
  draw.content(P(704, 210), anchor: "center", text(10pt, rotate(-90deg)[R/ρ]))
  // 10 条带圆点的曲线：峰值 ~4.87 @ θ=15°，两端 4.66
  for j in range(10) {
    let t = j / 9
    let col = cmap(t)
    let peak = 4.872 + 0.006 * (t - 0.5)
    let pts = ()
    for k in range(0, 61) {
      let th = 12 + k / 60 * 6
      let v = 4.66 + (peak - 4.66) * calc.exp(-calc.pow((th - 15) / 1.75, 2)) + 0.004 * calc.sin(th * 5 + j * 0.6)
      pts.push(P(RX(th), RY(v)))
      if calc.rem(k, 3) == 0 { draw.circle(P(RX(th), RY(v)), radius: 1.5 * u, fill: col, stroke: none) }
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.0pt))
  }
})
