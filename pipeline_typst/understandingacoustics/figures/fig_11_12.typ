// 图 11.12 声速连续变化的圆形区域中的声线弯曲：不同高度水平入射声线沿梯度偏折
#set page(width: 10.9cm, height: 11.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 594
#let u = 10.9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 彩虹色阶（上紫下红）
#let cols = (rgb("#6a2a9a"), rgb("#2a4fbf"), rgb("#2a8fc4"), rgb("#2aa86a"), rgb("#8fb02a"), rgb("#e0b820"), rgb("#e08020"), rgb("#d84020"), rgb("#b01a1a"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 大圆
  draw.circle(P(270, 322), radius: 267 * u, stroke: 1.5pt + ink)
  // 竖直弦与斜线
  draw.line(P(267, 8), P(267, 465), stroke: 1.5pt + ink)
  draw.line(P(267, 465), P(432, 28), stroke: 1.5pt + ink)
  // 9 条彩色水平虚线箭头（从上到下）
  for k in range(9) {
    let y = 36 + k * 43
    // 斜线 x 位置：x = 267 + (465 - y) * 165 / 437
    let xr = 267 + (465 - y) * 165 / 437 - 8
    draw.line(P(270, y), P(xr, y), stroke: 1.2pt + cols.at(k), dash: "dashed", mark: (end: "stealth", fill: cols.at(k), scale: 0.7))
  }
})
