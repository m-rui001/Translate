// 图 8.5  扇形磁铁中的参考轨道、动量分散轨道与磁指数 n=0 / n=1（弱/强聚焦）轨道
// 原图 709×473 px，蓝/黑线稿
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 8.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt)
#let W = 709
#let H = 473
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")

// 圆弧采样
#let arc(cx, cy, r, a0, a1, n: 60) = range(n + 1).map(i => {
  let t = (a0 + (a1 - a0) * i / n) * calc.pi / 180
  P(cx + r * calc.cos(t), cy + r * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 扇形磁铁边界：O=(346,476)，外弧 r=455，内弧 r=395，角度 -42°..+38°（屏幕 y 向下取负角）
  let ox = 346
  let oy = 476
  // 左右径向边
  draw.line(P(ox, oy), P(160, 63), stroke: 1.3pt)
  draw.line(P(ox, oy), P(514, 70), stroke: 1.3pt)
  // 外弧与内弧
  draw.line(..arc(ox, oy, 452, 246, 292.5), stroke: 1.3pt)
  draw.line(..arc(ox, oy, 408, 246, 292.5), stroke: 1.3pt)
  // 由 O 到弧端的截断线修正（沿两条径向边取正确端点）
  // 三条入射/出射蓝色轨迹（近似为以 (ox-? ) 为圆心的圆弧，此处用贝塞尔式圆弧族）
  // 入射轨迹 1（上）
  draw.line(P(0, 125), P(210, 105), P(360, 122), P(520, 180), P(650, 280), P(709, 350), stroke: (paint: blue, thickness: 1.6pt))
  // 入射轨迹 2（中）
  draw.line(P(0, 208), P(230, 195), P(400, 215), P(545, 270), P(640, 330), P(709, 380), stroke: (paint: blue, thickness: 1.6pt))
  // 入射轨迹 3（下）
  draw.line(P(0, 305), P(250, 290), P(420, 315), P(560, 365), P(640, 405), P(700, 440), stroke: (paint: blue, thickness: 1.6pt))
  // 虚线轨道 n=0（靠近外弧）与 n=1（上方外弧）
  draw.line(..arc(346, 476, 430, 248, 292), stroke: (paint: blue, thickness: 1.3pt, dash: "dashed"))
  draw.line(..arc(346, 476, 462, 258, 320), stroke: (paint: blue, thickness: 1.3pt, dash: "dashed"))
  // 三条轨迹在右侧的延长（虚线）
  draw.line(P(545, 270), P(660, 326), P(709, 350), stroke: (paint: blue, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(555, 330), P(660, 358), P(709, 372), stroke: (paint: blue, thickness: 1.0pt, dash: "dashed"))
  // 内侧小弧（近 O 的参考轨道段）
  draw.line(..arc(346, 476, 160, 258, 280), stroke: 1.2pt)
  // 从 O 出发的三个圆心 O' / O / O'' 虚线
  draw.line(P(320, 286), P(346, 476), stroke: (paint: blk, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(346, 476), P(464, 196), stroke: (paint: blk, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(346, 476), P(372, 466), stroke: 1.2pt)
  // 标签
  draw.content(P(46, 100), anchor: "center", text(size: 12pt)[$p$])
  draw.content(P(98, 186), anchor: "center", text(size: 12pt)[$p$])
  draw.content(P(108, 276), anchor: "center", text(size: 12pt)[$p$])
  draw.content(P(150, 172), anchor: "center", text(size: 10pt)[$Delta x$])
  // Δx 双箭头
  draw.line(P(120, 92), P(176, 158), stroke: 1.0pt, mark: (start: "stealth", end: "stealth", fill: blk, scale: 0.4))
  draw.content(P(310, 105), anchor: "center", text(size: 12pt)[$n=0$])
  draw.content(P(600, 96), anchor: "center", text(size: 11pt)[$n=1$])
  draw.content(P(302, 360), anchor: "center", text(size: 12pt)[$O'$])
  draw.content(P(344, 430), anchor: "center", text(size: 12pt)[$O$])
  draw.content(P(384, 470), anchor: "center", text(size: 12pt)[$O''$])
  draw.content(P(328, 330), anchor: "center", text(size: 12pt)[$alpha$])
  draw.content(P(438, 354), anchor: "center", text(size: 12pt)[$rho$])
})
