// 图 9.33  单偶极子电脉冲 Eσ(τ)（左）及其频谱 2π dP/(dω dφ dψ)（右）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt)
#let W = 1358
#let H = 464
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：E_sigma(t) 单脉冲 =================
  draw.content(P(8, 4), anchor: "north-west", text(9pt)[Zgoubi | Zpop])
  draw.content(P(8, 20), anchor: "north-west", text(7pt)[29-11-2023])
  draw.content(P(410, 8), anchor: "north", text(8pt)[E_Σ  (V/m) 随 t  (s) 变化])
  let x0 = 48
  let x1 = 660
  let y0 = 28
  let y1 = 410
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let X(t) = x0 + (t - 4.9618) / 0.0018 * (x1 - x0)
  let Y(v) = y1 - (v + 500) / 5900 * (y1 - y0)
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.7pt))
  // x 轴刻度：4.9619..4.9636 ×10^-16
  for (t, lab) in ((4.9620, [4.962]), (4.9624, [4.9624]), (4.9628, [4.9628]), (4.9632, [4.9632]), (4.9636, [4.9636])) {
    draw.line(P(X(t), y1), P(X(t), y1 - 7), stroke: 0.5pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 7), stroke: 0.5pt)
    draw.content(P(X(t), y1 + 15), anchor: "center", text(7pt)[#lab])
  }
  draw.content(P(150, y1 + 30), anchor: "center", text(7pt)[E−16])
  draw.content(P(430, y1 + 30), anchor: "center", text(7pt)[E−16])
  // y 刻度 0..5000
  for k in range(0, 6) {
    let v = k * 1000
    draw.line(P(x0, Y(v)), P(x0 + 7, Y(v)), stroke: 0.5pt)
    draw.content(P(x0 - 6, Y(v)), anchor: "east", text(7pt)[#v])
  }
  // 窄脉冲：洛伦兹型峰 5100，中心 4.96268e-16，宽 ~5e-20 s
  let pts = ()
  for k in range(0, 1201) {
    let t = 4.9618 + k / 1200 * 0.0018
    let dt = (t - 4.96268) / 0.000035
    let v = 5100 / (1 + dt * dt) - 45
    pts.push(P(X(t), Y(v)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.8pt))

  // ================= 右：频谱 =================
  draw.content(P(1050, 20), anchor: "center", text(11pt)[$2 π frac(dif P, dif ω dif φ dif ψ)$])
  let rx0 = 742
  let rx1 = 1338
  let ry0 = 28
  let ry1 = 410
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.8pt), fill: none)
  let RX(w) = rx0 + w / 1000 * (rx1 - rx0)
  let RY(v) = ry1 - (v + 0.02e-26) / 0.46e-26 * (ry1 - ry0)
  // x 轴 0..1000（步长 200）
  for k in range(0, 6) {
    let w = k * 200
    draw.line(P(RX(w), ry1), P(RX(w), ry1 - 7), stroke: 0.5pt)
    draw.line(P(RX(w), ry0), P(RX(w), ry0 + 7), stroke: 0.5pt)
    draw.content(P(RX(w), ry1 + 15), anchor: "center", text(7pt)[#w])
  }
  draw.content(P(780, ry1 - 40), anchor: "center", text(9pt)[ω (keV)])
  // y 轴：0..0.4E-26（步长 0.5E-27）
  for k in range(0, 10) {
    let v = k * 0.05e-26
    let y = RY(v)
    draw.line(P(rx0, y), P(rx0 + 7, y), stroke: 0.5pt)
    draw.line(P(rx1, y), P(rx1 - 7, y), stroke: 0.5pt)
    draw.content(P(rx0 - 6, y), anchor: "east", text(6.5pt)[#(if k == 0 { "0.0" } else { str(calc.round(v * 1e26, digits: 2)) + "E−26" })])
  }
  draw.content(P(670, 90), anchor: "center", text(7pt, rotate(-90deg)[2π dP/(dω dφ dψ)]))
  // 光滑谱：ω→0 线性上升，峰值 0.42e-26 @ 260 keV，随后 ~ω^-? 缓降，带细微纹波
  let pts = ()
  for k in range(0, 1201) {
    let w = k / 1200 * 1000
    let peak = 0.42e-26
    let shape = if w < 260 { calc.pow(w / 260, 0.8) * calc.exp((1 - calc.pow(w / 260, 2)) * 0.55) } else { calc.pow(260 / w, 0.62) * 0.995 }
    let ripple = if w > 95 { 1 + 0.035 * calc.sin(w * 0.19) } else { 1 }
    pts.push(P(RX(w), RY(peak * shape * ripple)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.8pt))
})
