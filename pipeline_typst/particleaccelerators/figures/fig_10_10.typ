// 图 10.11  左：沿 R=const 弧穿过 RACCAM 螺旋扇区偶极子测得的 BZ(θ)，5 个半径；右：5 种能量下 BZ(θ)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.01cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1358
#let H = 454
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：Field (T) vs theta (°) =================
  let x0 = 108
  let x1 = 690
  let y0 = 48
  let y1 = 408
  let X(t) = x0 + (t + 10) / 45 * (x1 - x0)
  let Y(v) = y1 - (v + 0.2) / 2.0 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#999"), thickness: 0.7pt), fill: none)
  draw.content(P(416, 20), anchor: "center", text(10pt)[额定电流下的磁场随 θ 变化])
  // x 轴 theta (°)：−10..35（步长 5）
  for k in range(0, 10) {
    let t = -10 + k * 5
    draw.line(P(X(t), y1), P(X(t), y1 - 5), stroke: 0.5pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 5), stroke: 0.5pt)
    draw.content(P(X(t), y1 + 16), anchor: "center", text(7.5pt)[#t])
  }
  draw.content(P(400, y1 + 34), anchor: "center", text(9pt)[θ (°)])
  // y 轴 −0.2..1.8（步长 0.2）
  for k in range(0, 11) {
    let v = -0.2 + k * 0.2
    draw.line(P(x0, Y(v)), P(x0 + 5, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(7.5pt)[#(if k == 0 { "−0.2" } else if k == 1 { "0" } else { str(calc.round(v, digits: 1)) })])
  }
  draw.content(P(28, 230), anchor: "center", text(9pt, rotate(-90deg)[磁场 (T)]))
  // 5 条曲线：R=2750..3450 mm，平台高度 0.6, 0.8, 1.18, 1.52, 1.72 T，平台区间右移
  let curves = (
    (rgb("#2f3f8f"), 0.60, -8, 4, 9, 0),
    (rgb("#a02f7f"), 0.80, -2, 8, 13, 1),
    (rgb("#2f8f5f"), 1.18, 2, 10, 15, 2),
    (rgb("#5fc0c0"), 1.52, 8, 16, 25, 3),
    (rgb("#7a1f5f"), 1.72, 13, 20, 29, 4),
  )
  for (col, amp, rise0, rise1, fall1, idx) in curves {
    let fall0 = fall1 - 5
    let pts = ()
    for k in range(0, 241) {
      let t = -10 + k / 240 * 45
      let v = 0
      if idx == 0 {
        // R2750：双肩（先升后缓降再升？图中蓝线为单峰平台 0.6）
      }
      if t <= rise0 { v = -0.02 }
      else if t < rise1 { v = amp * calc.pow((t - rise0) / (rise1 - rise0), 1.6) }
      else if t <= fall0 { v = amp * (1 - 0.03 * calc.pow((t - rise1) / calc.max(fall0 - rise1, 0.001), 3)) }
      else if t < fall1 { v = amp * (1 - calc.pow((t - fall0) / (fall1 - fall0), 1.6)) - 0.02 }
      else { v = -0.02 }
      // 边沿的小幅过冲/波纹
      if t > rise0 and t < rise1 { v += 0.02 * amp * calc.sin((t - rise0) * 1.4) }
      pts.push(P(X(t), Y(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.5pt))
  }
  // 图例（右侧框）
  draw.rect(P(704, 178), P(880, 302), fill: white, stroke: (paint: rgb("#666"), thickness: 0.6pt))
  for (i, (lab, col)) in (("R = 2750 mm", rgb("#2f3f8f")), ("R = 2900 mm", rgb("#a02f7f")), ("R = 3125 mm", rgb("#2f8f5f")), ("R = 3300 mm", rgb("#5fc0c0")), ("R = 3450 mm", rgb("#7a1f5f"))).enumerate() {
    draw.line(P(710, 202 + i * 22), P(750, 202 + i * 22), stroke: (paint: col, thickness: 1.4pt))
    draw.content(P(756, 202 + i * 22), anchor: "west", text(7.5pt)[#lab])
  }

  // ================= 右：BZ (T) vs theta (rad) =================
  let rx0 = 890
  let rx1 = 1340
  let ry0 = 58
  let ry1 = 408
  let RX(a) = rx0 + (a + 0.18) / 0.62 * (rx1 - rx0)
  let RY(v) = ry1 - (v + 0.05) / 1.9 * (ry1 - ry0)
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  draw.content(P(1110, 32), anchor: "center", text(11pt)[BZ (T) 随 θ (rad) 变化])
  // 横轴 −0.1..0.4（步长 0.1）
  for k in range(-1, 5) {
    let a = k * 0.1
    draw.line(P(RX(a), ry1), P(RX(a), ry1 - 7), stroke: 0.5pt)
    draw.line(P(RX(a), ry0), P(RX(a), ry0 + 7), stroke: 0.5pt)
    draw.content(P(RX(a), ry1 + 16), anchor: "center", text(8pt)[#(if k == 0 { "0.0" } else { str(calc.round(a, digits: 1)) })])
  }
  // 纵轴 0..1.8（步长 0.2）
  for k in range(0, 10) {
    let v = k * 0.2
    draw.line(P(rx0, RY(v)), P(rx0 + 6, RY(v)), stroke: 0.5pt)
    draw.line(P(rx1, RY(v)), P(rx1 - 6, RY(v)), stroke: 0.5pt)
    if k > 0 { draw.content(P(rx0 - 6, RY(v)), anchor: "east", text(8pt)[#(if k == 9 { "1.8" } else { str(calc.round(v, digits: 1)) })]) }
  }
  // 5 条能量曲线（15, 30, 60, 103, 180 MeV）
  let levels = ((0.60, 0.00, "15 MeV", -0.03, 0.11, 0.13, 0.30), (0.80, 0.05, "30", 0.02, 0.15, 0.19, 0.34), (1.05, 0.10, "60", 0.05, 0.19, 0.22, 0.37), (1.38, 0.16, "103", 0.12, 0.235, 0.25, 0.40), (1.72, 0.22, "180 MeV", 0.17, 0.26, 0.275, 0.43))
  let blue = rgb("#2f3fa8")
  for (amp, off, lab, r0, r1, f0, f1) in levels {
    let pts = ()
    for k in range(0, 241) {
      let a = -0.16 + k / 240 * 0.58
      let v = 0
      if a <= r0 { v = 0.0 }
      else if a < r1 {
        let t = (a - r0) / (r1 - r0)
        v = amp * (t * t * (3 - 2 * t))
      } else if a <= f0 { v = amp }
      else if a < f1 {
        let t = (a - f0) / (f1 - f0)
        v = amp * (1 - t * t * (3 - 2 * t)) * 0.98
      } else { v = 0.0 }
      pts.push(P(RX(a), RY(v)))
    }
    draw.line(..pts, stroke: (paint: blue, thickness: 1.3pt))
    // 标签
    let lx = (r0 + r1) / 2 - 0.08
    let ly = amp * (if amp > 1.6 { 0.95 } else if amp > 1.3 { 1.0 } else { 0.72 })
    draw.content(P(RX(if amp > 1.6 { 0.27 } else if amp > 1.3 { 0.20 } else if amp > 0.9 { 0.135 } else if amp > 0.7 { 0.083 } else { 0.02 }), RY(ly)), anchor: "center", text(10pt, weight: "bold")[#lab])
  }
})
