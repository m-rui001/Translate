// =====================================================================
// 图 16.4  列车运行图（Mileage vs Simulation Duration）：红/蓝多趟列车轨迹
// 原图：fig_16_4.png（790×497 px）。纵轴 Mileage [km] 0–9，横轴
// 01:00:00–01:03:00；红/蓝折线为不同方向列车（Freight T–Columbus Ave 等）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 790
#let H = 497
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let red = rgb("#e22a2a")
#let blue = rgb("#2a4ae2")

// 时间轴：分钟 0..3（对应 01:00:00–01:03:00），像素 x 46..754；里程 0..9 → y 452..14
#let X(m) = 46 + m / 3 * 708
#let Y(km) = 452 - km / 9 * 438

#canvas({
  draw.rect(P(0, 0), P(790, 497), fill: white, stroke: none)
  // 网格
  for m in (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    draw.line(P(X(m), Y(0)), P(X(m), Y(9)), stroke: (paint: luma(150), thickness: 0.4pt, dash: "dotted"))
  }
  for km in range(10) {
    draw.line(P(X(0), Y(km)), P(X(3), Y(km)), stroke: 0.4pt + luma(210))
    draw.content(P(X(0) - 12, Y(km)), text(size: 8pt)[#km], anchor: "east")
  }
  // 多趟列车轨迹（时间分钟, 里程 km）——按原图红色/蓝色多段折线近似
  let red-lines = (
    ((0, 4.15), (0.5, 3.2), (1.0, 2.35), (1.5, 1.65), (1.75, 1.55), (2.0, 1.7), (2.5, 1.62), (3.0, 1.1)),
    ((0, 7.25), (0.5, 7.1), (1.0, 6.4), (1.5, 5.6), (2.0, 4.7), (2.5, 3.9), (3.0, 3.0)),
    ((0, 0.9), (0.25, 0.65), (0.5, 0.65), (0.9, 0.7), (1.0, 0.65), (1.3, 0.62), (1.6, 0.3), (1.75, -0.0)),
    ((0.75, 9.3), (1.0, 9.1), (1.3, 8.6), (1.5, 8.0), (1.75, 7.75), (2.0, 7.85), (2.5, 7.9), (3.0, 7.35)),
  )
  for ll in red-lines {
    let pts = ll.map(p => P(X(p.at(0)), Y(p.at(1))))
    draw.line(..pts, stroke: 1.2pt + red)
  }
  let blue-lines = (
    ((0, 5.75), (0.5, 6.35), (1.0, 7.05), (1.5, 7.1), (1.9, 7.55), (2.2, 7.85), (2.5, 8.0), (3.0, 8.05)),
    ((0, 1.8), (0.5, 2.45), (1.0, 3.05), (1.5, 3.6), (2.0, 4.45), (2.5, 5.15), (3.0, 5.75)),
    ((0, -0.6), (0.25, -0.05), (0.5, 0.45), (1.0, 0.65), (1.4, 0.75), (1.7, 1.35), (2.0, 1.6), (2.5, 1.65), (3.0, 1.8)),
  )
  for ll in blue-lines {
    let pts = ll.map(p => P(X(p.at(0)), Y(p.at(1))))
    draw.line(..pts, stroke: 1.2pt + blue)
  }
  // 坐标轴
  draw.line(P(X(0), Y(0)), P(X(0), Y(9)), stroke: 0.8pt + black)
  draw.line(P(X(0), Y(0)), P(X(3), Y(0)), stroke: 0.8pt + black)
  for (m, t) in ((0, [01:00:00]), (0.5, [01:00:30]), (1.0, [01:01:00]), (1.5, [01:01:30]), (2.0, [01:02:00]), (2.5, [01:02:30]), (3.0, [01:03:00])) {
    draw.line(P(X(m), Y(0)), P(X(m), Y(0) + 6 * u), stroke: 0.6pt + black)
    draw.content(P(X(m), Y(0) + 14 * u), text(size: 8pt)[#t], anchor: "center")
  }
  draw.content(P(18, (Y(0) + Y(9)) / 2), text(size: 9pt)[#rotate(-90deg)[Mileage \[km\]]], anchor: "center")
  draw.content(P(X(1.5), 478), text(size: 9pt)[Simulation Duration [hh:mm:ss]], anchor: "center")
  // 右缘站名
  draw.content(P(X(3) + 8, Y(9.0)), text(size: 7pt)[货运航站楼], anchor: "west")
  draw.content(P(X(3) + 8, Y(8.0)), text(size: 7pt)[国际航站楼], anchor: "west")
  draw.content(P(X(3) + 8, Y(7.3)), text(size: 7pt)[国内航站楼], anchor: "west")
  draw.content(P(X(3) + 8, Y(1.7)), text(size: 7pt)[北广场], anchor: "west")
  draw.content(P(X(3) + 8, Y(1.0)), text(size: 7pt)[公园街], anchor: "west")
  draw.content(P(X(3) + 8, Y(0.0)), text(size: 7pt)[哥伦布大道], anchor: "west")
  // 图例
  draw.line(P(30, 489), P(60, 489), stroke: 1.4pt + red)
  draw.content(P(64, 489), text(size: 7pt)[货运航站楼－哥伦布大道], anchor: "west")
  draw.line(P(220, 489), P(250, 489), stroke: 1.4pt + blue)
  draw.content(P(254, 489), text(size: 7pt)[哥伦布大道－货运航站楼], anchor: "west")
})
