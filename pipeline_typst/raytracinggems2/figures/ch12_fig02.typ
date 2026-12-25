// ============================================================
// 图 12-2：相机快门、时间线（1012–1014）与各物体采样时刻
// 五行：Object A（整帧）、Object B（1/2 帧）、Object C（1/3 帧）、
// 所有物体采样并集、顶层 BVH 采样。坐标沿用原图 849×686 像素。
// ============================================================
#set page(width: 849pt, height: 686pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 16pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let orange = rgb(230, 125, 30)
#let green = rgb(130, 170, 50)
#let blue = rgb(30, 100, 180)
#let slate = rgb(95, 130, 110)
#let red = rgb(205, 30, 50)

// 画一条带端点虚线与采样点的水平时间行
#let timeline-row(y, x0, x1, col, dots, dash: "dashed") = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: col, thickness: 1.6pt, dash: (3pt, 2pt)))
  draw.line(P(x0 + 30, y), P(x1 - 30, y), stroke: 1.8pt + col)
  for dx in dots {
    draw.circle(P(dx, y), radius: 5.2, fill: col, stroke: none)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 686), fill: white, stroke: none)

  // 相机快门
  draw.content(P(25, 24), anchor: "west", text(size: 17pt)[相机快门])
  draw.line(P(392, 34), P(826, 34), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 2pt)))
  draw.line(P(392, 22), P(392, 42), stroke: 1.8pt + black)
  draw.line(P(826, 22), P(826, 42), stroke: 1.8pt + black)

  // 时间线
  draw.content(P(25, 78), anchor: "west", text(size: 17pt)[时间线])
  draw.content(P(120, 78), anchor: "west", text(size: 17pt)[1012])
  draw.content(P(392, 78), anchor: "west", text(size: 17pt)[1013])
  draw.content(P(662, 78), anchor: "west", text(size: 17pt)[1014])
  draw.line(P(28, 108), P(820, 108), stroke: (paint: rgb(30, 110, 60), thickness: 1.8pt, dash: (4pt, 2pt)))
  for x in (34, 130, 365, 446, 655, 760) {
    draw.line(P(x, 98), P(x, 120), stroke: 1.6pt + rgb(30, 110, 60))
  }

  // Object A（整帧）
  draw.content(P(25, 154), anchor: "west", text(size: 17pt)[物体 A（按整帧采样）])
  timeline-row(190, 86, 812, orange, (130, 365, 655))

  // Object B（1/2 帧）
  draw.content(P(25, 228), anchor: "west", text(size: 17pt)[Object B (sampled on #text(fill: green)[$1/2$] frames)])
  timeline-row(270, 86, 812, green, (130, 365, 446, 545, 655, 760))

  // Object C（1/3 帧）
  draw.content(P(25, 306), anchor: "west", text(size: 17pt)[Object C (sampled on #text(fill: blue)[$1/3$] frames)])
  timeline-row(348, 86, 812, blue, (130, 270, 365, 446, 545, 655, 760))

  // 所有物体采样并集
  draw.content(P(25, 414), anchor: "west", text(size: 17pt)[所有物体样本的并集])
  timeline-row(456, 126, 790, slate, (130, 190, 270, 365, 446, 545, 655, 760), dash: "solid")

  // 顶层 BVH 采样
  draw.content(P(25, 494), anchor: "west", text(size: 17pt)[顶层 BVH 的样本])
  timeline-row(536, 330, 700, red, (365, 446, 545, 655, 760), dash: "solid")

  draw.line(P(14, 664), P(836, 664), stroke: 4pt + rgb(0, 71, 49))
})
