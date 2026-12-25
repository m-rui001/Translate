// =====================================================================
// 图 8.34 —— Sun SPARCcenter 2000（8 CPU）上 SPEC SDM91 吞吐量及排队模型拟合
// 原图：figures/8.34.png（760×700 px）
// 横轴：并发工作负载（0–140）；纵轴：吞吐量（0–20）。
// 红色：Amdahl；绿色：二次 Amdahl；蓝色：排队；黑色“+”为实测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 700 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D04040")
#let GR = rgb("#20A040")
#let BL = rgb("#2060D0")
#let BK = rgb("#000000")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 4.2) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(760, 700), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (90, 50, 680, 520)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt + K)
  for (i, t) in ("0", "20", "40", "60", "80", "100", "120", "140").enumerate() {
    let x = x0 + i * (x1 - x0) / 8
    draw.line(P(x, y1), P(x, y1 + 7), stroke: 1pt + K)
    draw.content(P(x, y1 + 26), [#t], anchor: "center")
  }
  for (i, t) in ("0", "5", "10", "15", "20").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 7, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 12, y), [#t], anchor: "east")
  }
  draw.content(P(385, 580), [并发工作负载], anchor: "center")
  draw.content(P(40, 285), text(rotate(-90deg, reflow: true)[吞吐量（单位时间作业数）]), anchor: "center")
  let X(t) = x0 + t / 140 * (x1 - x0)
  let Y(v) = y1 - v / 20 * (y1 - y0)
  // Amdahl 曲线（随负载缓慢上升，在 x=140 达到约 20.8）
  let p1 = ()
  for i in range(71) {
    let t = i * 2; let v = 22 * (1 - calc.exp(-t / 45))
    p1.push(P(X(t), Y(v)))
  }
  for i in range(p1.len() - 1) { draw.line(p1.at(i), p1.at(i + 1), stroke: 1.7pt + RD) }
  // 二次 Amdahl（约 x=60 达到峰值 ~19.2，随后下降到 ~15）
  let p2 = ()
  for i in range(71) {
    let t = i * 2; let v = 20 * (1 - calc.exp(-t / 9)) - 0.00022 * t * t
    p2.push(P(X(t), Y(v)))
  }
  for i in range(p2.len() - 1) { draw.line(p2.at(i), p2.at(i + 1), stroke: 1.7pt + GR) }
  // 排队模型（迅速上升到约 18 的平台）
  let p3 = ()
  for i in range(71) {
    let t = i * 2; let v = 18 * (1 - calc.exp(-t / 5.5))
    p3.push(P(X(t), Y(v)))
  }
  for i in range(p3.len() - 1) { draw.line(p3.at(i), p3.at(i + 1), stroke: 1.7pt + BL) }
  // 实测“+”（沿排队曲线）
  for t in (20, 25, 90, 130) {
    let v = 18 * (1 - calc.exp(-t / 5.5))
    let px = X(t); let py = Y(v)
    draw.line(P(px - 6, py), P(px + 6, py), stroke: 1.4pt + BK)
    draw.line(P(px, py - 6), P(px, py + 6), stroke: 1.4pt + BK)
  }
  // 图例（放在绘图区内部右下，原图位置；色块符号）
  let lx = 405
  for (k, lab, col) in ((0, "Amdahl", RD), (1, "二次 Amdahl", GR), (2, "排队", BL)) {
    let ly = 425 + k * 40
    draw.rect(P(lx, ly - 9), P(lx + 16, ly + 9), fill: col, stroke: 0.7pt + K)
    draw.content(P(lx + 26, ly), text(size: 10pt)[#lab], anchor: "west")
  }
})
