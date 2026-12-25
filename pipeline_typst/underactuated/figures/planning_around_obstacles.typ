// =====================================================================
// 图 planning_around_obstacles —— 障碍物间路径规划示意
// 原图：figures/planning_around_obstacles.png（364×598）
// 树状搜索节点、障碍物与规划路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 364
#let H = 598
#let k = kit(W, H, wcm: 7.5)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 7.5cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 障碍物
  for (x0, y0, x1, y1) in ((40, 150, 130, 250), (220, 120, 320, 210), (120, 380, 240, 470), (260, 420, 330, 520)) {
    rect(x0, y0, x1, y1, fill: rgb("#d9d9d9"), stroke: st(rgb("#666666"), 1.5pt))
  }
  // 搜索树（浅灰）
  for (x, y) in ((90, 60), (50, 100), (150, 90), (80, 320), (180, 300), (300, 260), (60, 540), (180, 540), (320, 560)) {
    ln((180, 560), (x, y), stroke: st(rgb("#bbbbbb"), 1.2pt))
    circle(x, y, 4, fill: rgb("#888888"), stroke: none)
  }
  // 规划路径（蓝）
  curve(((100, 560), (70, 420), (80, 300), (160, 180), (260, 260), (300, 360), (260, 540)),
    stroke: st(rgb("#1f77b4"), 3.5pt))
  circle(100, 560, 7, fill: rgb("#2ca02c"), stroke: none)
  circle(260, 540, 7, fill: rgb("#d62728"), stroke: none)
})
