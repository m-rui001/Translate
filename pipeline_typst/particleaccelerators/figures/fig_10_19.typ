// 图 10.20  左：10 种能量（12–200 MeV）质子轨道扇形穿过 AT=30° 场区；右：沿轨道经历的场随方位角变化
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.21cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1358
#let H = 472
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 10 条曲线配色：自紫（低能）到黄（高能）
#let cmap(t) = {
  let t = calc.max(0, calc.min(1, t))
  if t < 0.33 { color.mix((rgb("#3a2a8a"), (1 - (t * 3)) * 100%), (rgb("#9a2a9a"), (t * 3) * 100%)) }
  else if t < 0.66 { color.mix((rgb("#9a2a9a"), (1 - ((t - 0.33) * 3)) * 100%), (rgb("#d8502a"), ((t - 0.33) * 3) * 100%)) }
  else { color.mix((rgb("#d8502a"), (1 - ((t - 0.66) * 3)) * 100%), (rgb("#f0d020"), ((t - 0.66) * 3) * 100%)) }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：R [m] vs θ [deg] =================
  let x0 = 66
  let x1 = 624
  let y0 = 28
  let y1 = 420
  let X(t) = x0 + t / 30 * (x1 - x0)
  let Y(v) = y1 - (v - 4.4) / 1.2 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  // x 轴 θ (deg)：0..30，步长 5，上下两侧
  for k in range(0, 7) {
    let t = k * 5
    draw.line(P(X(t), y1), P(X(t), y1 - 7), stroke: 0.6pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 7), stroke: 0.6pt)
    draw.content(P(X(t), y1 + 18), anchor: "center", text(8pt)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 40), anchor: "center", text(9.5pt)[θ (deg)])
  // y 轴 R (m)：4.4..5.6，步长 0.2（左右两侧）
  for k in range(0, 7) {
    let v = 4.4 + k * 0.2
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 7, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 7, Y(v)), anchor: "east", text(8pt)[#(if k == 0 { "4.4" } else { str(calc.round(v, digits: 1)) })])
  }
  draw.content(P(26, 224), anchor: "center", text(10pt, rotate(-90deg)[R [m]]))
  // 10 条点线曲线：R0 从 4.46 到 5.27；中段（θ=15°）隆起 ~0.14..0.20
  for j in range(10) {
    let t = j / 9
    let R0 = 4.46 + t * 0.81
    let amp = 0.115 + 0.065 * t
    let col = cmap(t)
    for k in range(0, 85) {
      let th = k / 84 * 30
      let bump = calc.exp(-calc.pow((th - 15) / 7.5, 2))
      let v = R0 + amp * bump * (1 + 0.06 * calc.sin(th / 3 + j))
      draw.circle(P(X(th), Y(v)), radius: 1.0 * u, fill: col, stroke: none)
    }
  }

  // ================= 右：R [m] vs θ [deg]（场/轨道） =================
  let rx0 = 738
  let rx1 = 1296
  let ry0 = 28
  let ry1 = 420
  let RX(t) = rx0 + t / 30 * (rx1 - rx0)
  let RY(v) = ry1 - (v + 1.15) / 3.15 * (ry1 - ry0)
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  for k in range(0, 7) {
    let t = k * 5
    draw.line(P(RX(t), ry1), P(RX(t), ry1 - 7), stroke: 0.6pt)
    draw.line(P(RX(t), ry0), P(RX(t), ry0 + 7), stroke: 0.6pt)
    draw.content(P(RX(t), ry1 + 18), anchor: "center", text(8pt)[#t])
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 40), anchor: "center", text(9.5pt)[θ (deg)])
  for (v, lab) in ((2.0, [2]), (1.5, [1.5]), (1.0, [1]), (0.5, [0.5]), (0.0, [0]), (-0.5, [−0.5]), (-1.0, [−1])) {
    draw.line(P(rx0, RY(v)), P(rx0 + 7, RY(v)), stroke: 0.6pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 7, RY(v)), stroke: 0.6pt)
    draw.content(P(rx0 - 7, RY(v)), anchor: "east", text(8pt)[#lab])
  }
  draw.line(P(rx0, RY(0)), P(rx1, RY(0)), stroke: (paint: black, thickness: 0.7pt))
  draw.content(P(706, 224), anchor: "center", text(10pt, rotate(-90deg)[R [m]]))
  // 10 条实线：平台 0.5..1.9（θ=10..20°），两侧负谷 −0.3..−1.1（θ≈7° 与 23.5°）
  for j in range(10) {
    let t = j / 9
    let amp = 0.50 + t * 1.38
    let col = cmap(t)
    let pts = ()
    for k in range(0, 241) {
      let th = k / 240 * 30
      let v = 0
      if th > 3.5 and th < 10.5 {
        let tt = (th - 3.5) / 7.0
        v = amp * (tt * tt * (3 - 2 * tt)) - (0.15 + 0.95 * t) * calc.exp(-calc.pow((th - 6.8) / 1.5, 2)) * (0.5 + 0.5 * tt)
      } else if th >= 10.5 and th <= 19.5 {
        v = amp * (1 - 0.012 * calc.pow((th - 15) / 4.5, 4))
      } else if th > 19.5 and th < 26.5 {
        let tt = (26.5 - th) / 7.0
        v = amp * (tt * tt * (3 - 2 * tt)) - (0.15 + 0.95 * t) * calc.exp(-calc.pow((th - 23.2) / 1.5, 2)) * (0.5 + 0.5 * tt)
      } else { v = 0 }
      pts.push(P(RX(th), RY(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.3pt))
  }
  // 色标（右侧，0..12）
  let cx0 = 1318
  let cx1 = 1350
  let cy0 = 28
  let cy1 = 420
  draw.content(P((cx0 + cx1) / 2, 14), anchor: "north", text(8pt)[12])
  for k in range(0, 60) {
    let t = 1 - k / 59
    let yy1 = cy0 + (cy1 - cy0) * k / 60
    let yy2 = cy0 + (cy1 - cy0) * (k + 1) / 60
    draw.rect(P(cx0, yy1), P(cx1, yy2), fill: cmap(t), stroke: none)
  }
  draw.rect(P(cx0, cy0), P(cx1, cy1), stroke: (paint: black, thickness: 0.7pt), fill: none)
  for (k, lab) in ((0, [12]), (0.25, [8]), (0.5, [4]), (0.75, [0])) {
    let yy = cy0 + k * (cy1 - cy0)
    draw.line(P(cx0 - 5, yy), P(cx0, yy), stroke: 0.6pt)
    draw.content(P(cx0 - 10, yy), anchor: "east", text(7.5pt)[#lab])
  }
  draw.content(P(1310, cy1 + 8), anchor: "north", text(8pt)[0])
})
