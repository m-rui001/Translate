// 图 12.25 含气泡沫中的声速随气体体积分数变化（Wood 公式）
#set page(width: 12.8cm, height: 7.57cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 517
#let u = 12.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 坐标映射：x 0..1（左 118，右 840）；y 10..1000 对数（底 425，顶 15）
#let gx(v) = 118 + (840 - 118) * v
#let gy(c) = 425 - (425 - 15) * calc.log(c / 10, base: 10) / 2

// Wood 公式混合声速：气相空气（343 m/s, 1.2 kg/m³）与水（1480 m/s, 1000 kg/m³）
#let wood(alpha) = {
  let kg = 1.2 * 343 * 343
  let kl = 1000 * 1480 * 1480
  let k = 1 / (alpha / kg + (1 - alpha) / kl)
  let rho = alpha * 1.2 + (1 - alpha) * 1000
  calc.sqrt(k / rho)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 水平网格（对数刻度 10, 100, 1000）
  for (c, lab) in ((10, "10"), (100, "100"), (1000, "1,000")) {
    draw.line(P(118, gy(c)), P(840, gy(c)), stroke: 0.7pt + luma(120))
    draw.line(P(110, gy(c)), P(118, gy(c)), stroke: 1pt + ink)
    draw.content(P(102, gy(c)), anchor: "east", text(size: 11pt)[#lab])
  }
  // x 轴与横轴刻度
  draw.line(P(118, 425), P(840, 425), stroke: 1.2pt + ink)
  draw.line(P(118, 15), P(118, 425), stroke: 1.2pt + ink)
  for k in range(6) {
    let v = k * 0.2
    draw.line(P(gx(v), 425), P(gx(v), 417), stroke: 1.1pt + ink)
    draw.content(P(gx(v), 448), anchor: "center", text(size: 11pt)[#(calc.round(v * 10) / 10)])
  }
  draw.content(P(480, 500), anchor: "center", text(size: 12pt)[气体体积分数])
  draw.content(P(36, 220), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[声速 [m/s]]))
  // 声速曲线（限制在纵轴 [10,1000] 内）
  let pts = ()
  for i in range(420) {
    let al = 0.0015 + (0.9985 - 0.0015) * i / 419
    let c = wood(al)
    let v = calc.min(1000, calc.max(10, c))
    pts.push(P(gx(al), gy(v)))
  }
  draw.line(..pts, stroke: 1.7pt + ink)
})
