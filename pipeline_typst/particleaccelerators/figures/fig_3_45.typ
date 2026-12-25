// 图 3.45  自旋分量 ΔS 随时间的周期性尖峰演化（紫、绿、蓝、黄四曲线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 256
#let H = 184
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#7a3fa8")
#let green = rgb("#2f9a6f")
#let blue = rgb("#2f5fc0")
#let yellow = rgb("#d0b020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(34, 18), P(214, 148), stroke: 0.5pt, fill: none)
  // 纵轴 0..0.0004
  for k in range(5) {
    let y = 148 - k * 32.5
    draw.line(P(34, y), P(39, y), stroke: 0.4pt)
    draw.content(P(30, y), anchor: "east", text(3.8pt)[#(k * 0.0001)])
  }
  // 横轴 0..30 t [s]
  for k in range(7) {
    let x = 34 + k * 30
    draw.line(P(x, 148), P(x, 143), stroke: 0.4pt)
    draw.content(P(x, 156), anchor: "center", text(4pt)[#(k * 5)])
  }
  draw.content(P(124, 176), anchor: "center", text(5pt)[$t$ [s]])
  draw.content(P(10, 84), anchor: "center", text(4.5pt, rotate(-90deg)[$Delta S$]))
  // 四条曲线
  let wave(amp, fn, col) = {
    let pts = ()
    for k in range(121) {
      let t = k / 120 * 30
      pts.push(P(34 + t / 30 * 180, 146 - fn(t) * amp))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 0.6pt))
  }
  // 紫色尖峰：周期性 |sin| 峰
  wave(132, t => calc.pow(calc.abs(calc.sin(t * 0.62)), 8), purple)
  wave(70, t => calc.pow(calc.abs(calc.sin(t * 0.62)), 8) * 0.8 + 0.02, green)
  wave(26, t => calc.pow(calc.abs(calc.sin(t * 0.62)), 8) * 0.5 + 0.03 + 0.02 * calc.sin(t * 1.3), blue)
  wave(8, t => 0.35 + 0.05 * calc.sin(t * 0.9), yellow)
  // 图例
  draw.rect(P(154, 22), P(212, 46), stroke: 0.35pt, fill: white)
  for (j, col) in ((0, purple), (1, green), (2, blue), (3, yellow)) {
    draw.line(P(158, 27 + j * 5), P(172, 27 + j * 5), stroke: (paint: col, thickness: 0.5pt))
  }
  draw.content(P(174, 28), anchor: "west", text(3.5pt)[$S_1$])
})
