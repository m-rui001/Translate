// 图 2.10  左：二面角分布（初始/优化后）；右：优化移除的四面体示意
#set page(width: 12cm, height: 4.43cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PXW = 820
#let PXH = 303
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 直方图柱高（按正态分布采样示意，x 每 2° 一柱，0–70°）
#let gauss(x, mu, sg) = calc.exp(-((x - mu) * (x - mu)) / (2 * sg * sg))
#let vscale = 60000

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  let x0 = 70
  let y0 = 258
  let x1 = 425
  let ytop = 22
  let sx(d) = x0 + d / 70 * (x1 - x0)
  let sy(v) = y0 - v / 60000 * (y0 - ytop)

  // 坐标轴
  line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.8pt))
  line(P(x0, y0), P(x0, ytop), stroke: (paint: black, thickness: 0.8pt))
  // 刻度
  for d in range(0, 8) {
    let x = sx(d * 10)
    line(P(x, y0), P(x, y0 + 6), stroke: (paint: black, thickness: 0.5pt))
    content(P(x, y0 + 18), text(size: fs(19))[#(d * 10)])
  }
  for (v, lab) in ((0, "0"), (20000, "20,000"), (40000, "40,000"), (60000, "60,000")) {
    let y = sy(v)
    line(P(x0 - 5, y), P(x0, y), stroke: (paint: black, thickness: 0.5pt))
    content(P(x0 - 9, y), anchor: "east", text(size: fs(18))[#lab])
  }

  // 蓝色柱：初始二面角分布（宽峰）
  let bw = (x1 - x0) / 35
  for i in range(35) {
    let d = i * 2 + 1
    let v = vscale * 0.95 * gauss(d, 31, 12)
    let h = y0 - sy(v)
    if h > 0.5 {
      draw.rect(P(sx(i * 2), sy(v)), P(sx(i * 2) + bw, y0), fill: rgb(60, 110, 200).transparentize(35%), stroke: none)
    }
  }
  // 红色柱：优化后分布（高而窄的峰）
  for i in range(35) {
    let d = i * 2 + 1
    let v = vscale * 1.35 * gauss(d, 38, 3.2)
    let h = y0 - sy(v)
    if h > 0.5 {
      draw.rect(P(sx(i * 2), sy(v)), P(sx(i * 2) + bw, y0), fill: rgb(220, 60, 50).transparentize(25%), stroke: none)
    }
  }
  content(P(250, 288), text(size: fs(24))[二面角])

  // 右侧：蓝色四面体网格团块（示意）
  let blobs = ((500, 150, 42), (560, 165, 46), (530, 205, 44), (585, 205, 38), (620, 170, 34),
               (540, 125, 30), (475, 195, 32), (625, 215, 28), (600, 240, 30), (490, 235, 28),
               (555, 240, 32), (650, 190, 22), (460, 150, 24), (640, 140, 22), (520, 90, 22))
  for (cx, cy, r) in blobs {
    // 阴影
    draw.circle(P(cx + 4, cy + 6), radius: r * u * 0.95, fill: rgb(70, 100, 160), stroke: none)
    draw.circle(P(cx, cy), radius: r * u * 0.95, fill: rgb(95, 135, 205), stroke: (paint: rgb(55, 85, 145), thickness: 0.6pt))
    // 四面体边线
    for k in range(3) {
      let a = k * 120deg + 20deg
      draw.line(P(cx + r * 0.5 * calc.cos(a), cy + r * 0.5 * calc.sin(a)),
                P(cx - r * 0.5 * calc.cos(a), cy - r * 0.5 * calc.sin(a)),
                stroke: (paint: rgb(45, 70, 125), thickness: 0.45pt))
    }
  }
})
