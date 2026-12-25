// 图 9.19  LEP 4 偶极微型扭摆器的干涉频谱（左：Eσ(τ) 时域脉冲；右：频谱亮度）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 4.91cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1359
#let H = 445
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 折线平滑：相邻点间线性连接已足够密
#let plot(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 0.9pt))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============= 左图：Eσ(τ) 时域脉冲 =============
  let x0 = 48
  let x1 = 648
  let y0 = 24
  let y1 = 360
  let yc = 230 // E=0 位置
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  draw.line(P(x0, yc), P(x1, yc), stroke: (paint: black, thickness: 0.8pt))
  // 横轴：t (s)，刻度 0.0–0.25（E-14）+ 顶部向内刻度
  for i in range(12) {
    let x = x0 + i * (x1 - x0) / 11
    draw.line(P(x, y1), P(x, y1 - 7), stroke: 0.6pt)
    draw.line(P(x, y0), P(x, y0 + 7), stroke: 0.6pt)
  }
  for (i, lab) in ((0, [0.0]), (2, [0.5]), (4, [1.0]), (6, [1.5]), (8, [2.0])) {
    let x = x0 + i * (x1 - x0) / 11
    draw.content(P(x, y1 + 16), anchor: "center", text(8.5pt)[#lab])
  }
  draw.content(P(x0 + 250, y1 + 14), anchor: "center", text(8.5pt)[E−14])
  // 纵轴：Eσ (V/m) −0.6..0.68
  let Y(v) = yc + v * 250  // 1 V/m ≈ 250 px
  for v in (-0.4, -0.2, 0.0, 0.2, 0.4) {
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(8pt)[#(if v == 0 { "0.0" } else { str(v) })])
  }
  draw.content(P(x0 + 66, 58), anchor: "west", text(11pt)[$E_σ$ (V/m)])
  draw.content(P(x0 + 300, y1 - 28), anchor: "center", text(10pt)[时间 (s)])
  // 时域曲线（按原图逐点近似）
  let tpts = (
    (0.0, 0.0), (0.03, -0.10), (0.06, -0.15), (0.12, -0.125), (0.22, -0.105), (0.32, -0.09), (0.42, -0.075),
    (0.52, -0.045), (0.60, 0.0), (0.66, 0.03), (0.72, 0.055), (0.85, 0.062), (1.0, 0.07), (1.12, 0.08),
    (1.24, 0.095), (1.33, 0.125), (1.40, 0.13), (1.45, 0.06), (1.48, 0.0), (1.52, 0.01), (1.575, 0.01),
    (1.61, 0.04), (1.66, 0.07), (1.72, 0.13), (1.79, 0.22), (1.84, 0.36), (1.87, 0.55), (1.885, 0.66),
    (1.90, 0.40), (1.925, 0.0), (1.945, -0.25), (1.97, -0.5), (1.99, -0.59), (2.01, -0.55), (2.08, -0.42),
    (2.16, -0.28), (2.24, -0.16), (2.32, -0.10), (2.40, -0.04), (2.45, 0.0),
  )
  plot(tpts.map(p => (x0 + p.at(0) / 0.25 * (x1 - x0), Y(p.at(1)))))
  // 垂直虚线（t≈1.9 E-14）
  draw.line(P(x0 + 1.90 / 0.25 * (x1 - x0), yc - 0.03 * 250), P(x0 + 1.90 / 0.25 * (x1 - x0), yc + 0.03 * 250), stroke: 0.5pt)

  // ============= 右图：频谱 =============
  let rx0 = 740
  let rx1 = 1338
  let ry0 = 30
  let ry1 = 362
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let RX(w) = rx0 + w / 0.025 * (rx1 - rx0)
  let RY(v) = ry1 - v / 0.6 * (ry1 - ry0)
  // 横轴刻度 0..0.025（步长 0.005）+ 顶部刻度
  for i in range(6) {
    let x = RX(i * 0.005)
    draw.line(P(x, ry1), P(x, ry1 - 8), stroke: 0.6pt)
    draw.line(P(x, ry0), P(x, ry0 + 8), stroke: 0.6pt)
    draw.content(P(x, ry1 + 22), anchor: "center", text(8.5pt)[#(i * 0.005)])
  }
  // 纵轴刻度 0.0..0.6（步长 0.1）
  for i in range(7) {
    let y = RY(i * 0.1)
    draw.line(P(rx0, y), P(rx0 + 8, y), stroke: 0.6pt)
    draw.content(P(rx0 - 8, y), anchor: "east", text(8.5pt)[#(i * 0.1)])
  }
  draw.content(P(rx0 + 600, ry1 + 44), anchor: "center", text(11pt)[ω (keV)])
  draw.content(P(rx0 - 62, RY(0.3) - 40), anchor: "center", text(11pt)[$frac(dif P_σ, dif ω dif Ω)$])
  draw.content(P(rx0 - 62, RY(0.3) + 50), anchor: "center", text(10pt)[(相对)])
  // 频谱曲线（多峰）
  let wpts = (
    (0.0, 0.0), (0.0005, 0.06), (0.001, 0.30), (0.0015, 0.54), (0.002, 0.605), (0.0025, 0.56), (0.003, 0.22),
    (0.0033, 0.10), (0.0036, 0.12), (0.004, 0.31), (0.0043, 0.40), (0.0046, 0.405), (0.0049, 0.36),
    (0.0052, 0.275), (0.0055, 0.265), (0.0058, 0.33), (0.0061, 0.44), (0.0064, 0.48), (0.0067, 0.47),
    (0.007, 0.42), (0.0074, 0.33), (0.008, 0.27), (0.0085, 0.275), (0.0088, 0.26), (0.0092, 0.16),
    (0.0098, 0.095), (0.0105, 0.095), (0.011, 0.08), (0.0115, 0.03), (0.012, 0.02), (0.0125, 0.05),
    (0.013, 0.02), (0.0135, 0.04), (0.014, 0.03), (0.0145, 0.018), (0.015, 0.03), (0.0156, 0.045),
    (0.0162, 0.038), (0.0168, 0.022), (0.0172, 0.01), (0.0178, 0.05), (0.0182, 0.042), (0.0188, 0.02),
    (0.0192, 0.012), (0.020, 0.028), (0.0208, 0.03), (0.0215, 0.02), (0.0225, 0.02), (0.0232, 0.025),
    (0.0238, 0.02), (0.0245, 0.01), (0.025, 0.005),
  )
  plot(wpts.map(p => (RX(p.at(0)), RY(p.at(1)))))
})
