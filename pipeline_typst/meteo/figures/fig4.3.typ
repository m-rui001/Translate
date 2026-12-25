// =====================================================================
// 图 4.3 —— 时间和空间均为中心格式时的 CFL 稳定性判据（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig4.3.png（1065×1048 px）
//
// 绿色区域：稳定区（0 < Δx/Δt，即 |c| ≤ Δx/Δt）；
// 红色区域：不稳定区（c > Δx/Δt）；分界线为对角线 c = Δx/Δt。
// 图内同时标出时间层 n-1、n、n+1 与格点 j-1、j、j+1，以及 Δt、Δx。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1065
#let H = 1048
#let u = 13.2 / W
#set page(width: 13.2cm + 1pt, height: H * u * 1cm + 1pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-green = rgb("#2ca05a")
#let c-red = rgb("#e63b35")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 稳定区（绿）与不稳定区（红） ----
  draw.line(P(130, 150), P(900, 150), P(900, 895), fill: c-green, stroke: none, close: true)
  // 红色：对角线以下右下三角形
  draw.line(P(130, 895), P(900, 150), P(900, 895), fill: c-red, stroke: none, close: true)

  // ---- 网格线（黑） ----
  for i in range(0, 7) {
    let x = 130 + 770 * i / 6
    draw.line(P(x, 150), P(x, 895), stroke: 1.4pt + c-ink)
  }
  for i in range(0, 7) {
    let y = 150 + 745 * i / 6
    draw.line(P(130, y), P(900, y), stroke: 1.4pt + c-ink)
  }
  // 对角线（c = Δx/Δt）
  draw.line(P(130, 895), P(900, 150), stroke: 1.6pt + c-ink)

  // ---- 坐标轴 ----
  draw.line(P(130, 900), P(130, 25), stroke: 3pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 2)))
  draw.line(P(128, 895), P(1000, 895), stroke: 3pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 2)))
  draw.content(P(80, 55), text(size: 18pt, fill: c-blue)[$t$])
  draw.content(P(975, 960), text(size: 18pt, fill: c-blue)[$x$])

  // ---- 时间层标注 ----
  draw.content(P(75, 440), text(size: 18pt, fill: c-blue)[$n + 1$])
  draw.content(P(75, 565), text(size: 18pt, fill: c-blue)[$n$])
  draw.content(P(80, 690), text(size: 18pt, fill: c-blue)[$n - 1$])

  // ---- Δt、Δx ----
  draw.line(P(98, 738), P(98, 852), stroke: 2.4pt + c-blue,
    mark: (start: (symbol: ">", fill: c-blue, scale: 1.8), end: (symbol: ">", fill: c-blue, scale: 1.8)))
  draw.content(P(62, 812), text(size: 17pt, fill: c-blue)[$Delta t$])
  draw.line(P(132, 930), P(262, 930), stroke: 2.4pt + c-blue,
    mark: (start: (symbol: ">", fill: c-blue, scale: 1.8), end: (symbol: ">", fill: c-blue, scale: 1.8)))
  draw.content(P(196, 972), text(size: 17pt, fill: c-blue)[$Delta x$])

  // ---- 格点标注 ----
  draw.content(P(380, 950), text(size: 17pt, fill: c-blue)[$j - 1$])
  draw.content(P(500, 950), text(size: 17pt, fill: c-blue)[$j$])
  draw.content(P(640, 950), text(size: 17pt, fill: c-blue)[$j + 1$])

  // ---- 区域文字 ----
  draw.content(P(320, 290), text(size: 20pt, fill: c-blue)[稳定])
  draw.content(P(285, 410), text(size: 17pt, fill: c-blue)[$0 < Delta x \/ Delta t$])
  draw.content(P(565, 690), text(size: 17pt, fill: c-blue)[$c > Delta x \/ Delta t$])
  draw.content(P(545, 805), text(size: 20pt, fill: c-blue)[不稳定])
})
