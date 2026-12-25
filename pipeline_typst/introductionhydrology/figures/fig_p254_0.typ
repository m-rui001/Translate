// =====================================================================
// 图 p254_0 —— 速度矢量的分解：v̄_y = v̄ sin α，v̄_x = v̄ cos α
// 原图：figures/fig_p254_0.png（261 × 174 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let H = 174 / 261 * W
#let u = W / 261
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(261, 174), fill: white, stroke: none)

  let ox = 118
  let oy = 130
  // 坐标轴（带箭头）
  draw.line(P(10, oy), P(252, oy), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.65))
  draw.line(P(ox, 165), P(ox, 6), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.65))
  // 刻度小竖线
  for dx in (-90, -60, -30, 40, 70, 100) {
    draw.line(P(ox + dx, oy - 3), P(ox + dx, oy + 3), stroke: 0.6pt)
  }
  for dy in (-60, -30, 30, 60) {
    draw.line(P(ox - 3, oy + dy), P(ox + 3, oy + dy), stroke: 0.6pt)
  }

  // 矢量终点
  let vx = 178
  let vy = 42
  // 主矢量箭头
  draw.line(P(ox, oy), P(vx, vy), stroke: 0.85pt, mark: (end: "stealth", fill: black, scale: 0.7))
  // 虚线投影
  draw.line(P(vx, vy), P(vx, oy), stroke: 0.7pt, dash: "dashed")
  draw.line(P(vx, vy), P(ox, vy), stroke: 0.7pt, dash: "dashed")

  // α 角弧（屏幕上从 x 轴逆时针到矢量方向）
  draw.arc(P(ox, oy), start: 0deg, stop: 38deg, radius: 27 * u, stroke: 0.7pt)

  // 标签
  draw.content(P(150, 82), text(size: 8pt, style: "italic")[v̄], anchor: "center")
  draw.content(P(148, 117), text(size: 8pt)[α], anchor: "center")
  draw.content(P(56, 74), text(size: 8.5pt)[v̄#sub[y] = v̄ sin α], anchor: "center")
  draw.content(P(150, 158), text(size: 8.5pt)[v̄#sub[x] = v̄ cos α], anchor: "center")
})
