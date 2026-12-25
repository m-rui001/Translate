// 图 12.12　K-means 找到的聚类质心（黑色实线）与聚类下界（虚线）
// 蓝色 NDVI 直方图上叠加三条竖直线：两条质心（实线）与两条聚类下界（虚线）。
#set page(width: 15cm, height: 15cm * 369 / 528, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 528
#let H = 369
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 45
  let x1 = 508
  let y0 = 45
  let y1 = 315
  let Y(v) = y1 - v / 210000 * (y1 - y0)
  let X(v) = x0 + (v + 1.0) / 2.0 * (x1 - x0)

  // 网格
  for k in range(0, 9) {
    let yy = Y(k * 25000)
    if k <= 8 { draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(200)) }
    draw.content(P(x0 - 5, yy), anchor: "east", text(size: 6.2pt, fill: luma(25))[#(k * 25000)])
  }
  for k in range(0, 9) {
    let v = -1.0 + k * 0.25
    let xx = X(v)
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.4pt + luma(215))
    draw.content(P(xx, y1 + 12), text(size: 6.0pt, fill: luma(25))[#(v)])
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.7pt + luma(40))

  // 蓝色直方图（与图 12.11 类似的 NDVI 分布）
  let nb = 80
  for i in range(nb) {
    let v = -0.45 + i * (1.2 / nb)
    let h = 205000 * calc.exp(-calc.pow((v + 0.02) / 0.06, 2)) + 52000 * calc.exp(-calc.pow((v - 0.28) / 0.14, 2))
    let jitter = 1.0 + 0.12 * calc.sin(i * 3.1)
    h = h * jitter
    if h > 600 {
      draw.rect(P(X(v), Y(h)), P(X(v + 1.2 / nb), y1), fill: rgb("#2b6f9e"), stroke: none)
    }
  }
  // 聚类下界（虚线）与质心（实线）
  draw.line(P(X(0.035), y0), P(X(0.035), y1), stroke: 1.0pt + luma(15), dash: (3pt, 2pt))
  draw.line(P(X(0.145), y0), P(X(0.145), y1), stroke: 1.0pt + luma(15), dash: (3pt, 2pt))
  draw.line(P(X(0.03), y0), P(X(0.03), y1), stroke: 1.0pt + luma(15))
  draw.line(P(X(0.30), y0), P(X(0.30), y1), stroke: 1.0pt + luma(15))

  // 图例（右上角）
  draw.rect(P(360, 55), P(495, 100), fill: white, stroke: 0.5pt + luma(190))
  draw.line(P(372, 70), P(402, 70), stroke: 1.0pt + luma(15))
  draw.content(P(408, 70), anchor: "west", text(size: 6.2pt, fill: luma(20))[centroids])
  draw.line(P(372, 88), P(402, 88), stroke: 1.0pt + luma(15), dash: (3pt, 2pt))
  draw.content(P(408, 88), anchor: "west", text(size: 6.2pt, fill: luma(20))[cl. lower limit])
})
