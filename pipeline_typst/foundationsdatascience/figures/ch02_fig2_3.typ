// 图 2.3：球面高斯分布在某方向上的投影长度与 H 比值示意
#set page(width: 12cm, height: 10.11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 616.0
#let PH = 519.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴：竖轴 x1 与水平轴
  draw.line(P(300, 55), P(300, 450), stroke: 1.2pt)
  draw.line(P(60, 290), P(600, 290), stroke: 1.2pt)
  draw.content(P(300, 28), anchor: "center", text(size: 15pt)[$x_1$])

  // 单位圆
  draw.circle(P(300, 290), radius: 175 * u, stroke: 1.3pt)

  // 内部水平线段
  draw.line(P(138, 262), P(455, 262), stroke: 1.2pt)
  draw.content(P(250, 205), anchor: "center", text(size: 17pt)[$A$])

  // 左侧花括号 H
  draw.line(P(112, 118), P(92, 125), P(92, 198), P(70, 204), P(92, 210), P(92, 283), P(112, 290), stroke: 2.0pt)
  draw.content(P(45, 205), anchor: "center", text(size: 17pt)[$H$])

  // 右侧公式 c / sqrt(d-1)
  draw.content(P(545, 215), anchor: "center", text(size: 17pt)[$frac(c, sqrt(d - 1))$])
})
