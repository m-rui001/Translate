// 图 2.8：直径 d 的粒子在力 F 作用下向上运动（左），阻力 F_d 使其减速并产生速度分布（右）
// 左：浅蓝圆（直径 d 的双向黑箭头），向上浅蓝箭头 F，向下浅蓝箭头 drag, F_d；
// 右：速度曲线从原点指数趋近饱和值 τ = m M（虚线标出特征时间 τ）。原图 1352 × 522 px
// 注：原图顶部残留上一行公式的裁切笔画（y<16），此处从 y0=0 起照原样保留为空白，不重绘残字
#set page(width: 18cm, height: 18 * 522 / 1352 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1352
#let H = 522
#let CW = 18
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lightblue = rgb("#bcd6ed")

// 实心三角箭头（屏幕坐标）：tip 为箭尖，dir 为单位方向，len 为箭长，half 为半宽
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 带箭头的线段（屏幕坐标）：start → tip，箭长 len、半宽 half
#let _arrow(start, tip, dir, len, half, thickness, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  draw.line(P(start.at(0), start.at(1)), P(tx - dx * len, ty - dy * len), stroke: thickness + col)
  _head(tip, dir, len, half, col)
}

// 速度曲线采样点（由原图浅蓝曲线逐点量取）
#let curve-pts = (
  (699, 391), (704, 378.5), (716, 356.2), (732, 328.9), (748, 304.4), (764, 282.3),
  (780, 261.7), (796, 242.6), (812, 224.8), (828, 208.4), (844, 193.3), (860, 179.3),
  (876, 166.3), (892, 154.3), (908, 143.6), (924, 133.8), (940, 124.8), (956, 116.4),
  (972, 108.9), (988, 102.1), (1004, 96.1), (1020, 90.8), (1036, 85.5), (1052, 80.6),
  (1068, 76.6), (1084, 73.3), (1100, 70.2), (1116, 67.2), (1132, 64.2), (1148, 61.2),
  (1164, 58.5), (1180, 56.0), (1196, 54.0), (1212, 52.4), (1228, 51.0), (1244, 49.8),
  (1260, 48.5), (1276, 47.6), (1292, 47.5), (1312, 47.5),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左：粒子受力示意 =====================
  // 浅蓝粒子（圆心 (278,214)，半径 101）
  draw.circle(P(278, 214), radius: 101 * u, fill: c-lightblue, stroke: none)

  // 向上的力 F（浅蓝箭头）：箭尖 (278,9)，箭长 20、半宽 11
  _arrow((278, 121), (278, 9), (0, -1), 20, 11, 1.8pt, c-lightblue)
  draw.content(P(311, 34), text(size: 18pt)[$bold(F)$], anchor: "center")

  // 向下的阻力 drag, F_d（浅蓝箭头）：从粒子底部 y=315 到箭尖 y=417
  _arrow((278, 315), (278, 417), (0, 1), 20, 11, 1.8pt, c-lightblue)
  draw.content(P(128, 370), text(size: 18pt)[阻力，$bold(F)_"d"$], anchor: "center")

  // 粒子直径 d：圆内黑色双向箭头（y 112 ↔ 315，箭长 27、半宽 11）
  draw.line(P(278, 139), P(278, 288), stroke: 1.8pt + c-ink)
  _head((278, 112), (0, -1), 27, 11, c-ink)
  _head((278, 315), (0, 1), 27, 11, c-ink)
  draw.content(P(245, 202), text(size: 18pt)[$d$], anchor: "center")

  // ===================== 右：速度随时间的建立 =====================
  // 坐标轴：原点 (697,391)
  draw.line(P(697, 391), P(697, 25), stroke: 1.5pt + c-ink)
  _head((697, 25), (0, -1), 22, 11, c-ink)
  draw.line(P(697, 391), P(1044, 391), stroke: 1.5pt + c-ink)
  _head((1062, 391), (1, 0), 20, 10, c-ink)

  // 速度曲线（浅蓝）
  draw.line(
    ..curve-pts.map(((x, y)) => P(x, y)),
    stroke: 2.8pt + c-lightblue,
  )

  // 特征时间 τ 的竖直虚线（x=849，6 段，每段 29px、间隔 20px）
  for i in range(6) {
    let y0 = 67 + i * 49
    draw.line(P(849, y0), P(849, y0 + 29), stroke: 1.8pt + c-ink)
  }

  // 文字
  draw.content(P(586, 350), text(size: 18pt)[$0$], anchor: "center")
  draw.content(P(1118, 354), text(size: 18pt)[$t$], anchor: "center")
  draw.content(P(813, 470), text(size: 18pt)[$tau = m cal(M)$], anchor: "center")
})
