// =====================================================================
// 图 4.103 —— 动态黏度 η 随尖端剪切速率（w_tip / gap）变化的双对数散点图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_103.png（1062×543 px）
//
// 内容：
//   * 双对数坐标：x 10⁴–10⁵ s⁻¹（刻入式主/次刻度、无网格），
//     y 10⁻³–1 Pa s；0.1 与 0.01 处有浅灰水平参考线；
//   * 6 组数据（均带竖向误差棒）：
//       实心 ■/●/▲ = S25N-10G（10、100、1000 1/s），
//       空心 □/○/△ = S25N-18G（10、100、1000 1/s）；
//   * 右侧圆角图例框（2×2 分格，粗黑边框）。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 1062 : 543，宽 18 cm
#let u = 18 / 1062
#set page(width: 18cm, height: 543 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 1 px 对应的磅值（线宽换算）
#let pt-per-px = (18 / 1062 * 72 / 2.54) * 1pt // ≈ 0.478 pt/px

// 调色板
#let c-ink  = rgb("#222020")
#let c-gray = rgb("#A9A9A9") // 0.1 / 0.01 水平参考线

// 线型
#let frame-st  = stroke(paint: c-ink, thickness: 2.2 * pt-per-px)
#let tick-st   = stroke(paint: c-ink, thickness: 1.8 * pt-per-px)
#let err-st    = stroke(paint: c-ink, thickness: 1.5 * pt-per-px)
#let marker-st = stroke(paint: c-ink, thickness: 2.2 * pt-per-px)

// 绘图区（像素）
#let x0 = 141
#let x1 = 634
#let ytop = 22
#let ybot = 433
// 对数坐标换算
#let DX(v) = x0 + (calc.log(v, base: 10) - 4) * (x1 - x0)
#let DY(v) = ybot - (calc.log(v, base: 10) + 3) * (ybot - ytop) / 3

// ---------------------------------------------------------------------
// 标记与误差棒
// ---------------------------------------------------------------------
// 误差棒：竖线 (cx, y1)→(cx, y2)，两端水平端帽（半宽 6 px）
#let error-bar(cx, y1, y2) = {
  draw.line(P(cx, y1), P(cx, y2), stroke: err-st)
  draw.line(P(cx - 6, y1), P(cx + 6, y1), stroke: err-st)
  draw.line(P(cx - 6, y2), P(cx + 6, y2), stroke: err-st)
}

// 方块（边长 9 px）：filled 为 true 时实心
#let square(cx, cy, filled: true) = draw.rect(
  P(cx - 4.5, cy - 4.5), P(cx + 4.5, cy + 4.5),
  fill: if filled { c-ink } else { white }, stroke: marker-st,
)
// 圆（半径 4.6 px）
#let circle(cx, cy, filled: true) = draw.circle(
  P(cx, cy), radius: 4.6 * u,
  fill: if filled { c-ink } else { white }, stroke: marker-st,
)
// 正三角形（顶点向上，宽 11 px、高 10 px）
#let triangle(cx, cy, filled: true) = draw.line(
  P(cx, cy - 5.5), P(cx + 5.5, cy + 4.5), P(cx - 5.5, cy + 4.5), close: true,
  fill: if filled { c-ink } else { white }, stroke: marker-st,
)

// 一组数据：三元组 (cx, cy, 误差棒上端, 误差棒下端)
#let draw-series(pts, kind, filled: true) = {
  for (cx, cy, y1, y2) in pts {
    error-bar(cx, y1, y2)
  }
  for (cx, cy, y1, y2) in pts {
    if kind == "square" { square(cx, cy, filled: filled) }
    else if kind == "circle" { circle(cx, cy, filled: filled) }
    else { triangle(cx, cy, filled: filled) }
  }
}

// ---------------------------------------------------------------------
// 数据（原图像素，逐点量取；误差棒上下端为端帽位置）
// ---------------------------------------------------------------------
// —— S25N-10G（实心）——
#let sq-f = (
  (164, 160, 141, 189), (211.5, 214.5, 201, 237), (254.5, 228, 222, 240),
  (251.7, 238.7, 230, 248), (283.5, 217.5, 204, 236), (287.7, 208.7, 194, 223),
  (312, 220, 210, 236), (317, 200, 177, 214), (341, 183, 168, 193), (364, 162.5, 152, 182),
)
#let ci-f = (
  (164, 256, 246, 290), (211, 285, 276, 305), (254, 293, 282, 320),
  (285.5, 288, 275, 320), (312, 293, 280, 328), (315, 286.5, 275, 307),
  (341, 275, 256, 296), (364, 263.5, 248, 288),
)
#let tr-f = (
  (165, 303, 290, 313), (213, 316, 300, 330), (255, 324, 312, 338),
  (287.5, 327, 310, 347), (315, 331, 318, 346), (343, 327, 315, 347), (365.5, 322, 306, 342),
)
// —— S25N-18G（空心）——
#let sq-o = (
  (322, 183, 171, 206), (349.5, 160, 145, 183), (357, 197, 178, 229),
  (288, 249, 240, 263), (309, 230.5, 214, 245), (374, 132.5, 119, 151),
  (397, 131, 112, 159), (429, 121, 110, 137), (457.5, 104, 89, 125),
)
#let ci-o = (
  (287.8, 313.9, 298, 331), (309.2, 302.4, 294, 345), (320.8, 279.3, 271, 292),
  (349.7, 265, 253, 281), (356.8, 289.4, 277, 307), (348.3, 276.1, 262, 290),
  (374, 242, 231, 257), (397, 242, 225, 264), (428.8, 233.3, 224, 245), (457.5, 217.5, 204, 236),
)
#let tr-o = (
  (289.2, 342, 334, 352), (310.7, 341, 327, 356), (322, 331, 316, 345),
  (351, 324, 315, 345), (358.2, 337, 327, 350), (375.5, 311, 300, 320),
  (398.5, 311, 296, 322), (430.2, 304, 290, 318), (458.8, 296, 286, 305),
)

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (18, -543 * u), fill: white, stroke: none)

  // 0.1 与 0.01 处的浅灰水平参考线
  for v in (0.1, 0.01) {
    draw.line(P(x0, DY(v)), P(x1, DY(v)), stroke: stroke(paint: c-gray, thickness: 1.3 * pt-per-px))
  }

  // 数据：先画误差棒再画标记（误差棒被标记遮住中段）
  draw-series(sq-f, "square", filled: true)
  draw-series(ci-f, "circle", filled: true)
  draw-series(tr-f, "triangle", filled: true)
  draw-series(sq-o, "square", filled: false)
  draw-series(ci-o, "circle", filled: false)
  draw-series(tr-o, "triangle", filled: false)

  // 坐标框
  draw.rect(P(x0, ytop), P(x1, ybot), fill: none, stroke: frame-st)

  // 刻入式刻度（长 7 px）
  // x 轴：10⁴ 与 10⁵ 主刻度，2–9×10⁴ 次刻度
  for k in range(2, 10) {
    let xx = DX(k * 1e4)
    draw.line(P(xx, ybot), P(xx, ybot - 7), stroke: tick-st)
  }
  for v in (1e4, 1e5) {
    let xx = DX(v)
    draw.line(P(xx, ybot), P(xx, ybot - 9), stroke: tick-st)
  }
  // y 轴：每个数量级内的 2–9 次刻度 + 主刻度
  for dec in (-3, -2, -1) {
    for k in range(2, 10) {
      let yy = DY(k * calc.pow(10, dec))
      draw.line(P(x0, yy), P(x0 + 8, yy), stroke: tick-st)
    }
  }
  for v in (1e-3, 1e-2, 1e-1, 1) {
    let yy = DY(v)
    draw.line(P(x0, yy), P(x0 + 10, yy), stroke: tick-st)
  }

  // 刻度文字
  let tlab(body, x, y, anchor) = draw.content(P(x, y), anchor: anchor, text(size: 13pt, fill: c-ink, body))
  tlab([1], 118, 30, "base-east")
  tlab([0.1], 118, 167, "base-east")
  tlab([0.01], 118, 304, "base-east")
  tlab([0.001], 118, 440, "base-east")
  tlab([10,000], 141, 475, "base")
  tlab([100,000], 634, 475, "base")

  // 轴标题
  draw.content(P(398, 532), anchor: "base", text(size: 14.5pt, fill: c-ink)[Tip speed $w_("tip")$ / gap width [s#super[-1]]])
  draw.content(
    P(31, 259),
    anchor: "center",
    rotate(-90deg, reflow: true, text(size: 14.5pt, fill: c-ink)[Dynamic viscosity $eta$ [Pa s]]),
  )

  // ===================================================================
  // 图例框（2×2 分格）
  // ===================================================================
  let lg-x0 = 678
  let lg-x1 = 1048
  let lg-y0 = 192
  let lg-y1 = 412
  let lg-mx = 890.5
  let lg-my = 301
  draw.rect(P(lg-x0, lg-y0), P(lg-x1, lg-y1), fill: white, stroke: stroke(paint: c-ink, thickness: 4 * pt-per-px), radius: 16 * u)
  draw.line(P(lg-mx, lg-y0), P(lg-mx, lg-y1), stroke: stroke(paint: c-ink, thickness: 4 * pt-per-px))
  draw.line(P(lg-x0, lg-my), P(lg-x1, lg-my), stroke: stroke(paint: c-ink, thickness: 3.2 * pt-per-px))

  // 左列：符号 + 剪切速率（6 行）
  let legend-row(cy, kind, filled, label) = {
    let mx = 733
    if kind == "square" { square(mx, cy, filled: filled) }
    else if kind == "circle" { circle(mx, cy, filled: filled) }
    else { triangle(mx, cy, filled: filled) }
    draw.content(P(752, cy + 5), anchor: "base-west", text(size: 13pt, fill: c-ink, label))
  }
  legend-row(212, "square", true, [10 1/s])
  legend-row(248, "circle", true, [100 1/s])
  legend-row(284, "triangle", true, [1000 1/s])
  legend-row(320, "square", false, [10 1/s])
  legend-row(356, "circle", false, [100 1/s])
  legend-row(394, "triangle", false, [1000 1/s])

  // 右列：膜型号（两行，居中）
  let model(cy1, cy2, line2) = {
    draw.content(P(969, cy1), anchor: "base", text(size: 13pt, fill: c-ink)[S25N-])
    draw.content(P(969, cy2), anchor: "base", text(size: 13pt, fill: c-ink, line2))
  }
  model(248, 279, [10G])
  model(345, 376, [18G])
})
