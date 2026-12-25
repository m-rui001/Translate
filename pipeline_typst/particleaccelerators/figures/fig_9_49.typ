// 图 9.37（正文内小图）ψ=0.2 mrad 同号偶极子双峰电脉冲分量（左）与干涉谱（右，低清原图重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9cm, height: 3.01cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt)
#let W = 326
#let H = 109
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ============ 左：Eσ(τ), Eπ(τ) ============
  let x0 = 10
  let x1 = 158
  let y0 = 6
  let y1 = 98
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.5pt), fill: none)
  let yc = 54
  draw.line(P(x0, yc), P(x1, yc), stroke: (paint: black, thickness: 0.4pt))
  // 两组脉冲：正尖峰与负尖峰
  for tx in (46, 108) {
    let pp = ()
    for k in range(0, 31) {
      let t = tx - 10 + k / 30 * 20
      let dt = (t - tx) / 1.1
      pp.push(P(x0 + t / 160 * (x1 - x0), yc - 34 / (1 + dt * dt) + 1))
    }
    draw.line(..pp, stroke: (paint: black, thickness: 0.55pt))
    let pn = ()
    for k in range(0, 31) {
      let t = tx - 10 + k / 30 * 20
      let dt = (t - tx - 1.5) / 0.8
      pn.push(P(x0 + t / 160 * (x1 - x0), yc + 32 / (1 + dt * dt) - 1))
    }
    draw.line(..pn, stroke: (paint: black, thickness: 0.55pt))
  }
  // 左图标注
  draw.content(P(18, y0 + 6), anchor: "west", text(4.5pt)[Eσ, Eπ (V/m)])
  draw.content(P(36, yc - 20), anchor: "east", text(4.5pt)[$E_σ$])
  draw.content(P(36, yc + 18), anchor: "east", text(4.5pt)[$E_π$])
  draw.content(P(118, y1 + 4), anchor: "center", text(4.5pt)[τ (s)])
  // ============ 右：干涉谱 ============
  let rx0 = 192
  let rx1 = 320
  let ry0 = 6
  let ry1 = 98
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.5pt), fill: none)
  let RY(v) = ry1 - v / 0.55 * (ry1 - ry0)
  // 约 6 个梳齿峰，幅度递减
  let pts = ()
  for k in range(0, 901) {
    let w = k / 900 * 0.34
    let env = 0.52 * calc.exp(-w / 0.12) * (1 + 0.4 * calc.exp(-calc.pow((w - 0.05) / 0.025, 2)))
    let fringe = calc.pow(calc.abs(calc.cos(calc.pi * w / 0.045)), 0.5)
    pts.push(P(rx0 + w / 0.35 * (rx1 - rx0), RY(env * fringe)))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.45pt))
  // 底部光滑包络
  let sm = ()
  for k in range(0, 401) {
    let w = k / 400 * 0.34
    sm.push(P(rx0 + w / 0.35 * (rx1 - rx0), RY(0.075 * calc.exp(-w / 0.14))))
  }
  draw.line(..sm, stroke: (paint: black, thickness: 0.7pt))
  draw.content(P(rx0 + 10, ry0 + 6), anchor: "west", text(4.5pt)[2π dP/(dω dφ dψ)])
  draw.content(P(rx1 - 16, ry1 - 8), anchor: "east", text(4.5pt)[ω (keV)])
})
