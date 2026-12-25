// =====================================================================
// 图 8.35 —— 定位形状或颜色不同的点所需认知努力差异（串行搜索 vs 并行操作）
// 原图：figures/8.35.png（743×740 px）
// 上：红色/青色“+”（串行搜索随项目数线性上升）；下：棕色方块/三角（并行搜索）。
// 两幅图均无刻度标签（L 形坐标轴）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.0
#let u = W / 743
#set page(width: W*1cm, height: 740 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D04040")
#let CY = rgb("#20B0C0")
#let BR = rgb("#8B5A2B")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 8.1) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(743, 740), fill: white, stroke: none)
  // 上面板
  draw.line(P(60, 40), P(60, 330), stroke: 1.2pt + K)
  draw.line(P(60, 330), P(700, 330), stroke: 1.2pt + K)
  for i in range(18) {
    let t = 0.05 + 0.9 * i / 17
    let x = 70 + t * 610
    let y1 = 320 - t * 230 - 18 * (rnd(i + 2) - 0.5)
    let y2 = 320 - t * 110 - 14 * (rnd(i + 50) - 0.5)
    draw.line(P(x - 6, y1), P(x + 6, y1), stroke: 1.2pt + RD)
    draw.line(P(x, y1 - 6), P(x, y1 + 6), stroke: 1.2pt + RD)
    draw.line(P(x - 6, y2), P(x + 6, y2), stroke: 1.2pt + CY)
    draw.line(P(x, y2 - 6), P(x, y2 + 6), stroke: 1.2pt + CY)
  }
  // 下面板
  draw.line(P(60, 420), P(60, 710), stroke: 1.2pt + K)
  draw.line(P(60, 710), P(700, 710), stroke: 1.2pt + K)
  for i in range(9) {
    let x = 110 + i * 65
    draw.rect(P(x - 6, 680 - 20 * rnd(i + 4)), P(x + 6, 680 - 20 * rnd(i + 4) + 12), fill: BR, stroke: none)
    draw.line(P(x + 90, 700 - 15 * rnd(i + 30)), P(x + 82, 712 - 15 * rnd(i + 30)), P(x + 98, 712 - 15 * rnd(i + 30)), close: true, fill: BR, stroke: none)
  }
  draw.content(P(380, 730), [目标数量], anchor: "center")
})
