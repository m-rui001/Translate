// 图 2.26  图像椭圆面积与积分步长的关系（双纵轴折线图）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt)
#let W = 256
#let H = 185
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let green = rgb("#2fa06a")
#let mag = rgb("#c03fa0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(42, 24), P(192, 158), stroke: (paint: black, thickness: 0.5pt), fill: none)
  draw.content(P(118, 6), anchor: "center", text(5.2pt)[像点 椭圆 随 integration 步长 变化])
  // 左纵轴刻度 0..0.35
  for k in range(8) {
    let y = 158 - k * 19.1
    draw.line(P(42, y), P(47, y), stroke: 0.4pt)
    draw.content(P(38, y), anchor: "east", text(4.5pt)[#(k * 0.05)])
  }
  // 右纵轴刻度
  for k in range(6) {
    let y = 158 - k * 26.8
    draw.line(P(192, y), P(187, y), stroke: 0.4pt)
    draw.content(P(196, y), anchor: "west", text(4.5pt)[#(k * 0.0001)])
  }
  // 横轴刻度 0.2..0.4
  for k in range(5) {
    let x = 42 + k * 37.5
    draw.line(P(x, 158), P(x, 153), stroke: 0.4pt)
    draw.content(P(x, 166), anchor: "center", text(4.5pt)[#(0.2 + k * 0.05)])
  }
  draw.content(P(118, 178), anchor: "center", text(5pt)[步长 [cm]])
  draw.content(P(18, 90), anchor: "center", text(5pt, rotate(-90deg)[#h(0.1em) $epsilon_x$ ...]))
  // 图例
  draw.line(P(112, 14), P(122, 14), stroke: (paint: blue, thickness: 0.6pt))
  draw.content(P(124, 14), anchor: "west", text(4pt)[$"K1"$ ...])
  draw.line(P(152, 14), P(162, 14), stroke: (paint: mag, thickness: 0.6pt))
  draw.content(P(164, 14), anchor: "west", text(4pt)[$"K2"$ ...])
  // 蓝色下降直线
  draw.line(P(48, 30), P(180, 140), stroke: (paint: blue, thickness: 0.7pt))
  // 绿色下降直线（与蓝线交于中部）
  draw.line(P(48, 32), P(186, 150), stroke: (paint: green, thickness: 0.7pt))
  // 品红上升直线
  draw.line(P(56, 150), P(168, 40), stroke: (paint: mag, thickness: 0.7pt))
  // 数据点
  for k in range(5) {
    let t = k / 4
    draw.circle(P(48 + t * 132, 30 + t * 110), radius: 0.6 * u, fill: blue, stroke: none)
    draw.circle(P(48 + t * 138, 32 + t * 118), radius: 0.6 * u, fill: green, stroke: none)
    draw.circle(P(56 + t * 112, 150 - t * 110), radius: 0.6 * u, fill: mag, stroke: none)
  }
})
