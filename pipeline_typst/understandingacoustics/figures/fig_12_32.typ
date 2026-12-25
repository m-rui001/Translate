// 图 12.32 球面微元环带（厚度 dx、半径 a、方位角 φ）与远场点 p 的几何
#set page(width: 12.2cm, height: 12.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 757
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2c3fa8")
#let red = rgb("#b02a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 220
  let oy = 430
  // 坐标轴 x 上、z 右、y 左下
  draw.line(P(ox, oy), P(ox, 18), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(ox, oy), P(705, oy), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.line(P(ox, oy), P(90, 700), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(ox, 10), anchor: "center", text(size: 11pt)[$x$])
  draw.content(P(712, oy), anchor: "west", text(size: 11pt)[$z$])
  draw.content(P(82, 705), anchor: "east", text(size: 11pt)[$y$])
  // 球体
  draw.circle(P(ox, oy), radius: 225 * u, stroke: 1.6pt + ink)
  // 阴影微元带（倾斜矩形条）
  let A = (132, 592)
  let B = (318, 338)
  let w2 = 10
  let rect = (P(A.at(0), A.at(1) + w2), P(B.at(0), B.at(1) + w2), P(B.at(0), B.at(1) - w2), P(A.at(0), A.at(1) - w2))
  draw.line(..rect, close: true, fill: luma(140), stroke: 1.2pt + ink)
  // dx 厚度标注
  draw.line(P(330, 320), P(370, 355), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.line(P(330, 345), P(370, 380), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(390, 315), anchor: "west", text(size: 11pt)[$d x$])
  // 半径 a（左下）
  draw.line(P(ox, oy), P(A.at(0), A.at(1)), stroke: 1.1pt + ink)
  draw.content(P(150, 492), anchor: "center", text(size: 11pt, style: "italic")[a])
  // φ 角（y 轴负方向与微元方向之间）
  let arc1 = ()
  for k in range(12) {
    let a = (-130deg + k * 10deg)
    arc1.push(P(ox + 75 * calc.cos(a), oy - 75 * calc.sin(a)))
  }
  draw.line(..arc1, stroke: 1.1pt + ink)
  draw.content(P(130, 468), anchor: "center", text(size: 11pt)[$phi$])
  // 远场点 T 与矢量
  let T = (628, 108)
  draw.line(P(ox, oy), P(T.at(0), T.at(1)), stroke: 1.4pt + red, mark: (end: "stealth", fill: red, scale: 0.75))
  draw.line(P(A.at(0), A.at(1)), P(T.at(0), T.at(1)), stroke: 1.4pt + blue, mark: (end: "stealth", fill: blue, scale: 0.75))
  draw.content(P(352, 222), anchor: "center", rotate(-36deg, reflow: true, text(size: 11pt, fill: red)[$arrow(r)$]))
  draw.content(P(445, 262), anchor: "center", rotate(-38deg, reflow: true, text(size: 11pt, fill: blue)[$arrow(R)$]))
  draw.content(P(640, 80), anchor: "center", text(size: 11pt)[$p(|arrow(r)|, theta, t)$])
  // θ 弧（z 轴与 r 之间）
  let arc2 = ()
  for k in range(15) {
    let a = k * 3.2deg
    arc2.push(P(ox + 120 * calc.cos(a), oy - 120 * calc.sin(a)))
  }
  draw.line(..arc2, stroke: 1.1pt + ink)
  draw.line(P(335, 362), P(318, 342), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(348, 410), anchor: "center", text(size: 11pt)[$theta$])
})
