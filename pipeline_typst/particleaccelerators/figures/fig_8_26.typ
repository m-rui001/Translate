// 图 8.26  扇形磁铁入口/出口边缘角 ε1、ε2 与偏转角 α、偏转半径 ρ 的几何定义
// 原图 1051×1004 px，左右对称线稿（入射/出射面）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 12.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 1051
#let H = 1004
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#let arc(cx, cy, r, a0, a1, n: 60) = range(n + 1).map(i => {
  let t = (a0 + (a1 - a0) * i / n) * calc.pi / 180
  P(cx + r * calc.cos(t), cy - r * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 竖直中心虚线
  draw.line(P(526, 20), P(526, 1000), stroke: (paint: blk, thickness: 1.6pt, dash: "dashed"))
  // 两条对角线虚线（下方交点）
  draw.line(P(526, 960), P(0, 300), stroke: (paint: blk, thickness: 1.6pt, dash: "dotted"))
  draw.line(P(526, 960), P(1051, 300), stroke: (paint: blk, thickness: 1.6pt, dash: "dotted"))
  // ===== 左半：入口面 =====
  // 顶点 O=(388,556)，外弧半径 530，角度 90°..160°；内弧半径 350
  let ox = 388
  let oy = 556
  draw.line(P(ox, oy), P(ox, 120), stroke: 2.0pt)
  draw.line(P(ox, oy), P(100, 345), stroke: 2.0pt)
  // 外弧与内弧（磁铁极面）
  draw.line(..arc(ox, oy, 532, 92, 162), stroke: 2.0pt)
  draw.line(..arc(ox, oy, 350, 92, 162), stroke: 2.0pt)
  // 顶面水平线到中心
  draw.line(P(ox, 120), P(526, 120), stroke: 2.0pt)
  // 入口边缘角：从顶面端点 (400,120) 向下斜线与极面切线形成 ε2
  draw.line(P(400, 120), P(430, 200), stroke: 2.0pt)
  // α 角弧
  draw.line(..arc(ox, oy, 105, 90, 160), stroke: 1.6pt)
  // ρ 标签
  // 入射轨迹斜线（从左上穿过极面）
  draw.line(P(20, 480), P(210, 250), stroke: 2.0pt)
  // ε1 小角与箭头
  draw.line(P(125, 240), P(170, 190), stroke: 1.4pt, mark: (start: "stealth", fill: blk, scale: 0.4))
  draw.line(P(115, 245), P(100, 180), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.4))
  // ===== 右半：出射面（镜像） =====
  let ox2 = 664
  let oy2 = 556
  draw.line(P(ox2, oy2), P(ox2, 120), stroke: 2.0pt)
  draw.line(P(ox2, oy2), P(950, 345), stroke: 2.0pt)
  draw.line(..arc(ox2, oy2, 532, 18, 88), stroke: 2.0pt)
  draw.line(..arc(ox2, oy2, 350, 18, 88), stroke: 2.0pt)
  draw.line(P(ox2, 120), P(526, 120), stroke: 2.0pt)
  draw.line(P(651, 120), P(621, 200), stroke: 2.0pt)
  draw.line(..arc(ox2, oy2, 105, 20, 90), stroke: 1.6pt)
  draw.line(P(1030, 480), P(840, 250), stroke: 2.0pt)
  draw.line(P(925, 240), P(880, 190), stroke: 1.4pt, mark: (start: "stealth", fill: blk, scale: 0.4))
  draw.line(P(935, 245), P(950, 180), stroke: 1.4pt, mark: (end: "stealth", fill: blk, scale: 0.4))
  // 标签
  draw.content(P(478, 70), anchor: "center", text(size: 11pt)[$epsilon_2 > 0$])
  draw.content(P(620, 70), anchor: "center", text(size: 11pt)[$epsilon_2 > 0$])
  draw.content(P(68, 255), anchor: "center", text(size: 11pt)[$epsilon_1 > 0$])
  draw.content(P(985, 230), anchor: "center", text(size: 11pt)[$epsilon_1 > 0$])
  draw.content(P(415, 380), anchor: "center", text(size: 11pt)[$alpha$])
  draw.content(P(654, 380), anchor: "center", text(size: 11pt)[$alpha$])
  draw.content(P(310, 470), anchor: "center", text(size: 11pt)[$rho$])
  draw.content(P(765, 470), anchor: "center", text(size: 11pt)[$rho$])
})
