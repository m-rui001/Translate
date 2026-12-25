// =====================================================================
// 图 8.40 —— 各种规模系统的平均失效时间（以代码行数计量）
// 原图：figures/8.40.png（755×737 px）
// 左：y 轴线性（0–30 天）；右：y 轴对数（1–20 天）；两图 x 轴均为对数。
// 棕色“+”为数据点（近似原图分布）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 11.0
#let u = W / 755
#set page(width: W*1cm, height: 737 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#8B5A2B")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 9.4) * 43758.5453; v - calc.floor(v) }

// 数据：x 为代码行数（千行，对数 2–600），y 为平均失效时间（天）
#let data = {
  let out = ()
  for i in range(78) {
    let x = calc.pow(10, calc.log(2, base: 10) + 2.5 * rnd(i + 1))
    let r = rnd(i + 400)
    let y = 0.8 + 32 * calc.pow(r, 2.3) + 3.5 * (rnd(i + 800) - 0.5)
    out.push((x, calc.max(0.4, calc.min(36, y))))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(755, 737), fill: white, stroke: none)
  // ===== 左面板：线性 y 轴 =====
  let (lx0, lx1, yb) = (125, 320, 650)
  let LX(v) = lx0 + calc.log(v, base: 10) / 3 * (lx1 - lx0)
  let LY(v) = yb - v / 30 * (yb - 60)
  draw.line(P(lx0, 45), P(lx0, yb), stroke: 1.1pt + K)
  draw.line(P(lx0, yb), P(lx1, yb), stroke: 1.1pt + K)
  for v in (2, 10, 50, 500) {
    draw.line(P(LX(v), yb), P(LX(v), yb + 8), stroke: 1pt + K)
    draw.content(P(LX(v), yb + 24), text(size: 10pt)[#v], anchor: "center")
  }
  for v in (0, 5, 10, 15, 20, 25, 30) {
    draw.line(P(lx0 - 8, LY(v)), P(lx0, LY(v)), stroke: 1pt + K)
    draw.content(P(lx0 - 12, LY(v)), text(size: 10pt)[#v], anchor: "east")
  }
  for (x, y) in data {
    let px = LX(x); let py = LY(calc.min(30, y))
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.1pt + BR)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.1pt + BR)
  }
  draw.content(P((lx0 + lx1) / 2, 705), text(size: 11pt)[有效源代码千行数], anchor: "center")
  draw.content(P(48, 360), text(size: 11pt, rotate(-90deg, reflow: true)[平均失效时间（天）]), anchor: "center")
  // ===== 右面板：对数 y 轴 =====
  let (rx0, rx1) = (440, 635)
  let RX(v) = rx0 + calc.log(v, base: 10) / 3 * (rx1 - rx0)
  let RY(v) = yb - calc.log(v, base: 10) / calc.log(30, base: 10) * (yb - 60)
  draw.line(P(rx0, 45), P(rx0, yb), stroke: 1.1pt + K)
  draw.line(P(rx0, yb), P(rx1, yb), stroke: 1.1pt + K)
  for v in (2, 10, 50, 500) {
    draw.line(P(RX(v), yb), P(RX(v), yb + 8), stroke: 1pt + K)
    draw.content(P(RX(v), yb + 24), text(size: 10pt)[#v], anchor: "center")
  }
  for v in (1, 2, 5, 10, 20) {
    draw.line(P(rx0 - 8, RY(v)), P(rx0, RY(v)), stroke: 1pt + K)
    draw.content(P(rx0 - 12, RY(v)), text(size: 10pt)[#v], anchor: "east")
  }
  for (x, y) in data {
    let px = RX(x); let py = RY(calc.max(1, calc.min(30, y)))
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.1pt + BR)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.1pt + BR)
  }
  draw.content(P((rx0 + rx1) / 2, 705), text(size: 11pt)[有效源代码千行数], anchor: "center")
})
