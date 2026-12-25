// =====================================================================
// 图 shot_grid_world —— 栅格世界规划示意图（近似）
// 原图：data/shot_grid_world.png（397×375）
// 网格、障碍物、起点/终点与路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 397
#let H = 375
#let k = kit(W, H, wcm: 8.0)
#let (P, rect, circle, ln, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.pl, k.txt)

#set page(width: 8.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 6×6 网格
  let n = 6
  let s = 52
  let ox = 42
  let oy = 20
  for i in range(n + 1) {
    ln((ox + i * s, oy), (ox + i * s, oy + n * s), stroke: st(rgb("#888888"), 0.8pt))
    ln((ox, oy + i * s), (ox + n * s, oy + i * s), stroke: st(rgb("#888888"), 0.8pt))
  }
  // 障碍格
  for (i, j) in ((1, 1), (2, 1), (1, 2), (4, 2), (4, 3), (2, 4), (3, 4)) {
    rect(ox + i * s + 2, oy + j * s + 2, ox + (i + 1) * s - 2, oy + (j + 1) * s - 2, fill: rgb("#5c5c5c"), stroke: none)
  }
  // 起点/终点与路径
  circle(ox + 0.5 * s, oy + 5.5 * s, 14, fill: rgb("#39b54a"), stroke: none)
  circle(ox + 5.5 * s, oy + 0.5 * s, 14, fill: rgb("#d62728"), stroke: none)
  pl(((ox + 0.5 * s, oy + 5.5 * s), (ox + 2.5 * s, oy + 5.5 * s), (ox + 2.5 * s, oy + 3.5 * s),
      (ox + 3.5 * s, oy + 3.5 * s), (ox + 3.5 * s, oy + 1.5 * s), (ox + 5.5 * s, oy + 1.5 * s), (ox + 5.5 * s, oy + 0.5 * s)),
    stroke: st(rgb("#1f77b4"), 3pt))
  // 底部播放控件
  rect(0, 345, W, H, fill: rgb("#eef1f5"), stroke: none)
})
