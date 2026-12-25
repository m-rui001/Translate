// 图 1.13：两幅线性拟合对比（左：分散数据与拟合直线；右：同一 x 处重复数据与拟合直线）
#set page(width: 14cm, height: 3.6cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 880
#let H = 227
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#3a5a7a")

// 菱形数据点
#let diamond(x, y) = {
  let s = 6.5 * u
  let (px, py) = P(x, y)
  draw.line((px, py - s), (px + s, py), (px, py + s), (px - s, py), close: true, fill: blue, stroke: 1pt + luma(50))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左面板 =====
  draw.rect(P(0, 2), P(432, 224), stroke: 1.6pt + luma(90))
  draw.line(P(48, 165), P(418, 165), stroke: 1.6pt + ink)
  draw.line(P(48, 165), P(48, 10), stroke: 1.6pt + ink)
  for k in range(0, 9) {
    let x = 48 + k * 44
    draw.line(P(x, 165), P(x, 173), stroke: 1.2pt + ink)
    draw.content(P(x, 195), anchor: "center", text(size: 13pt, fill: ink)[#(k * 2)])
  }
  for k in range(0, 6) {
    let y = 165 - k * 30
    draw.line(P(40, y), P(48, y), stroke: 1.2pt + ink)
    draw.content(P(34, y), anchor: "east", text(size: 13pt, fill: ink)[#(k * 2)])
  }
  // 拟合直线
  draw.line(P(136, 118), P(356, 15), stroke: 1.8pt + ink)
  // 数据点
  for (x, v) in ((4, 5.3), (5, 5.5), (6, 6.0), (7, 6.4), (8, 6.8), (9, 7.0), (10, 7.5), (11, 7.8), (12, 8.0), (13, 8.3), (14, 8.5)) {
    diamond(48 + x * 22, 165 - v * 15)
  }

  // ===== 右面板 =====
  draw.rect(P(470, 2), P(878, 224), stroke: 1.6pt + luma(90))
  draw.line(P(520, 165), P(860, 165), stroke: 1.6pt + ink)
  draw.line(P(520, 165), P(520, 10), stroke: 1.6pt + ink)
  for k in range(0, 11) {
    let x = 520 + k * 32
    draw.line(P(x, 165), P(x, 173), stroke: 1.2pt + ink)
    draw.content(P(x, 195), anchor: "center", text(size: 13pt, fill: ink)[#(k * 2)])
  }
  for k in range(0, 6) {
    let y = 165 - k * 30
    draw.line(P(512, y), P(520, y), stroke: 1.2pt + ink)
    draw.content(P(506, y), anchor: "east", text(size: 13pt, fill: ink)[#(k * 2)])
  }
  // 拟合直线
  draw.line(P(648, 130), P(780, 5), stroke: 1.8pt + ink)
  // 同一 x=8 处的重复数据
  for v in (5.4, 5.8, 6.4, 7.0, 7.6, 8.0, 8.4, 8.8) {
    diamond(520 + 8 * 16.5, 165 - v * 15)
  }
})
