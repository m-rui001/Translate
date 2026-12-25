// 图 3.9：多孔电极内的电流分布 i(x) 与线性近似——阴影区 0 ≤ x ≤ εL 内用直线近似
// 矩形框为 0 ≤ x ≤ L；左侧灰色阴影为穿透深度 εL；黑色虚线为切线近似；浅蓝曲线为实际 i(x)。
// 原图 862 × 547 px
#set page(width: 10cm, height: 10 * 547 / 862 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 862
#let H = 547
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-grey = rgb("#eaeaea")
#let c-blue-l = rgb("#bcd6ed")

// 实心三角箭头（屏幕坐标）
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

// 电流分布曲线 i(x)（浅蓝，由原图逐列量取）
#let i-pts = (
  (78, 60.0), (82, 79.0), (86, 94.0), (92, 109.1), (100, 123.5), (110, 150.0),
  (120, 173.0), (132, 207.9), (144, 238.1), (156, 260.4), (170, 282.0),
  (185, 301.9), (200, 319.5), (220, 339.0), (240, 355.5), (260, 369.0),
  (280, 379.5), (300, 387.5), (325, 394.3), (350, 399.6), (380, 403.5),
  (410, 405.1), (440, 406.4), (480, 407.3), (520, 408.0), (560, 409.0),
  (600, 409.8), (640, 410.5), (680, 411.5), (720, 412.5), (760, 413.5),
  (800, 414.3), (822, 414.5),
)

// 黑色虚线段（切线）：y 区间沿直线 x = 0.3163 y + 61.06
#let dash-ys = ((58, 78), (97, 120), (139, 161), (180, 203), (222, 245),
  (264, 286), (305, 328), (347, 370), (389, 411), (420, 421))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 灰色阴影区 0 ≤ x ≤ εL =====================
  draw.rect(P(77, 57), P(193.9, 420), fill: c-grey, stroke: none)

  // ===================== 电流分布曲线 i(x) =====================
  draw.line(..i-pts.map(((x, y)) => P(x, y)), stroke: 3pt + c-blue-l)

  // ===================== 黑色虚线切线 =====================
  for (ya, yb) in dash-ys {
    draw.line(
      P(0.3163 * ya + 61.06, ya), P(0.3163 * yb + 61.06, yb),
      stroke: 2.2pt + c-ink,
    )
  }

  // ===================== 矩形边框 =====================
  draw.rect(P(76, 55), P(823, 421), fill: none, stroke: 1.1pt + c-ink)

  // ===================== 坐标轴标注 =====================
  // x 方向箭头（框下方）
  draw.line(P(402, 466), P(516, 466), stroke: 2pt + c-ink)
  _head((538, 466), (1, 0), 22, 11, c-ink)

  // ===================== 文字 =====================
  draw.content(P(44, 56), text(size: 17pt)[$j$], anchor: "center")
  draw.content(P(55, 461), text(size: 17pt)[$0$], anchor: "center")
  draw.content(P(192, 455), text(size: 17pt)[$epsilon L$], anchor: "center")
  draw.content(P(802, 450), text(size: 17pt)[$L$], anchor: "center")
  draw.content(P(468, 501), text(size: 17pt)[$x$], anchor: "center")
  draw.content(P(270, 332), text(size: 17pt)[$i$], anchor: "center")
})
