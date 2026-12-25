// 图 3.13：圆柱形孔道内的浓度分布与穿透深度
// 左端孔壁发生反应（Reaction at pore wall），右端无反应（No reaction）；
// 两条浅蓝曲线分别为 M = 0.1（缓降）与 M = 10（迅速衰减）的浓度 c；
// 黑色虚线斜线为穿透深度，竖直虚线椭圆标出穿透深度位置，上下箭头指示其范围。
// 原图 1484 × 669 px
#set page(width: 16cm, height: 16 * 669 / 1484 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1484
#let H = 669
#let CW = 16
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

// 带箭头线段（屏幕坐标）
#let _arrow(from, tip, dir, len, half, thickness) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  draw.line(P(from.at(0), from.at(1)), P(tx - dx * len, ty - dy * len), stroke: thickness + c-ink)
  _head(tip, dir, len, half, c-ink)
}

// 浓度曲线 c（M = 0.1，缓慢下降）
#let c01-pts = (
  (131, 143.5), (141, 145.7), (151, 148.0), (161, 150.2), (171, 152.1),
  (181, 153.8), (191, 155.5), (200, 157.0), (245, 164.2), (290, 171.1),
  (335, 177.6), (380, 183.5), (425, 189.2), (470, 194.6), (515, 199.6),
  (560, 204.0), (605, 208.2), (650, 212.1), (695, 215.5), (740, 218.3),
  (785, 221.1), (830, 223.4), (875, 225.2), (920, 226.6), (965, 227.8),
  (1010, 228.6), (1055, 229.2), (1100, 229.5), (1145, 229.1), (1190, 228.2),
  (1211, 227.5),
)

// 浓度曲线 c（M = 10，迅速衰减到孔壁底部）
#let c10-pts = (
  (131, 147.0), (141, 152.8), (151, 165.2), (161, 179.2), (171, 191.5),
  (181, 203.4), (191, 215.0), (200, 225.5), (245, 277.1), (290, 325.8),
  (335, 367.7), (380, 400.0), (425, 421.7), (470, 437.3), (515, 449.3),
  (560, 459.5), (605, 469.4), (650, 475.9), (695, 480.3), (740, 483.1),
  (785, 484.9), (830, 486.3), (875, 487.4), (920, 488.5), (965, 489.7),
  (1010, 490.7), (1055, 491.6), (1100, 492.5), (1145, 493.5), (1190, 494.9),
  (1198, 495.2),
)

// 穿透深度虚线：沿 y 区间画短线段（直线 x = 0.833(y-145) + 132.7）
#let pen-runs = ((145, 155), (167, 177), (189, 200), (212, 222), (234, 245),
  (256, 267), (279, 289), (302, 312), (325, 334), (346, 356), (369, 379),
  (391, 401), (413, 424), (436, 446), (458, 469), (481, 491))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 圆柱体：右端面（灰色填充）与轮廓 =====================
  draw.circle(P(1198, 303.5), radius: (28.5 * u, 202 * u), fill: c-grey, stroke: 1pt + c-ink)
  // 上、下母线
  draw.line(P(135, 102), P(1198, 102), stroke: 1pt + c-ink)
  draw.line(P(135, 505), P(1198, 505), stroke: 1pt + c-ink)
  // 左端面椭圆
  draw.circle(P(135, 303.5), radius: (28 * u, 202 * u), fill: none, stroke: 1pt + c-ink)

  // ===================== 浓度曲线 =====================
  draw.line(..c01-pts.map(((x, y)) => P(x, y)), stroke: 2.8pt + c-blue-l)
  draw.line(..c10-pts.map(((x, y)) => P(x, y)), stroke: 2.8pt + c-blue-l)

  // ===================== 穿透深度虚线 =====================
  for (ya, yb) in pen-runs {
    draw.line(
      P(0.833 * (ya - 145) + 132.7, ya), P(0.833 * (yb - 145) + 132.7, yb),
      stroke: 1.1pt + c-ink,
    )
  }

  // ===================== 穿透深度位置的竖直虚线椭圆 =====================
  draw.circle(
    P(726, 303.5), radius: (28.5 * u, 202 * u),
    fill: none,
    stroke: (paint: c-ink, thickness: 1.2pt, dash: (7.3pt, 6.1pt)),
  )

  // ===================== 箭头 =====================
  // 左端面内竖直箭头（c₀，由底部向上）
  _arrow((136, 492), (136, 168), (0, -1), 22, 10.5, 1.6pt)
  // 底部 x 方向箭头（沿下母线向右）
  _arrow((135, 504), (380, 504), (1, 0), 18, 10, 1.6pt)
  // 虚线椭圆上方箭头（向上）
  _arrow((727.5, 101), (727.5, 23), (0, -1), 22, 10, 1.3pt)
  // 虚线椭圆下方箭头（向下）
  _arrow((727.5, 508), (727.5, 587), (0, 1), 26, 10, 1.3pt)
  // penetration depth 指示箭头（向上）
  _arrow((430.5, 590), (430.5, 516), (0, -1), 24, 10.5, 1.3pt)

  // ===================== 文字 =====================
  draw.content(P(350, 61), text(size: 15.5pt)[孔壁反应], anchor: "center")
  draw.content(P(1318, 303), text(size: 15.5pt)[无反应], anchor: "center")
  draw.content(P(501, 623), text(size: 15.5pt)[穿透深度], anchor: "center")
  draw.content(P(60, 131), text(size: 15.5pt)[$c_0$], anchor: "center")
  draw.content(P(549, 176), text(size: 15.5pt)[$c$], anchor: "center")
  draw.content(P(960, 274), text(size: 15.5pt)[M = 0.1], anchor: "center")
  draw.content(P(953, 441), text(size: 15.5pt)[M = 10], anchor: "center")
  draw.content(P(218, 534), text(size: 15.5pt)[$x$], anchor: "center")
  draw.content(P(1247, 485), text(size: 15.5pt)[L], anchor: "center")
})
