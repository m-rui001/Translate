// 原图 p342_0_x1157.png：单组箱线图（纵轴 0–100）
#set page(width: 5.2cm, height: 5.2 * 429 / 236 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, fill: luma(45))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 236
#let H = 429
#let u = 5.2 / W
#let P(x, y) = (x * u, -y * u)

// 纵轴 0 在 y=421，100 在 y=5
#let y0 = 421.0
#let ytop = 5.0
#let vy(v) = y0 - v * (y0 - ytop) / 100

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for v in range(0, 101, step: 10) {
    let y = vy(v)
    draw.line(P(32, y), P(231, y), stroke: 0.5pt + luma(228))
    draw.content(P(24, y), text(size: 8.6pt, fill: luma(40), str(v)), anchor: "east")
  }

  // 箱体：四分位约为 75 与 45，中位数约 60
  draw.rect(P(82, 109), P(184, 234), fill: rgb("#6098cb"), stroke: 1pt + rgb("#4a82b4"))
  draw.line(P(82, 172), P(184, 172), stroke: 1.2pt + rgb("#4d85b8"))
  // 上下须线与端帽（上须 100，下须约 10）
  draw.line(P(133, 5), P(133, 109), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(120, 5), P(148, 5), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(133, 234), P(133, 381), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(120, 381), P(148, 381), stroke: 1.1pt + rgb("#4d85b8"))
})
