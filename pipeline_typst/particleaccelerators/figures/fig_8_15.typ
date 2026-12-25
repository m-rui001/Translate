// 图 8.15  辐射观测几何：直角坐标 X,Y,Z、观测者方向 n(t)、粒子轨迹 r(t)、R(t)、β 与 u
// 原图 1063×451 px，黑白线稿（含右上角观测者剪影）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 6.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.3pt)
#let W = 1063
#let H = 451
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 边框
  draw.rect(P(3, 3), P(W - 3, H - 3), stroke: 1.2pt, fill: none)
  // 坐标轴：原点 (200,345)
  let ox = 200
  let oy = 345
  draw.line(P(ox, oy), P(700, oy), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(ox, oy), P(ox, 20), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.circle(P(138, 330), radius: 20 * u, fill: white, stroke: 1.2pt)
  draw.circle(P(138, 330), radius: 5 * u, fill: blk, stroke: none)
  draw.content(P(188, 22), anchor: "center", text(size: 12pt)[$X$])
  draw.content(P(96, 332), anchor: "center", text(size: 12pt)[$Z$])
  // 轨迹曲线（左侧到右下）
  let traj = range(0, 80).map(i => {
    let x = 55 + i / 79 * 590
    let y = 200 + 0.00035 * (x - 55) * (x - 55) - 0.25 * (x - 55)
    P(x, calc.max(120, y))
  })
  draw.line(..traj, stroke: 1.1pt)
  // 轨迹上的点 P=(395,175)
  let px = 395
  let py = 175
  draw.circle(P(px, py), radius: 3 * u, fill: blk, stroke: none)
  // 矢量：R(t) 从原点指向观测者
  draw.line(P(ox, oy), P(825, 150), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(520, 305), anchor: "center", text(size: 12pt)[$R (t)$])
  // r(t)
  draw.line(P(ox, oy), P(px, py), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(295, 250), anchor: "center", text(size: 12pt)[$r (t)$])
  // n(t)
  draw.line(P(px, py), P(545, 162), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(475, 185), anchor: "center", text(size: 12pt)[$n (t)$])
  // β
  draw.line(P(px, py), P(505, 200), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(505, 200), P(645, 255), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(522, 245), anchor: "center", text(size: 11pt)[$beta$])
  // u
  draw.line(P(ox, oy), P(575, 225), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(560, 208), anchor: "center", text(size: 11pt)[$u$])
  // 观测者剪影（简化多边形）
  let obs = (
    P(900, 58), P(948, 58), P(965, 80), P(965, 112), P(950, 130),
    P(962, 142), P(985, 156), P(985, 220), P(905, 220), P(900, 180),
    P(868, 160), P(886, 132), P(905, 118), P(898, 92),
  )
  draw.line(..obs, P(900, 58), fill: blk, stroke: 1.2pt)
})
