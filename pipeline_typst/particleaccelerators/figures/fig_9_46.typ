// 图 9.34  同号偶极子双峰电脉冲 Eσ(τ)（左）及其干涉谱与单偶极子谱对比（右）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.24cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1359
#let H = 474
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：E_sigma(tau) 两个尖脉冲 =================
  draw.content(P(6, 4), anchor: "north-west", text(9pt)[Zgoubi | Zpop])
  draw.content(P(6, 20), anchor: "north-west", text(7pt)[29-11-2023])
  draw.content(P(410, 8), anchor: "north", text(8pt)[E_Σ  (V/m) 随 τ  (s) 变化])
  let x0 = 58
  let x1 = 660
  let y0 = 28
  let y1 = 408
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X(t) = x0 + t / 0.25 * (x1 - x0)
  let Y(v) = y1 - (v + 5000) / 9900 * (y1 - y0)
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.7pt))
  // x 轴：0.0..0.25 ×10^-15，步长 0.05
  for k in range(0, 6) {
    let t = k * 0.05
    draw.line(P(X(t), y1), P(X(t), y1 - 7), stroke: 0.5pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 7), stroke: 0.5pt)
    let lab = if k == 0 { "0.0" } else { "0." + str(k * 5) }
    draw.content(P(X(t), y1 + 16), anchor: "center", text(7pt)[#lab])
  }
  for k in range(4) {
    draw.content(P(X(0.025 + k * 0.05), y1 + 28), anchor: "center", text(6.5pt)[E−15])
    draw.line(P(X(0.02 + k * 0.05), y1 + 12), P(X(0.03 + k * 0.05), y1 + 12), stroke: 0.4pt)
  }
  for k in range(-2, 3) {
    let v = k * 2000
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.5pt)
    draw.line(P(x1, Y(v)), P(x1 - 7, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(7pt)[#v])
  }
  // 两个窄脉冲：正峰 @ τ=0.048e-15（+4700），负峰 @ τ=0.205e-15（−4900）
  for (t0, amp, wid) in ((0.048, 4700, 0.0042), (0.205, -4900, 0.0042)) {
    let pts = ()
    for k in range(0, 61) {
      let t = t0 - 0.03 + k / 60 * 0.06
      let dt = (t - t0) / wid
      let v = amp / (1 + dt * dt) - 0.08 * amp * calc.exp(-calc.pow((t - t0) / 0.01, 2))
      pts.push(P(X(t), Y(v)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.8pt))
  }

  // ================= 右：干涉谱 + 单偶极子谱 =================
  draw.content(P(1050, 20), anchor: "center", text(11pt)[$2 frac(dif P_(σ, π), dif ω dif φ dif ψ)$])
  let rx0 = 742
  let rx1 = 1338
  let ry0 = 28
  let ry1 = 408
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let RX(w) = rx0 + w / 1000 * (rx1 - rx0)
  // 0..1000 keV
  let RY(v) = ry1 - v / 1.9e-26 * (ry1 - ry0)
  for k in range(0, 6) {
    let w = k * 200
    draw.line(P(RX(w), ry1), P(RX(w), ry1 - 7), stroke: 0.5pt)
    draw.line(P(RX(w), ry0), P(RX(w), ry0 + 7), stroke: 0.5pt)
    draw.content(P(RX(w), ry1 + 16), anchor: "center", text(7pt)[#w])
  }
  draw.content(P(780, ry1 - 42), anchor: "center", text(9pt)[ω (keV)])
  for k in range(0, 10) {
    let v = k * 0.2e-26
    let y = RY(v)
    draw.line(P(rx0, y), P(rx0 + 7, y), stroke: 0.5pt)
    draw.line(P(rx1, y), P(rx1 - 7, y), stroke: 0.5pt)
    draw.content(P(rx0 - 6, y), anchor: "east", text(6.5pt)[#(if k == 0 { "0.0" } else { str(calc.round(v * 1e26, digits: 1)) + "E−26" })])
  }
  // 单偶极子谱（下方光滑粗线）：峰 0.042e-25 @ 260 keV
  let sm = ()
  for k in range(0, 401) {
    let w = k / 400 * 1000
    let shape = if w < 260 { calc.pow(w / 260, 0.85) * calc.exp((1 - calc.pow(w / 260, 2)) * 0.5) } else { calc.pow(260 / w, 0.78) }
    sm.push(P(RX(w), RY(0.042e-25 * shape)))
  }
  draw.line(..sm, stroke: (paint: black, thickness: 1.3pt))
  // 干涉谱（高密梳齿）：包络峰 0.18e-25，谷线在 0，条纹周期 ~14 keV
  let comb = ()
  for k in range(0, 3001) {
    let w = k / 3000 * 1000
    let env = if w < 250 { calc.pow(w / 250, 1.1) * calc.exp((1 - calc.pow(w / 250, 2)) * 0.6) } else { calc.pow(250 / w, 0.72) }
    let envv = 0.18e-25 * env
    let fringe = calc.pow(calc.abs(calc.cos(calc.pi * w / 14.0)), 0.55)
    comb.push(P(RX(w), RY(envv * fringe)))
  }
  draw.line(..comb, stroke: (paint: black, thickness: 0.45pt))
})
