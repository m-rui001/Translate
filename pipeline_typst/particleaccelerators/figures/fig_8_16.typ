// 图 8.16  辐射场（左：E_σ, E_π 随 t）与谱亮度（右）随频率 ω 的分布
// 原图 1358×469 px，双面板 gnuplot 图；红线为数值结果，黑线为包络/理论
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 17cm, height: 5.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 1358
#let H = 469
#let u = 17 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左面板 =====
  let x0 = 72
  let x1 = 540
  let y0 = 70
  let y1 = 405
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.7pt, fill: none)
  for i in range(0, 11) {
    let xx = x0 + i / 10 * (x1 - x0)
    draw.line(P(xx, y1), P(xx, y1 + 6), stroke: 0.6pt)
    draw.content(P(xx, y1 + 14), anchor: "center", text(size: 5.2pt)[#(i * 10)])
  }
  for i in range(0, 6) {
    let yy = y1 - i / 5 * (y1 - y0)
    draw.line(P(x0, yy), P(x0 - 6, yy), stroke: 0.6pt)
    draw.content(P(x0 - 10, yy), anchor: "east", text(size: 5.2pt)[#(i * 0.7)])
  }
  // 红色高频抖动曲线 E_sigma、E_pi
  let t1 = range(0, 700).map(i => {
    let x = x0 + i / 699 * (x1 - x0)
    let ph = i * 0.33
    let yv = 0.35 + 0.22 * calc.sin(ph) + 0.18 * calc.sin(i * 0.61) * calc.sin(i * 0.11)
    P(x, y1 - calc.max(0.02, yv) / 3.5 * (y1 - y0))
  })
  let t2 = range(0, 700).map(i => {
    let x = x0 + i / 699 * (x1 - x0)
    let ph = i * 0.33 + 1.2
    let yv = 0.35 + 0.22 * calc.sin(ph) * 0.8 + 0.05 * calc.sin(i * 1.1)
    P(x, y1 - calc.max(0.02, yv) / 3.5 * (y1 - y0))
  })
  draw.line(..t1, stroke: (paint: red, thickness: 0.6pt))
  draw.line(..t2, stroke: (paint: blk, thickness: 0.6pt))
  draw.content(P((x0 + x1) / 2, y0 + 22), anchor: "center", text(size: 8pt)[$E_sigma, E_pi$])
  draw.content(P((x0 + x1) / 2, y1 + 34), anchor: "center", text(size: 7pt)[$t$])
  draw.content(P(20, (y0 + y1) / 2), anchor: "center", rotate(-90deg, reflow: true, text(size: 7pt)[$E_sigma, E_pi (V/m)$]))

  // ===== 右面板 =====
  let a0 = 730
  let a1 = 1120
  let b0 = 70
  let b1 = 405
  draw.rect(P(a0, b0), P(a1, b1), stroke: 0.7pt, fill: none)
  // 红色锯齿折线（谱亮度）
  let spec = (
    P(a0, 330), P(a0 + 20, 300), P(a0 + 35, 340), P(a0 + 50, 220),
    P(a0 + 70, 280), P(a0 + 90, 190), P(a0 + 110, 240), P(a0 + 130, 150),
    P(a0 + 150, 200), P(a0 + 170, 120), P(a0 + 190, 160), P(a0 + 215, 95),
    P(a0 + 240, 130), P(a0 + 265, 80), P(a0 + 290, 105), P(a0 + 320, 75),
    P(a0 + 355, 88), P(a1, 70),
  )
  draw.line(..spec, stroke: (paint: red, thickness: 0.8pt))
  for i in range(0, 6) {
    let xx = a0 + i / 5 * (a1 - a0)
    draw.line(P(xx, b1), P(xx, b1 + 6), stroke: 0.6pt)
    draw.content(P(xx, b1 + 14), anchor: "center", text(size: 5.2pt)[#(i * 0.5)])
  }
  for i in range(0, 4) {
    let yy = b1 - i / 3 * (b1 - b0)
    draw.line(P(a0, yy), P(a0 - 6, yy), stroke: 0.6pt)
    draw.content(P(a0 - 10, yy), anchor: "east", text(size: 5pt)[$#(i)*10^(-32)$])
  }
  draw.content(P((a0 + a1) / 2, b1 + 34), anchor: "center", text(size: 7pt)[$omega$ (keV)])
  draw.content(P(1220, b0 + 30), anchor: "center", text(size: 7pt)[spectral 亮度])
  draw.content(P(1220, b0 + 55), anchor: "center", text(size: 7pt)[(ph / s / mm² / mrad² / 0.1% bw)])
})
