// =====================================================================
// 图 7.2 —— 非交错网格与交错网格（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig7.2.png（807×474 px）
//
// 上：非交错网格（Unstaggered），u 与 h 都位于同一组格点 j 上；
// 下：交错网格（Staggered），u 位于整数点，h 位于半整数点（交替排列）。
// 蓝色为速度 u，红色为高度 h，黑色为坐标轴与格点刻度。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 807
#let H = 474
#let u = 12.5 / W
#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上：非交错网格 =================
  let xs1 = (70, 180, 290, 400, 510, 620, 730)
  draw.line(P(20, 128), P(790, 128), stroke: 1.3pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.content(P(790, 148), text(size: 12pt)[$x$])
  draw.content(P(55, 38), text(size: 11pt)[非交错], anchor: "west")
  for (i, x) in xs1.enumerate() {
    draw.line(P(x, 120), P(x, 136), stroke: 1.4pt + c-ink)
    let k = i - 3
    let sub = if k == 0 { "j" } else if k > 0 { "j+" + str(k) } else { "j-" + str(-k) }
    draw.content(P(x, 88), text(size: 12pt, fill: c-blue)[$u_(#sub)$])
    draw.content(P(x, 175), text(size: 12pt, fill: c-red)[$h_(#sub)$])
  }
  // Δx 虚线双向箭头
  draw.line(P(400, 52), P(510, 52), stroke: (paint: c-ink, thickness: 1pt, dash: (array: (4pt, 3pt))),
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(455, 24), text(size: 12pt)[$Delta x$])

  // ================= 下：交错网格 =================
  let xu = (70, 255, 460, 660)
  let xh = (165, 355, 560)
  draw.line(P(20, 330), P(790, 330), stroke: 1.3pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.content(P(790, 350), text(size: 12pt)[$x$])
  draw.content(P(55, 415), text(size: 11pt)[交错], anchor: "west")
  for (i, x) in xu.enumerate() {
    let sub = if i == 0 { "j-2" } else if i == 1 { "j-1" } else if i == 2 { "j" } else { "j+1" }
    draw.line(P(x, 322), P(x, 338), stroke: 1.4pt + c-blue)
    draw.content(P(x, 290), text(size: 12pt, fill: c-blue)[$u_(#sub)$])
  }
  for (i, x) in xh.enumerate() {
    let sub = if i == 0 { "j-1" } else if i == 1 { "j" } else { "j+1" }
    draw.line(P(x, 322), P(x, 338), stroke: 1.4pt + c-red)
    draw.content(P(x, 378), text(size: 12pt, fill: c-red)[$h_(#sub)$])
  }
  draw.line(P(400, 410), P(595, 410), stroke: (paint: c-ink, thickness: 1pt, dash: (array: (4pt, 3pt))),
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(495, 445), text(size: 12pt)[$Delta x$])
})
