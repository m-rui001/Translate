// 图 7.1 某种事件/计数随分箱递增的直方图（约 30 个蓝色柱）
#set page(width: 8.5cm, height: 12.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 460
#let H = 669
#let u = 8.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let blue = rgb("#1f3fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 20
  let x1 = 455
  let y0 = 8
  let y1 = 615
  // 网格
  for i in range(0, 6) {
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x1, y0 + i / 5 * (y1 - y0)), stroke: 0.5pt + gl)
  }
  for i in range(0, 6) {
    draw.line(P(x0 + i / 5 * (x1 - x0), y0), P(x0 + i / 5 * (x1 - x0), y1), stroke: 0.5pt + gl)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.9pt + ink)
  // 底部刻度
  for i in range(0, 6) {
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 9), stroke: 0.8pt + ink)
    draw.line(P(x, y0), P(x, y0 + 9), stroke: 0.8pt + ink)
  }
  // 约 30 根柱子，高度呈指数增长
  let n = 30
  let bw = (x1 - x0) / n * 0.82
  for i in range(n) {
    let t = i / (n - 1)
    let h = (y1 - y0) * calc.pow(t, 2.6) * 0.98 + 1
    if i < 2 { h = 1 }
    let x = x0 + i * (x1 - x0) / n + (x1 - x0) / n * 0.09
    draw.rect(P(x, y1 - h), P(x + bw, y1), fill: blue, stroke: 0.5pt + luma(150))
  }
})
