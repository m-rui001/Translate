// 图 3.52  能量偏差 ΔW [MeV] 随 RF 相位的抛物线散点（紫色）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.30cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 177
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#6a3fb0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(38, 16), P(240, 150), stroke: 0.5pt, fill: none)
  // 横轴 RF phase [rad] 0.5..4
  for k in range(8) {
    let x = 38 + k * 28.9
    draw.line(P(x, 150), P(x, 145), stroke: 0.4pt)
    draw.content(P(x, 158), anchor: "center", text(4.8pt)[#(0.5 + k * 0.5)])
  }
  // 纵轴 -0.08..0.12
  for k in range(6) {
    let y = 150 - k * 26.8
    draw.line(P(38, y), P(43, y), stroke: 0.4pt)
    draw.content(P(34, y), anchor: "east", text(4.5pt)[#(-0.08 + k * 0.04)])
  }
  draw.content(P(140, 172), anchor: "center", text(5.5pt)[高频相位 [rad]])
  draw.content(P(16, 84), anchor: "center", text(5.5pt, rotate(-90deg)[$Delta W$ [MeV]]))
  // 紫色散点抛物线（开口向下，顶点在 x≈1.6）
  for k in range(46) {
    let ph = 0.95 + k * 0.06
    let w = 0.11 - 0.068 * (ph - 1.65) * (ph - 1.65)
    let jitter = 0.004 * calc.sin(k * 2.3)
    draw.circle(P(38 + (ph - 0.5) / 3.5 * 202, 150 - (w + 0.08 + jitter) / 0.2 * 134), radius: 0.75 * u, fill: purple, stroke: none)
  }
})
