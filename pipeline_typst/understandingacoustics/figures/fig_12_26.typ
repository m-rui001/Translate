// 图 12.26 离散线列阵远场几何：阵元间距 d、到观测点的 r1..rN 与程差 Δ、(N−1)Δ
#set page(width: 10.8cm, height: 10.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 541
#let u = 10.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2c3fa8")
#let red = rgb("#b02a2a")
#let green = rgb("#2c7a3c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 竖直线列
  draw.line(P(88, 5), P(88, 510), stroke: 1.4pt + ink)
  // 水平轴
  draw.line(P(5, 438), P(535, 438), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  // 5 个阵元
  let ys = (182, 226, 270, 314, 358)
  for (i, y) in ys.enumerate() {
    draw.circle(P(88, y), radius: 8 * u, fill: ink, stroke: none)
    draw.content(P(70, y), anchor: "east", text(size: 11pt)[#(i + 1)])
  }
  // 第一条阵元到观测方向的角度 θ（用线列上端 vs 水平）
  // 五条射线：指向右上方，互相平行，斜率约 -0.42
  for (i, y) in ys.enumerate() {
    let endx = 448
    let endy = y - 152
    draw.line(P(88, y), P(endx, endy), stroke: 1.4pt + ink)
    draw.content(P(endx + 14, endy - 4), anchor: "west", text(size: 11pt)[$r_#(i + 1)$])
  }
  // θ 弧（第一阵元处）
  let a1 = ()
  for k in range(13) {
    let a = -23deg + k * (23deg / 12)
    a1.push(P(88 + 105 * calc.cos(a), 182 - 105 * calc.sin(a)))
  }
  draw.line(..a1, stroke: 1.2pt + red)
  draw.content(P(205, 175), anchor: "center", text(size: 11pt, fill: red)[$theta$])
  // 间距 d 标注（左侧绿色）
  draw.line(P(62, 152), P(62, 176), stroke: 1pt + green, mark: (end: "stealth", fill: green, scale: 0.65))
  draw.line(P(62, 190), P(62, 218), stroke: 1pt + green, mark: (end: "stealth", fill: green, scale: 0.65))
  draw.content(P(40, 186), anchor: "center", text(size: 11pt, fill: green)[d])
  draw.line(P(30, 186), P(78, 186), stroke: 0.8pt + green)
  // 蓝色虚线：从阵元 1 到相邻声线的波前垂线（程差 Δ）
  draw.line(P(88, 182), P(165, 251), stroke: 1pt + blue, dash: "dashed")
  draw.line(P(88, 182), P(128, 260), stroke: 1pt + blue, dash: "dashed")
  draw.content(P(128, 250), anchor: "east", text(size: 11pt, fill: blue)[$Delta$])
  // 阵元 5 处 (N−1)Δ 标注
  draw.line(P(75, 395), P(160, 360), stroke: 1pt + blue, dash: "dashed")
  draw.line(P(160, 360), P(240, 438), stroke: 1pt + blue, dash: "dashed")
  draw.line(P(222, 455), P(248, 450), stroke: 1pt + blue)
  draw.content(P(215, 478), anchor: "center", text(size: 11pt, fill: blue)[$(N - 1) Delta$])
  draw.content(P(118, 462), anchor: "center", text(size: 11pt, fill: blue)[$Delta$])
})
