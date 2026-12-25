// 原图 p341_0_x1153.png：单组箱线图（纵轴 0–100）
// 坐标沿用原图像素（左上原点、y 向下），通过 u 换算成厘米。
#set page(width: 5.2cm, height: 5.2 * 481 / 237 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, fill: luma(45))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 237
#let H = 481
#let u = 5.2 / W
#let P(x, y) = (x * u, -y * u)

// 原图几何量测：纵轴 0 在 y=473，100 在 y=5
#let y0 = 473.0
#let ytop = 5.0
#let vy(v) = y0 - v * (y0 - ytop) / 100

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线 + 左侧纵轴刻度 0–100
  for v in range(0, 101, step: 10) {
    let y = vy(v)
    draw.line(P(37, y), P(236, y), stroke: 0.5pt + luma(228))
    draw.content(P(28, y), text(size: 8.6pt, fill: luma(40), str(v)), anchor: "east")
  }

  // 箱体：x 93–207，四分位约为 75 与 60
  draw.rect(P(93, 122), P(207, 193), fill: rgb("#6098cb"), stroke: 1pt + rgb("#4a82b4"))
  // 中位数线（约 70）
  draw.line(P(93, 146), P(207, 146), stroke: 1.2pt + rgb("#4d85b8"))
  // 上下须线与端帽（上须 ~97，下须 ~45）
  draw.line(P(150, 17), P(150, 122), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(133, 17), P(167, 17), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(150, 193), P(150, 263), stroke: 1.1pt + rgb("#4d85b8"))
  draw.line(P(133, 263), P(167, 263), stroke: 1.1pt + rgb("#4d85b8"))
  // 离群点（约 30、27.5）
  draw.circle(P(150, 333), radius: 4 * u, fill: rgb("#6098cb"), stroke: none)
  draw.circle(P(150, 345), radius: 4 * u, fill: rgb("#6098cb"), stroke: none)
})
