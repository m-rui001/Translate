// =====================================================================
// 图 2.2 —— 笛卡尔地心坐标（左）与大地坐标（右）（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_2_2.png（1230×610 px）
//
// 左图：地球球体、赤道椭圆、本初子午线；红色 x/y/z 轴；蓝色点 P 及其在
//       赤道面上的投影虚线（沿 x 轴的一段用蓝实线强调）。
// 右图：同一球体；虚线表示从北极到球心的轴与赤道面；点 P 与球心连线；
//       φ 为纬度角（蓝），λ 为经度角（红，位于赤道面内）；红色粗虚线为
//       赤道上的经度弧；蓝色虚线为过 P 的子午线弧。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1230×610，宽 18 cm
#let u = 18 / 1230
#set page(width: 18cm, height: 610 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let ink = black
#let blu = rgb("#0000ff")
#let red = rgb("#ff0000")

// 椭圆采样点（屏幕坐标系，y 向下；rot 为旋转角，单位度）
#let ell-pts(cx, cy, rx, ry, rot: 0deg, a0: 0deg, a1: 360deg, n: 120) = {
  let r = rot
  let pts = ()
  for k in range(0, n + 1) {
    let t = a0 + (a1 - a0) * k / n
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    pts.push(P(cx + ex * calc.cos(r) - ey * calc.sin(r), cy + ex * calc.sin(r) + ey * calc.cos(r)))
  }
  pts
}

// 绘制一座球体（cx 为球心横坐标，cy=322，R=260）及其赤道椭圆、子午线
#let globe(cx) = {
  let cy = 322
  // 球体轮廓（半径 260 的圆）
  draw.line(..ell-pts(cx, cy, 260, 260), close: true, stroke: 1.1pt + ink)
  // 本初子午线（前侧半椭圆：北极端 → 左侧 → 南极端）
  let mer = ()
  for k in range(0, 61) {
    let p = -90deg + 180deg * k / 60
    mer.push(P(cx - 105 * calc.cos(p), cy - 258 * calc.sin(p)))
  }
  draw.line(..mer, stroke: 1.1pt + ink)
  // 赤道椭圆（中心略偏下，长轴 269、短轴 57、倾角 -5.8°）
  draw.line(..ell-pts(cx - 5, cy + 25, 269, 57, rot: -5.8deg), close: true, stroke: 1.1pt + ink)
}

// 角度弧（屏幕坐标下的极角，y 向下）：用于 φ、λ 的角标弧
#let angle-arc(cx, cy, rad, a0, a1) = {
  let pts = ()
  for k in range(0, 25) {
    let a = a0 + (a1 - a0) * k / 24
    pts.push(P(cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
  }
  draw.line(..pts, stroke: 1.0pt + ink)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1230, 610), fill: white, stroke: none)

  // =================== 左图：笛卡尔地心坐标 ===================
  let cx = 285
  let cy = 322
  globe(cx)
  // 坐标轴 z（竖直向上）、y（水平向右）、x（斜向左下）
  draw.line(P(cx, 45), P(cx, cy), stroke: 1.1pt + ink)
  draw.line(P(cx, cy), P(548, cy), stroke: 1.1pt + ink)
  draw.line(P(cx, cy), P(177, 448), stroke: 1.1pt + ink)
  // 轴标签（红色）
  draw.content(P(cx + 2, 16), text(size: 13pt, fill: red)[z])
  draw.content(P(590, cy + 2), text(size: 13pt, fill: red)[y])
  draw.content(P(157, 457), text(size: 13pt, fill: red)[x])
  // 蓝色点 P 与投影：x 轴上的一段为蓝色实线，其余为蓝色虚线
  let px = 397
  let py = 205
  // x 轴上从原点到投影点的蓝色实线段（投影点在 x 轴上 (245,368)）
  draw.line(P(cx, cy), P(245, 368), stroke: 2.6pt + blu)
  // 水平虚线（投影面上）
  draw.line(P(245, 368), P(px, 368), stroke: (paint: blu, thickness: 2.2pt, dash: "dashed"))
  // 竖直虚线（到点 P）
  draw.line(P(px, 368), P(px, py), stroke: (paint: blu, thickness: 2.2pt, dash: "dashed"))
  // 蓝色实心点 P
  draw.circle(P(px, py), radius: 6.5 * u, fill: blu, stroke: none)

  // =================== 右图：大地坐标 ===================
  let cx2 = 960
  globe(cx2)
  // 北极到球心的虚线（地轴）
  draw.line(P(958, 65), P(cx2, cy), stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  // 赤道面内向右的虚线
  draw.line(P(cx2, cy), P(1198, cy), stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  // x 轴（指向左下，与赤道前侧相交点 A）
  let ax = 852
  let ay = 420
  draw.line(P(cx2, cy), P(ax, ay), stroke: 1.1pt + ink)
  // 点 P（右图）
  let px2 = 1070
  let py2 = 180
  // 球心 → P 的实线
  draw.line(P(cx2, cy), P(px2, py2), stroke: 1.1pt + ink)
  // 球心 → P 在赤道面上的投影点 E（经度线）
  let ex = 1120
  let ey = 375
  draw.line(P(cx2, cy), P(ex, ey), stroke: 1.1pt + ink)
  // 蓝色虚线：过 P 的子午线弧，从 P 到赤道点 E（向右凸）
  let arc = ()
  for k in range(0, 31) {
    let t = k / 30
    // 二次 Bézier：P(1070,180) — 控制点 (1138,285) — E(1120,375)
    let x = (1 - t) * (1 - t) * px2 + 2 * t * (1 - t) * 1138 + t * t * ex
    let y = (1 - t) * (1 - t) * py2 + 2 * t * (1 - t) * 285 + t * t * ey
    arc.push(P(x, y))
  }
  draw.line(..arc, stroke: (paint: blu, thickness: 2.4pt, dash: "dashed"))
  // 蓝色实心点 P
  draw.circle(P(px2, py2), radius: 6.5 * u, fill: blu, stroke: none)
  // 红色粗虚线：赤道弧（从 x 轴交点 A 到经度投影点 E，沿赤道前侧）
  draw.line(..ell-pts(cx2 - 5, cy + 25, 269, 57, rot: -5.8deg, a0: 115deg, a1: 52deg, n: 40),
    stroke: (paint: red, thickness: 3.2pt, dash: "dashed"))
  // 角度弧 φ（蓝黑细线）：y 轴正方向 (0°) 到 P 方向
  let angP = calc.atan2(py2 - cy, px2 - cx2) // 屏幕外角（y 向上为正）
  angle-arc(cx2, cy, 58, 0deg, angP)
  // 经度角 λ 由赤道上的红色虚弧表示（原图无 λ 弧线）
  // 标签 φ（蓝）、λ（红）
  draw.content(P(1002, 303), text(size: 14pt, fill: blu)[φ])
  draw.content(P(964, 351), text(size: 14pt, fill: red)[λ])
})
