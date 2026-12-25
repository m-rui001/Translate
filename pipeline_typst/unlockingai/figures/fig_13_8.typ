// =====================================================================
// 图 13.8  换道（Lane change）场景：Agent 车辆、Car 1、Car 2
// 原图：fig_13_8.png（706×137 px）。灰色路面 + 白色虚线分道线；
// 青色 Agent 车带虚线换道路径，红色 Car 1 / 卡车 Car 2 带直行箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 706
#let H = 137
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh")
#let teal = rgb("#6fd4c8")
#let redcar = rgb("#e83a4a")

// 俯视小汽车
#let car(cx, cy, w, h, fill, glass: rgb("#4a5a66")) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: fill, stroke: 0.7pt + luma(50), radius: 9pt)
  draw.rect(P(cx - w * 0.28, cy - h * 0.36), P(cx + w * 0.28, cy - h * 0.08), fill: glass, stroke: none, radius: 3pt)
  draw.rect(P(cx - w * 0.28, cy + h * 0.1), P(cx + w * 0.28, cy + h * 0.38), fill: glass, stroke: none, radius: 3pt)
}

#canvas({
  draw.rect(P(0, 0), P(706, 137), fill: rgb("#7f7f7f"), stroke: none)
  // 白色虚线分道线（y=72）
  for k in range(23) {
    draw.line(P(4 + k * 31, 72), P(22 + k * 31, 72), stroke: 4pt + white)
  }
  // Agent 换道路径（青色虚线）
  draw.line(P(120, 110), P(214, 110), P(252, 96), P(282, 58), P(316, 28), P(372, 28), P(438, 28),
    stroke: (paint: teal, thickness: 3pt, dash: (5pt, 5pt)), mark: (end: ">", fill: teal, scale: 1.6))
  // 车辆
  car(64, 108, 90, 38, teal, glass: rgb("#3a6f6a"))
  car(350, 108, 92, 38, redcar, glass: rgb("#5a1f28"))
  // 卡车（Car 2）：更大车身 + 货箱横条
  draw.rect(P(540, 90), P(644, 128), fill: redcar, stroke: 0.7pt + luma(50), radius: 7pt)
  draw.rect(P(550, 96), P(628, 122), fill: rgb("#f08a8a"), stroke: none, radius: 3pt)
  for k in range(4) {
    draw.line(P(556 + k * 16, 98), P(556 + k * 16, 120), stroke: 1.2pt + rgb("#d05060"))
  }
  // 直行红色箭头
  draw.line(P(402, 112), P(458, 112), stroke: 4pt + redcar, mark: (end: ">", fill: redcar, scale: 1.5))
  draw.line(P(650, 112), P(700, 112), stroke: 4pt + redcar, mark: (end: ">", fill: redcar, scale: 1.5))
  // 标签
  draw.content(P(64, 22), text(size: 15pt)[智能体], anchor: "center")
  draw.content(P(352, 22), text(size: 15pt)[车辆 1], anchor: "center")
  draw.content(P(596, 22), text(size: 15pt)[车辆 2], anchor: "center")
})
