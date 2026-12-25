// =====================================================================
// 图 3.1 —— 各向同性麦克斯韦速度分布函数（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig3_1.png（974×418 px）
// 左：f(v) 随速率 v 的高斯型曲线，半宽处标出 2⟨v⟩；
// 右：二维速度空间 (v_∥, v_⊥) 中 f 的等值线（同心圆，中心深蓝渐浅）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 418
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // ================= 左图：一维分布 f(v) =================
  // 坐标轴
  arrow((40, 372), (480, 372), u, color: ink, w: lw(1.6, u), scale: 0.9)   // v 轴
  arrow((245, 372), (245, 55), u, color: ink, w: lw(1.4, u), scale: 0.9)   // f(v) 轴
  draw.content(P(245, 34, u), anchor: "center", text(font: sfont, size: 17pt, weight: "bold")[$f(v)$])
  draw.content(P(498, 372, u), anchor: "center", text(font: sfont, size: 17pt, weight: "bold")[v])
  draw.content(P(245, 400, u), anchor: "center", text(font: sfont, size: 15pt)[0])

  // 高斯曲线（峰值在 v=0 上方）
  let g = ()
  for kk0 in range(-50, 51) {
    let k = kk0 * 2
    let x = 245 + k * 1.95
    let y = 352 - 240 * calc.exp(-(k / 55) * (k / 55))
    g.push((x, y))
  }
  curve(g, u, color: ink, w: lw(1.8, u))

  // 2⟨v⟩ 双向箭头（在曲线半高附近）
  let hy = 285
  draw.line(P(150, hy, u), P(320, hy, u), stroke: (paint: ink, thickness: lw(1.3, u)), mark: (start: ">", end: ">", fill: ink, scale: 0.7))
  draw.rect(P(188, hy - 22, u), P(286, hy + 22, u), fill: white, stroke: none)
  draw.content(P(237, hy, u), anchor: "center", text(font: sfont, size: 17pt)[$2 chevron.l v chevron.r$])

  // ================= 右图：二维等值线 =================
  let cx = 760
  let cy = 220
  // 坐标轴（穿过中心）
  arrow((cx - 160, cy), (cx + 155, cy), u, color: ink, w: lw(1.8, u), scale: 0.9)
  arrow((cx, cy + 160), (cx, cy - 155), u, color: ink, w: lw(1.8, u), scale: 0.9)
  draw.content(P(cx + 180, cy, u), anchor: "center", text(font: sfont, size: 17pt, weight: "bold")[$v_⊥$])
  draw.content(P(cx + 30, cy - 175, u), anchor: "center", text(font: sfont, size: 17pt, weight: "bold")[$v_(parallel)$])

  // 同心圆：由外到内颜色渐深（用若干层圆叠加近似径向渐变）
  let shades = (
    (132, rgb("#c7d4e8")), (124, rgb("#b3c5e0")), (114, rgb("#9db5d8")),
    (102, rgb("#86a3cd")), (90, rgb("#6f8fc0")), (78, rgb("#577ab2")),
    (66, rgb("#3f64a2")), (54, rgb("#2a4e90")), (42, rgb("#1a3a7a")),
  )
  for (r, col) in shades {
    // 同心圆在 x/y 方向等比例（速度空间各向同性）
    oval(cx, cy, r, r, u, fill: col, color: none, w: 0pt)
  }
  // 三条黑色等值线
  for r in (132, 90, 54) {
    oval(cx, cy, r, r, u, fill: none, color: ink, w: lw(1.8, u))
  }
})
