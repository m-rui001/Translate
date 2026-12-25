// 图 8.17：网格上从起点到目标点的路径搜索与探测方向
#set page(width: 16cm, height: 12.59cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1539.0
#let PH = 1211.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 网格 47 列 × 45 行
  let gx0 = 22
  let gy0 = 22
  let cell = 25
  for i in range(48) {
    draw.line(P(gx0 + i * cell, gy0), P(gx0 + i * cell, gy0 + 46 * cell), stroke: 0.5pt)
  }
  for j in range(47) {
    draw.line(P(gx0, gy0 + j * cell), P(gx0 + 47 * cell, gy0 + j * cell), stroke: 0.5pt)
  }

  // 实线路径（粗黑）
  draw.line(
    P(330, 1040), P(250, 1040), P(250, 700), P(560, 700), P(560, 570), P(605, 570),
    stroke: 3.2pt,
  )

  // 虚线搜索方向（带箭头）
  let d = (paint: black, thickness: 2.2pt, dash: "dashed")
  draw.line(P(560, 700), P(390, 240), stroke: d, mark: (end: "stealth", fill: black, scale: 1.2))
  draw.line(P(560, 700), P(150, 380), stroke: d, mark: (end: "stealth", fill: black, scale: 1.2))
  draw.line(P(605, 570), P(850, 660), stroke: d, mark: (end: "stealth", fill: black, scale: 1.2))
  draw.line(P(605, 570), P(815, 885), stroke: d, mark: (end: "stealth", fill: black, scale: 1.2))
  draw.line(P(560, 700), P(565, 1090), stroke: d, mark: (end: "stealth", fill: black, scale: 1.2))

  // 目标点圆圈与文字
  draw.circle(P(1070, 110), radius: 45 * u, stroke: 2.0pt)
  draw.line(P(1235, 110), P(1110, 110), stroke: 2.2pt, mark: (end: "stealth", fill: black, scale: 1.0))
  draw.content(P(1250, 110), anchor: "west", text(size: 14pt)[目标])
})
