// =====================================================================
// 图 3.37 —— 临界胶束浓度 χ_CMC 随温度 T 的变化（实验点 + 三条拟合曲线）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_37.png（695×561 px）
//
// 四边框坐标图：横轴 T / K（270~360），纵轴 10⁴ χ_CMC（1.0~7.5）。
// 含三类曲线（红、蓝、黑）与多种实验符号（实心/空心方块、圆、星形，实心三角）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 695
#let H = 561
#let u = 15 / W // 15 cm 宽
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色与线型
// ---------------------------------------------------------------------
#let c-ink = rgb("#1A1A1A")
#let c-red = rgb("#ED1C24")
#let c-blu = rgb("#00A6E2")

#let curve-stroke(col) = stroke(paint: col, thickness: 1.15pt)
#let frame-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 0.9pt)

// 坐标框几何常量（原图像素）
#let x0 = 94    // 左框线（T = 270 K）
#let x1 = 662   // 右框线（T = 360 K）
#let y0 = 12    // 上框线（χ*10⁴ = 7.5）
#let y1 = 470   // 下框线（χ*10⁴ = 1.0）
// 数据映射：T = 280 ↔ x = 157，6.315 px/K； χ = 1.0 ↔ y = 470，70.5 px/单位
#let tx(T) = 157 + (T - 280) * 6.315
#let vy(v) = 470 - (v - 1.0) * 70.5

// ---------------------------------------------------------------------
// 曲线平滑 helper
// ---------------------------------------------------------------------
#let smooth(pts, n: 10) = {
  let m = pts.len()
  let out = ()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  out
}

// ---------------------------------------------------------------------
// 实验数据符号 helper（尺寸约 6~7 px 半宽）
// ---------------------------------------------------------------------
#let mk-square(x, y, filled: true, s: 4.2) = {
  draw.rect(
    P(x - s, y - s), P(x + s, y + s),
    fill: if filled { c-ink } else { white },
    stroke: stroke(paint: c-ink, thickness: 0.8pt),
  )
}

#let mk-circle(x, y, filled: true, r: 4.6) = {
  draw.circle(
    P(x, y), radius: r * u,
    fill: if filled { c-ink } else { white },
    stroke: stroke(paint: c-ink, thickness: 0.8pt),
  )
}

// 五角星：外接圆半径 r，内接圆半径 0.45r；filled 决定实心或空心
#let mk-star(x, y, filled: true, r: 6.0) = {
  let pts = ()
  for i in range(10) {
    let ang = (-90 + i * 36) * 1deg
    let rr = if calc.even(i) { r } else { r * 0.45 }
    pts.push(P(x + rr * calc.cos(ang), y + rr * calc.sin(ang)))
  }
  draw.line(
    ..pts, close: true,
    fill: if filled { c-ink } else { white },
    stroke: stroke(paint: c-ink, thickness: 0.8pt),
  )
}

// 实心正三角形（顶点朝上）
#let mk-tri(x, y, s: 5.0) = {
  draw.line(
    P(x, y - s * 1.15), P(x + s, y + s * 0.75), P(x - s, y + s * 0.75),
    close: true, fill: c-ink, stroke: none,
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标框（四边） ----------
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: frame-stroke)

  // ---------- 刻度（向外短线）：x 每 10 K，y 每 0.5 ----------
  for k in range(0, 9) {
    let T = 280 + k * 10
    let x = tx(T)
    let len = if calc.rem(k, 2) == 0 { 8 } else { 4.5 }
    draw.line(P(x, y1), P(x, y1 + len), stroke: tick-stroke)
    draw.line(P(x, y0), P(x, y0 - len), stroke: tick-stroke)
  }
  for k in range(0, 13) {
    let v = 1.0 + k * 0.5
    let y = vy(v)
    let len = if calc.rem(k, 2) == 0 { 8 } else { 4.5 }
    draw.line(P(x0, y), P(x0 - len, y), stroke: tick-stroke)
    draw.line(P(x1, y), P(x1 + len, y), stroke: tick-stroke)
  }

  // ---------- 刻度数字 ----------
  for k in range(0, 5) {
    let T = 280 + k * 20
    draw.content(P(tx(T), y1 + 27), text(size: 7.83pt)[#str(T)], anchor: "center")
  }
  for k in range(1, 8) {
    draw.content(P(x0 - 11, vy(k)), text(size: 7.83pt)[#str(k)], anchor: "east")
  }
  // 轴标签
  draw.content(
    P(38, 255),
    rotate(-90deg, text(size: 8.41pt)[10#super[4] χ#sub[CMC]]),
    anchor: "center",
  )
  draw.content(P(380, 532), text(size: 8.41pt)[T / K], anchor: "center")

  // ---------- 三条拟合曲线 ----------
  // 红色曲线：自框顶 (T≈279.5, 7.5) 单调下降，在 T≈344 达极小（≈2.29）后微升
  let red-curve = (
    (tx(279.5), y0), (tx(280.5), vy(7.31)), (tx(283.6), vy(6.50)), (tx(286.8), vy(5.84)),
    (tx(290.0), vy(5.27)), (tx(293.1), vy(4.79)), (tx(296.3), vy(4.39)), (tx(299.5), vy(4.02)),
    (tx(302.6), vy(3.72)), (tx(305.8), vy(3.45)), (tx(309.0), vy(3.23)), (tx(312.1), vy(3.03)),
    (tx(315.3), vy(2.86)), (tx(318.5), vy(2.72)), (tx(321.6), vy(2.60)), (tx(324.8), vy(2.50)),
    (tx(328.0), vy(2.43)), (tx(331.1), vy(2.36)), (tx(334.3), vy(2.33)), (tx(337.5), vy(2.31)),
    (tx(340.6), vy(2.29)), (tx(343.8), vy(2.31)), (tx(347.0), vy(2.32)), (tx(350.2), vy(2.35)),
    (tx(353.3), vy(2.39)), (tx(356.5), vy(2.45)), (tx(360.0), vy(2.52)),
  )
  draw.line(..smooth(red-curve).map(p => P(p.at(0), p.at(1))), stroke: curve-stroke(c-red))

  // 蓝色曲线：位于红线下方，极小在 T≈344 附近（约 1.96）
  let blue-curve = (
    (tx(279.2), y0), (tx(280.5), vy(7.02)), (tx(283.6), vy(6.16)), (tx(286.8), vy(5.47)),
    (tx(290.0), vy(4.89)), (tx(293.1), vy(4.39)), (tx(296.3), vy(3.99)), (tx(299.5), vy(3.64)),
    (tx(302.6), vy(3.33)), (tx(305.8), vy(3.07)), (tx(309.0), vy(2.84)), (tx(312.1), vy(2.66)),
    (tx(315.3), vy(2.49)), (tx(318.5), vy(2.36)), (tx(321.6), vy(2.25)), (tx(324.8), vy(2.15)),
    (tx(328.0), vy(2.08)), (tx(331.1), vy(2.02)), (tx(334.3), vy(1.99)), (tx(337.5), vy(1.96)),
    (tx(340.6), vy(1.96)), (tx(343.8), vy(1.96)), (tx(347.0), vy(1.98)), (tx(350.2), vy(2.01)),
    (tx(353.3), vy(2.05)), (tx(356.5), vy(2.11)), (tx(360.0), vy(2.16)),
  )
  draw.line(..smooth(blue-curve).map(p => P(p.at(0), p.at(1))), stroke: curve-stroke(c-blu))

  // 黑色曲线：U 形，自左端 (T≈277.3, 5.40) 降至极小 (T≈316, 4.28) 再升至右端 (T=360, 6.0)
  let blk-curve = (
    (tx(280.2), vy(5.26)), (tx(284.0), vy(5.01)), (tx(287.0), vy(4.85)), (tx(290.0), vy(4.72)),
    (tx(293.0), vy(4.61)), (tx(296.0), vy(4.51)), (tx(299.0), vy(4.42)), (tx(302.0), vy(4.36)),
    (tx(305.0), vy(4.31)), (tx(308.0), vy(4.29)), (tx(311.0), vy(4.28)), (tx(314.0), vy(4.29)),
    (tx(317.0), vy(4.32)), (tx(320.0), vy(4.35)), (tx(323.0), vy(4.40)), (tx(326.0), vy(4.45)),
    (tx(329.0), vy(4.52)), (tx(332.0), vy(4.61)), (tx(335.0), vy(4.71)), (tx(338.0), vy(4.81)),
    (tx(341.0), vy(4.94)), (tx(344.0), vy(5.07)), (tx(347.0), vy(5.22)), (tx(350.0), vy(5.38)),
    (tx(353.0), vy(5.55)), (tx(356.0), vy(5.74)), (tx(360.0), vy(5.98)),
  )
  draw.line(..smooth(blk-curve).map(p => P(p.at(0), p.at(1))), stroke: curve-stroke(c-ink))

  // ---------- 实验数据点 ----------
  // 空心方块
  for (x, y) in ((114, 44), (285.7, 228.7)) { mk-square(x, y, filled: false) }
  // 实心方块
  for (x, y) in (
    (141.7, 92.3), (189.7, 151.7), (221.3, 182.7), (252.3, 210.3),
    (340.7, 226), (414, 232), (422.7, 233.3), (480, 236),
  ) { mk-square(x, y) }
  // 空心圆
  for (x, y) in (
    (139, 115.3), (212.3, 189.7), (271.7, 218.7), (316.7, 240.7),
    (366.7, 234.7), (429.3, 240.7), (489.3, 237.3),
  ) { mk-circle(x, y, filled: false) }
  // 实心圆
  for (x, y) in ((195, 185.7), (282.3, 252), (366, 273.7), (554, 238.3)) {
    mk-circle(x, y)
  }
  // 空心星形
  for (x, y) in (
    (176.3, 117), (208, 159), (238, 206), (270.7, 232),
    (336, 253.7), (366, 255), (397.3, 259), (427.3, 261.7),
  ) { mk-star(x, y, filled: false) }
  // 实心星形
  for (x, y) in (
    (176.3, 136.3), (209.7, 169.3), (240.7, 197), (302.7, 233.7),
    (336, 244), (366, 247.3), (397.3, 247.3), (427.3, 253.3),
  ) { mk-star(x, y) }
  // 实心三角形
  for (x, y) in (
    (240, 275.5), (271, 297), (304, 312), (335, 322),
    (366, 331.7), (386, 331.7), (397.5, 331.7),
  ) { mk-tri(x, y) }
})
