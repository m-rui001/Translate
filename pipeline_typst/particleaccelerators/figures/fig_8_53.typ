// 图 8.53  边缘场 B_y(X) 的多条等时曲线：左为全区间，右为入口边缘放大
// 原图 1357×441 px，双联 gnuplot 图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 18cm, height: 5.85cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#let W = 1357
#let H = 441
#let u = 18 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#222222")
#let red = rgb("#c02020")
#let blu = rgb("#1a3fc0")
#let grn = rgb("#2a9a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左图：X -0.4..0.8，B 0.0..0.06 =====
  let x0 = 75
  let x1 = 600
  let y0 = 55
  let y1 = 370
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let xm(v) = x0 + (v + 0.4) / 1.2 * (x1 - x0)
  let ym(v) = y1 - v / 0.06 * (y1 - y0)
  for i in range(0, 7) {
    let v = -0.4 + i * 0.2
    draw.line(P(xm(v), y1), P(xm(v), y1 + 6), stroke: 0.6pt)
    draw.content(P(xm(v), y1 + 16), anchor: "center", text(size: 6pt)[#calc.round(v, digits: 1)])
  }
  for i in range(0, 7) {
    let v = i * 0.01
    draw.line(P(x0, ym(v)), P(x0 - 6, ym(v)), stroke: 0.6pt)
    draw.content(P(x0 - 9, ym(v)), anchor: "east", text(size: 6pt)[#calc.round(v, digits: 2)])
  }
  let cols = (red, blu, grn, blk, rgb("#a05010"))
  // Bz(X)：入口 -0.25 处上升，平台 0.055，出口 0.55 处下降并带振荡
  for (k, col) in cols.enumerate() {
    let pts = range(0, 300).map(i => {
      let xv = -0.4 + i / 299 * 1.2
      let rise = 1 / (1 + calc.exp(-(xv + 0.25) * 35))
      let fall = 1 / (1 + calc.exp((xv - 0.55) * 30 + k * 0.05))
      let ripple = 1 + 0.02 * calc.sin((xv - 0.55) * 80 + k * 0.6) * (if xv > 0.55 { 1 } else { 0 })
      let v = 0.055 * rise * fall * ripple
      P(xm(xv), ym(calc.max(0, v)))
    })
    draw.line(..pts, stroke: (paint: col, thickness: 0.6pt))
  }
  draw.content(P(338, 28), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(338, 410), anchor: "center", text(size: 9pt)[$X$ (m)])
  draw.content(P(34, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$B_z$ (T)]))
  draw.content(P(560, 80), anchor: "center", text(size: 7pt)[0.05 T])

  // ===== 右图：放大 X -0.23..-0.18，B 0.03..0.05 =====
  let a0 = 740
  let a1 = 1270
  let b0 = 55
  let b1 = 370
  draw.rect(P(a0, b0), P(a1, b1), stroke: (paint: blk, thickness: 0.7pt), fill: none)
  let am(v) = a0 + (v + 0.23) / 0.05 * (a1 - a0)
  let bm(v) = b1 - (v - 0.03) / 0.02 * (b1 - b0)
  for i in range(0, 6) {
    let v = -0.23 + i * 0.01
    draw.line(P(am(v), b1), P(am(v), b1 + 6), stroke: 0.6pt)
    draw.content(P(am(v), b1 + 16), anchor: "center", text(size: 6pt)[#calc.round(v, digits: 2)])
  }
  for i in range(0, 5) {
    let v = 0.03 + i * 0.005
    draw.line(P(a0, bm(v)), P(a0 - 6, bm(v)), stroke: 0.6pt)
    draw.content(P(a0 - 9, bm(v)), anchor: "east", text(size: 6pt)[#calc.round(v, digits: 3)])
  }
  for (k, col) in cols.enumerate() {
    let pts = range(0, 120).map(i => {
      let xv = -0.23 + i / 119 * 0.05
      let v = 0.03 + 0.02 / (1 + calc.exp(-(xv + 0.197 + k * 0.002) * 400))
      P(am(xv), bm(calc.min(0.0495, v)))
    })
    draw.line(..pts, stroke: (paint: col, thickness: 0.6pt))
  }
  draw.content(P(1000, 28), anchor: "center", text(size: 9pt)[Zgoubi: Spop  13-10-2023])
  draw.content(P(1000, 410), anchor: "center", text(size: 9pt)[$X$ (m)])
  draw.content(P(705, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 9pt)[$B_z$ (T)]))
})
