// 图 1.12：两幅分布曲线对比（左：带方点数据与虚线钟形拟合；右：窄峰分布）
#set page(width: 14cm, height: 5.68cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 880
#let H = 357
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左面板 =====
  draw.rect(P(14, 12), P(432, 344), stroke: 1.8pt + luma(40))
  // 坐标轴
  draw.line(P(52, 310), P(418, 310), stroke: 1.6pt + ink)
  draw.line(P(52, 310), P(52, 20), stroke: 1.6pt + ink)
  // x 轴刻度 0..8
  for k in range(0, 9) {
    let x = 52 + k * 44
    draw.line(P(x, 310), P(x, 318), stroke: 1.2pt + ink)
    draw.content(P(x, 334), anchor: "center", text(size: 12pt, fill: ink)[#k])
  }
  // y 轴 0.00..0.30
  for k in range(0, 7) {
    let v = k * 0.05
    let y = 310 - k * 44
    draw.line(P(42, y), P(52, y), stroke: 1.2pt + ink)
    draw.content(P(36, y), anchor: "east", text(size: 12pt, fill: ink)[#(if k == 0 { "0.00" } else { str(calc.round(v, digits: 2)) })])
  }
  // 虚线钟形曲线
  let bell = range(0, 201).map(i => {
    let k = i / 200 * 8
    let x = 52 + k * 44
    let y = 310 - 205 * calc.exp(-0.5 * calc.pow((k - 4) / 1.55, 2))
    P(x, y)
  })
  draw.line(..bell, stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 4pt)))
  // 数据方点
  for (k, v) in ((0, 0.002), (1, 0.030), (2, 0.105), (3, 0.222), (4, 0.278), (5, 0.222), (6, 0.105), (7, 0.030), (8, 0.002)) {
    let x = 52 + k * 44
    let y = 310 - v / 0.30 * 264
    draw.rect(P(x - 6, y - 6), P(x + 6, y + 6), fill: ink, stroke: 1.6pt + rgb("#c03030"))
  }

  // ===== 右面板 =====
  draw.rect(P(470, 12), P(868, 344), stroke: 1.8pt + luma(40))
  draw.line(P(512, 302), P(850, 302), stroke: 1.6pt + ink)
  draw.line(P(512, 302), P(512, 20), stroke: 1.6pt + ink)
  // x 轴刻度 1..141
  for k in range(0, 8) {
    let xv = 1 + k * 20
    let x = 512 + k * 48
    draw.line(P(x, 302), P(x, 310), stroke: 1.2pt + ink)
    draw.content(P(x, 328), anchor: "center", text(size: 12pt, fill: ink)[#xv])
  }
  // y 轴刻度 0.00..0.07
  for k in range(0, 8) {
    let y = 302 - k * 37
    draw.line(P(502, y), P(512, y), stroke: 1.2pt + ink)
    draw.content(P(496, y), anchor: "east", text(size: 12pt, fill: ink)[#(if k == 0 { "0.00" } else { "0.0" + str(k) })])
  }
  // 窄峰曲线（以 x=71 为中心，标准差约 5）
  let peak = range(0, 281).map(i => {
    let xv = 1 + i * 0.5
    let x = 512 + (xv - 1) / 140 * 336
    let y = 302 - 0.068 * calc.exp(-0.5 * calc.pow((xv - 71) / 5.5, 2)) / 0.07 * 264
    P(x, y)
  })
  draw.line(..peak, stroke: 2.2pt + ink)
})
