// 图 3.15  弯转极面三维示意与局部坐标系（R、θ、Z、Bz、m）及旋转框架
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10cm, height: 6.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 171
#let H = 104
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三维楔形极面
  draw.line(P(40, 76), P(112, 62), P(146, 34), P(132, 20), P(66, 30), P(24, 46), P(40, 76),
    stroke: (paint: rgb("#222"), thickness: 0.6pt))
  draw.line(P(40, 76), P(132, 20), stroke: 0.5pt)
  draw.line(P(66, 30), P(146, 34), stroke: 0.5pt)
  draw.line(P(112, 62), P(66, 30), stroke: 0.5pt)
  // 楔形内弧线（极面曲率）
  draw.line(P(48, 66), P(108, 54), P(134, 32), stroke: (paint: rgb("#555"), thickness: 0.45pt, dash: "dashed"))
  draw.content(P(86, 40), anchor: "center", text(6pt)[$R$])
  draw.content(P(124, 30), anchor: "center", text(5pt)[$theta$])
  // 左上坐标轴与旋转角
  draw.line(P(10, 78), P(10, 46), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.line(P(10, 78), P(38, 78), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.line(P(10, 78), P(24, 64), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(8, 42), anchor: "center", text(5pt)[$Z$])
  draw.content(P(40, 42), anchor: "center", text(5pt)[$X$])
  draw.content(P(26, 60), anchor: "center", text(5pt)[$Y$])
  // 右下局部坐标系（圆弧点 m 与 R、θ）
  draw.circle(P(142, 88), radius: 0.7 * u, fill: black, stroke: none)
  draw.content(P(146, 96), anchor: "center", text(5pt)[$m(R, theta)$])
  draw.line(P(142, 88), P(162, 80), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.35))
  draw.line(P(142, 88), P(128, 70), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.35))
  draw.content(P(164, 82), anchor: "west", text(5pt)[$R$])
  draw.content(P(150, 74), anchor: "center", text(5pt)[$theta$])
  draw.content(P(120, 92), anchor: "center", text(5pt)[$Z$])
  draw.content(P(158, 98), anchor: "center", text(5pt)[$B$])
})
