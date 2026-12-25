// 图 8.14：Stern–Gerlach 实验中银原子束偏转随炉压（log ρ）变化的手绘曲线
// 原图 952×694 px；横轴 log ρ 从左向右由 −1 递减至 −7，纵轴偏转量 +300…−500；
// 数据点以空心圆、实心点、× 等手绘符号表示。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 952
#let H = 694
#let w-cm = 12
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴：原点在 (80, 262)；x 轴向右对应 log ρ = -1 … -7
  let ox = 86
  let oy = 262
  let X(lr) = ox + (-1 - lr) * 112
  let Y(v) = oy - v * 0.752

  // ---- 坐标轴 ----
  draw.line(P(ox, 36), P(ox, 660), stroke: 2.0pt + black)
  draw.line(P(ox, oy), P(890, oy), stroke: 2.0pt + black)
  // 纵轴刻度 +300,+200,+100,-100…-500
  for (v, lab) in ((300, "+300"), (200, "+200"), (100, "+100"), (-100, "−100"), (-200, "−200"), (-300, "−300"), (-400, "−400"), (-500, "−500")) {
    let yy = Y(v)
    draw.line(P(ox, yy), P(ox + 24, yy), stroke: 2.0pt + black)
    draw.content(P(ox - 10, yy - 8), anchor: "north-east", text(size: 8.5pt, font: "Times New Roman", style: "italic")[#lab])
  }
  draw.content(P(ox - 10, oy - 8), anchor: "north-east", text(size: 8.5pt)[0])
  // x 轴刻度 -1…-7 与 log ρ
  for k in range(1, 8) {
    let lr = -k
    let xx = X(lr)
    draw.line(P(xx, oy), P(xx, oy + 24), stroke: 2.0pt + black)
    draw.content(P(xx, oy + 42), anchor: "north", text(size: 8.5pt, font: "Times New Roman", style: "italic")[#if k == 1 [−1] else [−#k]])
  }
  draw.content(P(940, oy + 42), anchor: "north-east", text(size: 9.5pt, font: "Times New Roman", style: "italic")[log ρ])

  // ---- 主曲线（经各数据点的平滑手绘折线） ----
  let pts = (
    (-0.75, -8), (-0.95, -28), (-1.18, -50), (-0.92, -72), (-0.82, -95),
    (-0.95, -160), (-1.05, -238), (-1.15, -315), (-1.25, -388), (-1.35, -440),
    (-1.45, -468), (-1.56, -458), (-1.72, -432), (-1.85, -360), (-1.98, -270),
    (-2.10, -190), (-2.22, -125), (-2.36, -65), (-2.48, -18), (-2.58, 12),
    (-2.72, 55), (-2.90, 88), (-3.10, 112), (-3.35, 135), (-3.65, 155),
    (-4.00, 172), (-4.35, 182), (-4.70, 184), (-5.00, 178), (-5.30, 162),
    (-5.60, 130), (-5.85, 100), (-6.05, 82), (-6.25, 72), (-6.40, 68),
  )
  let linePts = ()
  for (lr, v) in pts {
    linePts.push(P(X(lr), Y(v)))
  }
  draw.line(..linePts, stroke: 2.6pt + black)

  // ---- 空心圆数据点 ----
  for (lr, v) in ((-0.78, -8), (-0.97, -30), (-1.20, -52), (-0.92, -74), (-0.95, -160), (-1.05, -238), (-1.15, -312), (-1.25, -390), (-1.35, -400), (-1.40, -470), (-0.85, -422), (-1.5, -462)) {
    draw.circle(P(X(lr), Y(v)), radius: 6.5 * u, fill: white, stroke: 2.4pt + black)
  }
  // ---- 实心点 ----
  for (lr, v) in ((-1.10, -155), (-1.20, -235), (-1.30, -310), (-1.42, -392), (-1.55, -360), (-1.68, -330), (-1.80, -250), (-1.92, -180), (-2.02, -110), (-2.2, -45), (-2.35, -12), (-2.5, 15), (-2.7, 58), (-2.9, 75), (-3.2, 108), (-3.6, 142), (-4.0, 172)) {
    draw.circle(P(X(lr), Y(v)), radius: 5.2 * u, fill: black, stroke: none)
  }
  // ---- × 形标记（低压端高偏转点） ----
  for (lr, v) in ((-3.9, 100), (-4.6, 178), (-5.0, 176), (-5.8, 88), (-5.9, 78)) {
    let xx = X(lr)
    let yy = Y(v)
    draw.line(P(xx - 9, yy - 9), P(xx + 9, yy + 9), stroke: 2.2pt + black)
    draw.line(P(xx - 9, yy + 9), P(xx + 9, yy - 9), stroke: 2.2pt + black)
  }
  // 低压端一串实心小点（平台）
  for lr in range(0, 10) {
    let lrr = -5.75 - lr * 0.07
    draw.circle(P(X(lrr), Y(64 - lr * 1.4)), radius: 3.2 * u, fill: black, stroke: none)
  }
})
