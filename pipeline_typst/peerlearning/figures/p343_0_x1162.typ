// 原图 p343_0_x1162.png：单组箱线图（纵轴 0–100）
#set page(width: 5.2cm, height: 5.2 * 427 / 237 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, fill: luma(45))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 237
#let H = 427
#let u = 5.2 / W
#let P(x, y) = (x * u, -y * u)

// 纵轴 0 在 y=420，100 在 y=4
#let y0 = 420.0
#let ytop = 4.0
#let vy(v) = y0 - v * (y0 - ytop) / 100

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for v in range(0, 101, step: 10) {
    let y = vy(v)
    draw.line(P(32, y), P(233, y), stroke: 0.5pt + luma(228))
    draw.content(P(24, y), text(size: 8.6pt, fill: luma(40), str(v)), anchor: "east")
  }

  // 箱体：四分位约为 70 与 40，中位数约 55
  draw.rect(P(83, 129), P(185, 255), fill: rgb("#6098cb"), stroke: 1pt + rgb("#4a82b4"))
  draw.line(P(83, 192), P(185, 192), stroke: 1.2pt + rgb("#4d85b8"))
  // 上下须线与端帽（上须约 90，下须约 15）
  draw.line(P(134, 46), P(134, 129), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(120, 46), P(148, 46), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(134, 255), P(134, 358), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(120, 358), P(148, 358), stroke: 1.1pt + rgb("#4d85b8"))
})
