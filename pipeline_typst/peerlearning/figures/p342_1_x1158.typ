// 原图 p342_1_x1158.png：单组箱线图（纵轴 0–100）
#set page(width: 5.2cm, height: 5.2 * 428 / 237 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, fill: luma(45))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 237
#let H = 428
#let u = 5.2 / W
#let P(x, y) = (x * u, -y * u)

// 纵轴 0 在 y=421，100 在 y=4
#let y0 = 421.0
#let ytop = 4.0
#let vy(v) = y0 - v * (y0 - ytop) / 100

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for v in range(0, 101, step: 10) {
    let y = vy(v)
    draw.line(P(32, y), P(232, y), stroke: 0.5pt + luma(228))
    draw.content(P(24, y), text(size: 8.6pt, fill: luma(40), str(v)), anchor: "east")
  }

  // 箱体：四分位约为 70 与 30，中位数约 50
  draw.rect(P(82, 129), P(185, 297), fill: rgb("#6098cb"), stroke: 1pt + rgb("#4a82b4"))
  draw.line(P(82, 213), P(185, 213), stroke: 1.2pt + rgb("#4d85b8"))
  // 上下须线与端帽（上须约 95，下须约 10）
  draw.line(P(134, 26), P(134, 129), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(120, 26), P(148, 26), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(134, 297), P(134, 380), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(120, 380), P(148, 380), stroke: 1.1pt + rgb("#4d85b8"))
})
