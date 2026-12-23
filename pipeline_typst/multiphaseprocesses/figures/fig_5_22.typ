// =====================================================================
// 图 5.22 —— 反应器出口温度随雷诺数变化的实验曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_22.png（703×423 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为 cm；
//   * 横轴为对数坐标（Re = 10 ~ 10000），纵轴为线性坐标（T = 50 ~ 80 °C）；
//   * 三组数据：CFI（空心方块）、CFR（实心三角）、Coil（空心圆），
//     数值由原图逐点量取；
//   * 浅灰色网格 + 黑色封闭边框 + 圆角图例框，均按原图还原。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：13 cm 宽，按原图比例 703 : 423
#let W = 13
#let u = W / 703
#set page(width: W * 1cm, height: 423 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink = rgb("#2E2D2E") // 边框、曲线、文字
#let c-grid = rgb("#C4C6C8") // 网格线

// ---------------------------------------------------------------------
// 绘图区几何（原图像素，逐项量取）
// ---------------------------------------------------------------------
#let x0 = 94 // 左边框（Re = 10）
#let x1 = 658.5 // 右边框（Re = 10000）
#let y-top = 25 // 上边框（T = 80）
#let y-bot = 328.5 // 下边框（T = 50）
#let dec-w = (x1 - x0) / 3 // 每个数量级宽度 ≈ 188.2 px
#let t-px = (y-bot - y-top) / 30 // 每 1 °C 对应像素 ≈ 10.12 px

// 数据坐标 → 像素坐标
#let px(re) = x0 + dec-w * calc.log(re / 10, base: 10)
#let py(t) = y-bot - (t - 50) * t-px

// 文字样式
#let tick-text(body) = text(size: 10pt, fill: c-ink, body)
#let axis-text(body) = text(size: 11.5pt, weight: "bold", fill: c-ink, body)
#let legend-text(body) = text(size: 11.5pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 三组实验数据（Re, T / °C）—— 由原图像素位置反算
// ---------------------------------------------------------------------
#let data-cfi = (
  (10, 76.7), (50, 76.8), (100, 76.65), (200, 75.35),
  (500, 71.5), (1000, 67.2), (2000, 61.5), (3000, 57.9),
)
#let data-cfr = (
  (10, 76.85), (50, 76.9), (100, 76.75), (200, 75.65),
  (500, 71.65), (1000, 67.55), (2000, 61.85), (3000, 58.1),
)
#let data-coil = (
  (200, 74.75), (500, 69.65), (1000, 64.4), (2000, 59.3), (3000, 55.75),
)

// ---------------------------------------------------------------------
// 标记绘制函数
// ---------------------------------------------------------------------
// 空心方块（CFI）：边长约 12 px
#let sq-marker(re, t) = draw.rect(
  P(px(re) - 6, py(t) + 6),
  P(px(re) + 6, py(t) - 6),
  fill: white,
  stroke: stroke(paint: c-ink, thickness: 1pt),
)
// 实心三角（CFR）：底边约 15 px，高约 14 px，尖端朝上
#let tri-marker(re, t) = draw.line(
  P(px(re), py(t) - 7.5),
  P(px(re) - 7.5, py(t) + 6),
  P(px(re) + 7.5, py(t) + 6),
  close: true,
  fill: c-ink,
  stroke: stroke(paint: c-ink, thickness: 0.8pt),
)
// 空心圆（Coil）：直径约 13 px
#let circ-marker(re, t) = draw.circle(
  P(px(re), py(t)),
  radius: 6.5 * u,
  fill: white,
  stroke: stroke(paint: c-ink, thickness: 1pt),
)

// 折线：把一组 (Re, T) 数据依次连成线
#let series-line(data) = {
  let pts = data.map(p => P(px(p.at(0)), py(p.at(1))))
  draw.line(..pts, stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(703, 423), fill: white, stroke: none)

  // ---------------- 网格 ----------------
  // 对数横轴：每个数量级内 2,3,…,9 的位置画竖直网格线
  for dec in range(1, 4) {
    for k in range(2, 10) {
      let x = x0 + (dec - 1 + calc.log(k, base: 10)) * dec-w
      draw.line(
        P(x, y-top),
        P(x, y-bot),
        stroke: stroke(paint: c-grid, thickness: 0.6pt),
      )
    }
  }
  // 主数量级（10, 100, 1000, 10000）同样有竖直网格线
  for dec in range(0, 4) {
    let x = x0 + dec * dec-w
    draw.line(P(x, y-top), P(x, y-bot), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  // 线性纵轴：每 5 °C 一条水平网格线
  for t in range(50, 81, step: 5) {
    draw.line(
      P(x0, py(t)),
      P(x1, py(t)),
      stroke: stroke(paint: c-grid, thickness: 0.6pt),
    )
  }

  // ---------------- 数据曲线 ----------------
  series-line(data-cfi)
  series-line(data-cfr)
  series-line(data-coil)

  // ---------------- 数据点标记 ----------------
  // 先画方块，再画三角，最后画圆圈（与原图重叠处的层次一致）
  for (re, t) in data-cfi { sq-marker(re, t) }
  for (re, t) in data-cfr { tri-marker(re, t) }
  for (re, t) in data-coil { circ-marker(re, t) }

  // ---------------- 绘图区边框 ----------------
  draw.rect(
    P(x0, y-top),
    P(x1, y-bot),
    stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )

  // ---------------- 刻度与刻度数字 ----------------
  // 横轴：仅标注每个数量级 10, 100, 1000, 10000
  for (dec, label) in ((0, "10"), (1, "100"), (2, "1000"), (3, "10000")) {
    let x = x0 + dec * dec-w
    draw.line(P(x, y-bot), P(x, y-bot + 5), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(x, y-bot + 28), tick-text[#label], anchor: "center")
  }
  // 纵轴：50,55,…,80
  for t in range(50, 81, step: 5) {
    let y = py(t)
    draw.line(P(x0, y), P(x0 - 6, y), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(x0 - 14, y), tick-text[#t], anchor: "east")
  }

  // ---------------- 坐标轴标题 ----------------
  // 横轴标题（居中于刻度数字下方）
  draw.content(
    P((x0 + x1) / 2, 398),
    axis-text[Reynolds number, Re],
    anchor: "center",
  )
  // 纵轴标题（旋转 90°，T 为斜体）
  draw.content(
    P(22, (y-top + y-bot) / 2),
    rotate(-90deg, reflow: true, axis-text[Outlet temperature, _T_ (°C)]),
    anchor: "center",
  )

  // ---------------- 图例 ----------------
  // 圆角白底方框，位于绘图区左中部（遮挡其后的网格线）
  draw.rect(
    P(124, 203),
    P(263, 313),
    radius: 8 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
  // 三条图例项：线段 + 标记 + 名称
  let entries = (
    (223, "CFI", "sq"),
    (262, "CFR", "tri"),
    (300, "Coil", "circ"),
  )
  for (y, name, kind) in entries {
    draw.line(P(140, y), P(187, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    if kind == "sq" {
      draw.rect(P(163 - 5.5, y - 5.5), P(163 + 5.5, y + 5.5),
        fill: white, stroke: stroke(paint: c-ink, thickness: 1pt))
    } else if kind == "tri" {
      draw.line(P(163, y - 7), P(163 - 7, y + 6), P(163 + 7, y + 6),
        close: true, fill: c-ink, stroke: stroke(paint: c-ink, thickness: 0.8pt))
    } else {
      draw.circle(P(163, y), radius: 6 * u, fill: white,
        stroke: stroke(paint: c-ink, thickness: 1pt))
    }
    draw.content(P(197, y + 1), legend-text[#name], anchor: "west")
  }
})
