// 图 12.11　核密度估计 KDE（曲线）与直方图比较
// 横轴为 NDVI 值，纵轴为频数；绿色柱为直方图，蓝色曲线为 KDE；三角形标出极大值，圆点标出极小值。
#set page(width: 15cm, height: 15cm * 507 / 684, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 684
#let H = 507
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 68
  let x1 = 668
  let y0 = 72
  let y1 = 448
  let Y(v) = y1 - v / 200000 * (y1 - y0)
  let X(v) = x0 + (v + 1.0) / 2.0 * (x1 - x0)

  // 网格与刻度
  for k in range(0, 9) {
    let v = k * 25000 * 2
    let yy = Y(k * 25000)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(200))
    draw.content(P(x0 - 8, yy), anchor: "east", text(size: 7.0pt, fill: luma(20))[#(k * 25000)])
  }
  for k in range(0, 9) {
    let v = -1.0 + k * 0.25
    let xx = X(v)
    draw.line(P(xx, y0), P(xx, y1), stroke: 0.4pt + luma(210))
    draw.content(P(xx, y1 + 14), text(size: 6.8pt, fill: luma(20))[#(v)])
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.8pt + luma(40))
  draw.content(P((x0 + x1) / 2, 24), text(size: 10.5pt, fill: luma(15))[Density Estimation vs. Histogram])

  // 直方图：集中在 [-0.35,0.75] 的 NDVI 植被分布（双峰，主峰约 0.05，次峰约 0.28）
  let nb = 90
  for i in range(nb) {
    let v = -0.42 + i * (1.22 / nb)
    let a = if v < 0.06 { 198000 * calc.exp(-calc.pow((v + 0.02) / 0.055, 2)) } else { 0 }
    let b = if v > 0.05 { 52000 * calc.exp(-calc.pow((v - 0.28) / 0.14, 2)) } else { 0 }
    let h = a + b
    if h > 500 {
      draw.rect(P(X(v), Y(h)), P(X(v + 1.22 / nb), y1), fill: rgb("#c7c400"), stroke: none)
    }
  }
  // 蓝色 KDE 曲线（与直方图包络一致的双峰平滑曲线）
  let pts = ()
  for i in range(0, 121) {
    let v = -0.45 + i * (1.25 / 120)
    let peak1 = 196000 * calc.exp(-calc.pow((v + 0.017) / 0.060, 2))
    let peak2 = 53500 * calc.exp(-calc.pow((v - 0.28) / 0.150, 2))
    pts.push((X(v), Y(peak1 + peak2)))
  }
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: 1.5pt + rgb("#2b6f9e"))
  }
  // 极大值（三角）与极小值（圆点）
  let tri(x, y) = draw.line(P(x, y - 11), P(x + 10, y + 8), P(x - 10, y + 8), close: true, fill: luma(10), stroke: none)
  tri(X(-0.017), Y(196000))
  tri(X(0.28), Y(53500))
  draw.circle(P(X(0.06), Y(39500)), radius: 9.5 * u, fill: luma(10), stroke: none)
})
