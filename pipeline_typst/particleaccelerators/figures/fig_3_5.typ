// 图 3.5  高频电压 V = V sin(ω_RF t) 与粒子相位 φ_A、φ_B、φ_C
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 326
#let H = 107
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平轴与竖直轴
  draw.line(P(12, 60), P(310, 60), stroke: (paint: black, thickness: 0.5pt),
    mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(16, 96), P(16, 16), stroke: 0.5pt)
  draw.content(P(316, 60), anchor: "west", text(8pt)[$phi = omega_("RF") thin t$])
  // 正弦曲线
  let pts = ()
  for k in range(101) {
    let x = 20 + k * 2.85
    let y = 60 - 36 * calc.sin((k / 100) * 2.6 * calc.pi)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: red, thickness: 0.8pt))
  // 三个相位点（空心圆）与标注
  let xa = 44
  let ya = 60 - 36 * calc.sin((xa - 20) / 285 * 2.6 * calc.pi)
  draw.circle(P(xa, ya), radius: 1.6 * u, fill: white, stroke: (paint: black, thickness: 0.5pt))
  draw.content(P(xa, 86), anchor: "center", text(8pt)[$phi_A$])
  let xb = 100
  let yb = 60 - 36 * calc.sin((xb - 20) / 285 * 2.6 * calc.pi)
  draw.circle(P(xb, yb), radius: 1.6 * u, fill: white, stroke: (paint: black, thickness: 0.5pt))
  draw.content(P(xb, 86), anchor: "center", text(8pt)[$phi_B$])
  let xc = 156
  let yc = 60 - 36 * calc.sin((xc - 20) / 285 * 2.6 * calc.pi)
  draw.circle(P(xc, yc), radius: 1.6 * u, fill: white, stroke: (paint: black, thickness: 0.5pt))
  draw.content(P(xc, 86), anchor: "center", text(8pt)[$phi_C$])
  // 顶部公式
  draw.content(P(64, 14), anchor: "center", text(9pt)[$V = V sin(omega_("RF") t)$])
})
