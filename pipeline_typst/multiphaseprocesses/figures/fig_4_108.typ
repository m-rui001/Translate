// =====================================================================
// 图 4.108 —— 归一化通量随压力变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_108.png（996×470 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点，y 向下），由 P(x, y) 换算到画布；
//   * 面板 a：x = 87~476（0~5 bar），y = 71~395（0~4.0）；
//     面板 b：x = 591~979（0~5 bar），y = 71~395（0~1.4）；
//   * 数据点符号区分预处理方式与升/降压方向，误差棒与图例与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 996 : 470，宽 19.5 cm
#let u = 19.5 / 996
#set page(width: 19.5cm, height: 470 * u * 1cm, margin: 0pt)
#let c-ink = rgb("#221F20")
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: c-ink, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板
#let c-grid = rgb("#D6D6D6") // 网格线
#let c-gray-fill = rgb("#8C8C8C") // 灰色填充标记

// 描边样式
#let frame-stroke = stroke(paint: c-ink, thickness: 1pt, join: "round")
#let line-stroke = stroke(paint: c-ink, thickness: 1pt, cap: "round", join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.8pt, cap: "round")

// 坐标框常量
#let a-x0 = 87
#let a-x1 = 476
#let b-x0 = 591
#let b-x1 = 979
#let y-t = 71
#let y-b = 395

// 数据坐标 → 像素坐标
#let AX(p) = a-x0 + (a-x1 - a-x0) / 5 * p
#let AY(v) = y-b - (y-b - y-t) / 4 * v
#let BX(p) = b-x0 + (b-x1 - b-x0) / 5 * p
#let BY(v) = y-b - (y-b - y-t) / 1.4 * v

// ---------------------------------------------------------------------
// 标记符号（统一以像素坐标绘制）
// ---------------------------------------------------------------------
#let sq(x, y, filled: false, s: 5) = draw.rect(
  P(x - s, y - s), P(x + s, y + s),
  fill: if filled { c-gray-fill } else { white },
  stroke: stroke(paint: c-ink, thickness: 1pt),
)
#let ci(x, y, filled: false, r: 5.5) = draw.circle(
  P(x, y), radius: r * u,
  fill: if filled { c-ink } else { white },
  stroke: stroke(paint: c-ink, thickness: 1pt),
)
#let di(x, y, filled: true, r: 5.5) = draw.line(
  P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
  close: true, fill: if filled { c-ink } else { white },
  stroke: stroke(paint: c-ink, thickness: 1pt),
)

// 误差棒（竖直，带上下横帽）
#let err(x, y, e) = {
  draw.line(P(x, y - e), P(x, y + e), stroke: thin)
  draw.line(P(x - 4, y - e), P(x + 4, y - e), stroke: thin)
  draw.line(P(x - 4, y + e), P(x + 4, y + e), stroke: thin)
}

// ---------------------------------------------------------------------
// 公共：坐标框 + 网格 + 刻度
// ---------------------------------------------------------------------
#let chart-frame(x0, x1, ytick-step, ymax, ypx) = {
  // 网格线（浅灰）
  for k in range(1, 5) {
    let xx = x0 + (x1 - x0) / 5 * k
    draw.line(P(xx, y-t), P(xx, y-b), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  let n = int(ymax / ytick-step)
  for k in range(1, n) {
    let yy = ypx(k * ytick-step)
    draw.line(P(x0, yy), P(x1, yy), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  // 边框
  draw.rect(P(x0, y-t), P(x1, y-b), stroke: frame-stroke)
  // x 轴刻度（0~5，每 0.1 小刻度，每 1 大刻度，朝内）
  for k in range(0, 51) {
    let xx = x0 + (x1 - x0) / 5 * (k * 0.1)
    let len = if calc.rem(k, 10) == 0 { 9 } else { 5 }
    draw.line(P(xx, y-b), P(xx, y-b - len), stroke: frame-stroke)
  }
  // y 轴刻度（朝内）
  for k in range(0, n * 2 + 1) {
    let yy = ypx(k * ytick-step / 2)
    let len = if calc.rem(k, 2) == 0 { 9 } else { 5 }
    draw.line(P(x0, yy), P(x0 + len, yy), stroke: frame-stroke)
  }
}

#canvas({
  // 白色底板：固定整幅图的画布边界
  draw.rect(P(0, 0), P(996, 470), fill: white, stroke: none)

  // ===================================================================
  // 面板 a：预处理方式对归一化通量的影响
  // ===================================================================
  chart-frame(a-x0, a-x1, 0.5, 4.0, AY)

  // --- 误差棒（先画，位于数据点之下） ---
  err(AX(1), AY(0.18), 3)
  err(AX(2), AY(0.55), 10)
  err(AX(3), AY(1.22), 16)
  err(AX(4), AY(2.03), 12)
  err(AX(1), AY(0.50), 4)
  err(AX(2), AY(1.02), 10)
  err(AX(3), AY(1.70), 14)
  err(AX(1), AY(0.60), 4)
  err(AX(2), AY(1.23), 10)
  err(AX(3), AY(1.92), 14)
  err(AX(4), AY(2.60), 12)

  // --- 折线（先画线，再画标记） ---
  // „normal“ 升压（空心方块）与降压（实心方块）几乎重合
  let norm = ((0, 0), (1, 0.18), (2, 0.55), (3, 1.22), (4, 2.03))
  let norm2 = ((0, 0), (1, 0.18), (2, 0.55), (3, 1.20), (4, 2.03))
  for seq in (norm, norm2) {
    for i in range(seq.len() - 1) {
      draw.line(P(AX(seq.at(i).at(0)), AY(seq.at(i).at(1))), P(AX(seq.at(i + 1).at(0)), AY(seq.at(i + 1).at(1))), stroke: line-stroke)
    }
  }
  // „specialized“ 升压（空心圆）
  let spec = ((0, 0), (1, 0.50), (2, 1.02), (3, 1.70), (4, 2.60))
  let spec2 = ((0, 0), (1, 0.60), (2, 1.23), (3, 1.92), (4, 2.60))
  for seq in (spec, spec2) {
    for i in range(seq.len() - 1) {
      draw.line(P(AX(seq.at(i).at(0)), AY(seq.at(i).at(1))), P(AX(seq.at(i + 1).at(0)), AY(seq.at(i + 1).at(1))), stroke: line-stroke)
    }
  }
  // --- 数据点 ---
  for (p, v) in norm { sq(AX(p), AY(v), filled: false) }
  for (p, v) in norm2 { sq(AX(p), AY(v), filled: true) }
  for (p, v) in spec { ci(AX(p), AY(v), filled: false) }
  for (p, v) in spec2 { ci(AX(p), AY(v), filled: true) }

  // --- 轴刻度与标题 ---
  for k in range(0, 6) {
    draw.content(P(AX(k), 414), [#text(size: 10pt, str(k))])
  }
  let ylabs = ("0", "0.5", "1", "1.5", "2", "2.5", "3", "3.5", "4")
  for (k, lab) in ylabs.enumerate() {
    draw.content(P(72, AY(k * 0.5)), anchor: "east", [#text(size: 10pt, lab)])
  }
  draw.content(P(282, 440), [#text(size: 11.5pt)[Pressure p [bar]]])
  draw.content(P(32, 233), rotate(-90deg, reflow: true)[#text(size: 11.5pt)[Normalized flux J/J#sub[wash] [-]]])

  // --- 面板角标 (a) ---
  draw.circle(P(29, 29), radius: 15 * u, fill: white, stroke: frame-stroke)
  draw.content(P(29, 30), [#text(weight: "bold", size: 12pt, style: "italic")[a]])

  // --- 面板 a 图例 ---
  draw.rect(P(103, 95), P(330, 198), radius: 12 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(115, 115), anchor: "west", [#text(size: 10.5pt)[pre-treatment]])
  draw.content(P(247, 115), [#text(size: 10.5pt)[p↑]])
  draw.content(P(302, 115), [#text(size: 10.5pt)[p↓]])
  draw.content(P(115, 140), anchor: "west", [#text(size: 10.5pt)[„normal“]])
  sq(252, 140, filled: false)
  sq(306, 140, filled: true)
  draw.content(P(115, 172), anchor: "west", [#text(size: 9.5pt)[„specialized“]])
  ci(252, 172, filled: false)
  ci(306, 172, filled: true)

  // ===================================================================
  // 面板 b：添加剂种类与浓度对归一化通量的影响
  // ===================================================================
  chart-frame(b-x0, b-x1, 0.2, 1.4, BY)

  // --- 数据系列（p = 0,1,2,3,4） ---
  let water = ((0, 0), (1, 0.32), (2, 0.60), (3, 0.84), (4, 1.05))
  let h20a = ((0, 0), (1, 0.28), (2, 0.53), (3, 0.77), (4, 0.99))
  let h20b = ((0, 0), (1, 0.34), (2, 0.63), (3, 0.87), (4, 1.10))
  let hnta = ((0, 0), (1, 0.33), (2, 0.61), (3, 0.85), (4, 1.06))
  let hntb = ((0, 0), (1, 0.36), (2, 0.65), (3, 0.90), (4, 1.14))
  for seq in (water, h20a, h20b, hnta, hntb) {
    for i in range(seq.len() - 1) {
      draw.line(P(BX(seq.at(i).at(0)), BY(seq.at(i).at(1))), P(BX(seq.at(i + 1).at(0)), BY(seq.at(i + 1).at(1))), stroke: line-stroke)
    }
  }
  // --- 误差棒 ---
  for (p, v) in ((1, 0.32), (2, 0.60), (3, 0.84), (4, 1.05)) { err(BX(p), BY(v), if p == 4 { 12 } else { 8 }) }
  for (p, v) in ((2, 0.53), (3, 0.77), (4, 0.99)) { err(BX(p), BY(v), 8) }
  for (p, v) in ((3, 0.87), (4, 1.10)) { err(BX(p), BY(v), 8) }
  for (p, v) in ((2, 0.61), (3, 0.85), (4, 1.06)) { err(BX(p), BY(v), 8) }
  for (p, v) in ((2, 0.65), (3, 0.90), (4, 1.14)) { err(BX(p), BY(v), 8) }
  // --- 数据点 ---
  for (p, v) in water { di(BX(p), BY(v), filled: true) }
  for (p, v) in h20a { ci(BX(p), BY(v), filled: true) }
  for (p, v) in h20b { ci(BX(p), BY(v), filled: false) }
  for (p, v) in hnta { sq(BX(p), BY(v), filled: true, s: 4.5) }
  for (p, v) in hntb { sq(BX(p), BY(v), filled: false, s: 4.5) }

  // --- 轴刻度与标题 ---
  for k in range(0, 6) {
    draw.content(P(BX(k), 414), [#text(size: 10pt, str(k))])
  }
  let ylabs2 = ("0", "0.2", "0.4", "0.6", "0.8", "1", "1.2", "1.4")
  for (k, lab) in ylabs2.enumerate() {
    draw.content(P(576, BY(k * 0.2)), anchor: "east", [#text(size: 10pt, lab)])
  }
  draw.content(P(786, 440), [#text(size: 11.5pt)[Pressure p [bar]]])
  draw.content(P(538, 233), rotate(-90deg, reflow: true)[#text(size: 11.5pt)[Normalized flux J/J#sub[wash] [-]]])

  // --- 面板角标 (b) ---
  draw.circle(P(528, 29), radius: 15 * u, fill: white, stroke: frame-stroke)
  draw.content(P(528, 30), [#text(weight: "bold", size: 12pt, style: "italic")[b]])

  // --- 面板 b 图例 ---
  draw.rect(P(605, 88), P(762, 190), radius: 12 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  let legrows = (
    ("Water", "diamond"),
    ("0.5 wt% H2O", "graycircle"),
    ("1.0 wt% H2O", "opencircle"),
    ("0.5 wt% HNTs", "graysquare"),
    ("1.0 wt% HNTs", "opensquare"),
  )
  for (i, row) in legrows.enumerate() {
    let yy = 104 + i * 19
    let kind = row.at(1)
    if kind == "diamond" { di(622, yy, filled: true, r: 5) }
    if kind == "graycircle" { draw.circle(P(622, yy), radius: 5 * u, fill: c-gray-fill, stroke: stroke(paint: c-ink, thickness: 1pt)) }
    if kind == "opencircle" { ci(622, yy, filled: false, r: 5) }
    if kind == "graysquare" { draw.rect(P(618, yy - 4.5), P(626, yy + 4.5), fill: c-gray-fill, stroke: stroke(paint: c-ink, thickness: 1pt)) }
    if kind == "opensquare" { sq(622, yy, filled: false, s: 4.5) }
    draw.content(P(640, yy), anchor: "west", [#text(size: 10.5pt, row.at(0))])
  }
})
