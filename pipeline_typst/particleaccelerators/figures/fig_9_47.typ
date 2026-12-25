// 图 9.35  ψ=0.2 mrad 方向的双峰电脉冲分量 Eσ(τ)、Eπ(τ)（左）及其干涉谱（右，σ/π 标注）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1358
#let H = 465
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：E_sigma, E_pi vs tau =================
  draw.content(P(6, 4), anchor: "north-west", text(9pt)[Zgoubi | Zpop])
  draw.content(P(6, 20), anchor: "north-west", text(7pt)[29-11-2023])
  draw.content(P(420, 8), anchor: "north", text(8pt)[E_Σ,  E_π  (V/m) 随 τ  (s) 变化])
  let x0 = 58
  let x1 = 660
  let y0 = 28
  let y1 = 425
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X(t) = x0 + t / 0.35 * (x1 - x0)
  let Y(v) = y1 - (v + 0.05) / 0.105 * (y1 - y0)
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.7pt))
  // x 轴：0.0..0.3 ×10^-15，步长 0.1
  for k in range(0, 4) {
    let t = k * 0.1
    draw.line(P(X(t), y1), P(X(t), y1 - 7), stroke: 0.5pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 7), stroke: 0.5pt)
    draw.content(P(X(t), y1 + 16), anchor: "center", text(7.5pt)[#(if k == 0 { "0.0" } else { "0." + str(k) })])
    draw.content(P(X(t) + 16, y1 + 16), anchor: "center", text(6.5pt)[E−15])
  }
  for (v, lab) in ((0.04, [0.04]), (0.02, [0.02]), (0.0, [0.0]), (-0.02, [−0.02]), (-0.04, [−0.04])) {
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.5pt)
    draw.line(P(x1, Y(v)), P(x1 - 7, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(7.5pt)[#lab])
  }
  // 两个脉冲群的 Eσ（正峰）与 Eπ（负峰）
  for (tc, sgn) in ((0.072, 1), (0.300, 1)) {
    // Eσ：窄正峰（+0.05 / +0.028），带小负尾
    let ps = ()
    for k in range(0, 81) {
      let t = tc - 0.06 + k / 80 * 0.12
      let dt = (t - tc) / 0.0042
      let v = 0.05 / (1 + dt * dt) - 0.0015 / (1 + calc.pow((t - tc - 0.008) / 0.008, 2))
      ps.push(P(X(t), Y(v)))
    }
    draw.line(..ps, stroke: (paint: black, thickness: 0.8pt))
    // Eπ：更尖的负峰（−0.049 / −0.031），正尾
    let pp = ()
    for k in range(0, 81) {
      let t = tc - 0.06 + k / 80 * 0.12
      let dt = (t - (tc - 0.004)) / 0.0028
      let v = -0.049 / (1 + dt * dt) + 0.004 / (1 + calc.pow((t - tc + 0.004) / 0.012, 2))
      pp.push(P(X(t), Y(v)))
    }
    draw.line(..pp, stroke: (paint: black, thickness: 0.8pt))
  }
  draw.content(P(105, 145), anchor: "center", text(10pt)[$E_σ$])
  draw.content(P(122, 270), anchor: "center", text(10pt)[$E_π$])

  // ================= 右：干涉谱 =================
  draw.content(P(1040, 20), anchor: "center", text(11pt)[$2 frac(dif P_(σ, π), dif ω dif φ dif ψ)$])
  let rx0 = 742
  let rx1 = 1338
  let ry0 = 28
  let ry1 = 428
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let RX(w) = rx0 + w / 0.30 * (rx1 - rx0)
  let RY(v) = ry1 - v / 0.56e-28 * (ry1 - ry0)
  // x 轴 0.0..0.3（keV？标记为 ω (keV) 在图内；步长 0.05）
  for k in range(0, 7) {
    let w = k * 0.05
    draw.line(P(RX(w), ry1), P(RX(w), ry1 - 7), stroke: 0.5pt)
    draw.line(P(RX(w), ry0), P(RX(w), ry0 + 7), stroke: 0.5pt)
    draw.content(P(RX(w), ry1 + 16), anchor: "center", text(7.5pt)[#(if k == 0 { "0.0" } else { str(calc.round(w, digits: 2)) })])
  }
  draw.content(P(880, ry1 - 60), anchor: "center", text(9pt)[ω (keV)])
  for k in range(0, 6) {
    let v = k * 0.1e-28
    let y = RY(v)
    draw.line(P(rx0, y), P(rx0 + 7, y), stroke: 0.5pt)
    draw.line(P(rx1, y), P(rx1 - 7, y), stroke: 0.5pt)
    draw.content(P(rx0 - 6, y), anchor: "east", text(6.5pt)[#(if k == 0 { "0.0" } else if k == 5 { "0.5E−28" } else { str(calc.round(v * 1e29, digits: 1)) + "E−29" })])
  }
  // 干涉谱：多个峰（包络峰 0.55e-28 @ ω≈0.06），带密集振荡
  let pts = ()
  for k in range(0, 1801) {
    let w = k / 1800 * 0.28
    let env = calc.exp(-calc.pow((w - 0.062) / 0.085, 2)) * (1 + 0.55 * calc.exp(-calc.pow((w - 0.10) / 0.03, 2)))
    let envv = 0.52e-28 * env + 0.07e-28 * calc.exp(-w / 0.16)
    let fringe = 0.78 + 0.22 * calc.cos(w * 2 * calc.pi / 0.0052)
    pts.push(P(RX(w), RY(envv * fringe)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.55pt))
  // 谱峰上标注 π 与 σ
  draw.content(P(RX(0.036), RY(0.36e-28)), anchor: "center", text(9pt)[$π$])
  draw.content(P(RX(0.082), RY(0.40e-28)), anchor: "center", text(9pt)[$σ$])
})
