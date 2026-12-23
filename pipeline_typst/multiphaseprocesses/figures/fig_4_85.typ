// =====================================================================
// 图 4.85 —— 油相（十三醛）的临界胶束浓度（cmc）散点/趋势图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_85.png（403×245 px）
//
// 本图是原书大幅曲线的局部裁切：只保留纵轴 22.5–24.5 一段与标题，
// 横轴标签在裁切范围之外，因此本图只画可见部分（与原件一致）。
//
// 绘制约定：坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 换算为
// 画布坐标（cm，y 向上）；配色、线型、标记形状均与原图逐项对应。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 403 : 245，宽 12 cm
#let W = 403
#let H = 245
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
// 原图使用无衬线字体（Helvetica/Arial）
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20") // 数据线、标记、坐标轴
#let c-grid = rgb("#B5B4B4") // 浅灰网格线
#let ink-stroke = stroke(paint: c-ink, thickness: 1.1pt)
#let axis-stroke = stroke(paint: c-ink, thickness: 1.2pt)
#let grid-stroke = stroke(paint: c-grid, thickness: 0.9pt)
#let cap-w = 7.5              // 误差棒端帽半宽（原图像素）

// ---------------------------------------------------------------------
// 坐标换算：纵轴网格线（原图像素）
//   24.5 → y = 50.5（上边框黑线）
//   24.0 → y = 91.0，23.5 → y = 132.5，23.0 → y = 174.0，22.5 → y = 215.5
// 每 0.5 个单位约 41.25 px；线性换算供标注位置使用。
// ---------------------------------------------------------------------
#let y-of(v) = 50.5 + (24.5 - v) / 0.5 * 41.25
#let grid-ys = (91.0, 132.5, 174.0, 215.5)
#let grid-xs = (190.5, 302.0) // 竖向网格线（原图无可见的 x 刻度文字）
#let y-ticks = (("24.5", 50.5), ("24.0", 91.0), ("23.5", 132.5), ("23.0", 174.0), ("22.5", 215.5))

// ---------------------------------------------------------------------
// 基础绘制助手
// ---------------------------------------------------------------------

// 纵向误差棒：竖线 + 上下端帽（端帽为水平短线）
#let err-y(x, y, hy, half-cap: cap-w) = {
  draw.line(P(x, y - hy), P(x, y + hy), stroke: ink-stroke)
  for yy in (y - hy, y + hy) {
    draw.line(P(x - half-cap, yy), P(x + half-cap, yy), stroke: ink-stroke)
  }
}

// 标记：叉号 ×（伴随纵向误差棒）
#let mark-x(x, y, hy: 3.6) = {
  err-y(x, y, hy)
  let r = 3.2
  draw.line(P(x - r, y - r), P(x + r, y + r), stroke: ink-stroke)
  draw.line(P(x - r, y + r), P(x + r, y - r), stroke: ink-stroke)
}

// 标记：空心圆（白底遮住误差棒中段，再描圆环）
#let mark-circle(x, y, hy: 4.2) = {
  err-y(x, y, hy, half-cap: 5.5)
  draw.circle(P(x, y), radius: 4.2 * u, fill: white, stroke: ink-stroke)
}

// 标记：星号 *（三条交叉线，伴随纵向误差棒）
#let mark-star(x, y, hy: 4.2) = {
  err-y(x, y, hy, half-cap: 5.5)
  let r = 4.4
  for a in (0deg, 60deg, 120deg) {
    let (dx, dy) = (r * calc.cos(a), r * calc.sin(a))
    draw.line(P(x - dx, y + dy), P(x + dx, y - dy), stroke: ink-stroke)
  }
}

// ---------------------------------------------------------------------
// 画布：白底 → 网格 → 坐标轴 → 趋势线 → 数据点 → 文字
// ---------------------------------------------------------------------
#canvas({
  // 铺满整页的白底（固定画布边界）
  draw.rect((0cm, 0cm), (12cm, -H * u * 1cm), fill: white, stroke: none)

  // ---- 网格线（浅灰）----
  for yy in grid-ys {
    draw.line(P(78.5, yy), P(W, yy), stroke: grid-stroke)
  }
  for xx in grid-xs {
    draw.line(P(xx, 46), P(xx, H), stroke: grid-stroke)
  }

  // ---- 坐标轴：左侧纵轴、顶部横轴（原图下边框被裁掉）----
  draw.line(P(78.5, 50.5), P(78.5, H), stroke: axis-stroke)
  draw.line(P(78.5, 50.5), P(W, 50.5), stroke: axis-stroke)
  // 纵轴线在每格处的小刻度（向左 6 px）
  for (_, yy) in y-ticks {
    draw.line(P(78.5, yy), P(72.5, yy), stroke: axis-stroke)
  }

  // ---- 趋势线 ----
  // ① 上方实线：× 系列（自左轴 (80, 68.7) 向右下至 (303, 131.6)）
  draw.line(P(80, 68.7), P(303, 131.6), stroke: ink-stroke)
  // ② 长虚线：空心圆系列（自左轴 (80, 135.7) 至 (315, 213.0)）
  draw.line(P(80, 135.7), P(315, 213.0), stroke: (paint: c-ink, thickness: 1.1pt, dash: (array: (12pt, 4.2pt), phase: 0pt)))
  // ③ 点线（上支）：自左轴 (78, 206) 缓降至 (232, 227.5)，随后水平延伸至 x≈356
  draw.line(P(78, 206), P(232, 227.5), stroke: (paint: c-ink, thickness: 1.0pt, dash: (array: (2.4pt, 4.2pt), phase: 0pt)))
  draw.line(P(232, 227.5), P(356, 227.5), stroke: (paint: c-ink, thickness: 1.0pt, dash: (array: (2.4pt, 4.2pt), phase: 0pt)))
  // ④ 点线（下支）：自 (174, 223) 斜下至 (303, 242.5)，在底边被裁断
  draw.line(P(174, 223), P(303, 242.5), stroke: (paint: c-ink, thickness: 1.0pt, dash: (array: (2.4pt, 4.2pt), phase: 0pt)))

  // ---- 水平参考短线 ----
  // 右侧 23.6 附近的实线（x 247→356, y 122.8）
  draw.line(P(246, 123), P(349, 123), stroke: ink-stroke)
  // 中下部的点划线（x 175→288, y 183.0）
  draw.line(P(175, 183.0), P(288, 183.0), stroke: (paint: c-ink, thickness: 1.1pt, dash: (array: (11.5pt, 3.4pt, 1.8pt, 3.4pt), phase: 0pt)))
  // 空心圆系列右侧的实线段（x 290→355, y 183.5）
  draw.line(P(291, 183.5), P(349, 183.5), stroke: ink-stroke)

  // ---- 数据系列 A：叉号 ×（五组：左轴、中段各点、右侧密集点）----
  // 左轴上的点（y≈59，位于 24.5 网格线下方）
  mark-x(80, 59.0, hy: 5.0)
  mark-x(135, 89.3, hy: 5.0)
  mark-x(173.5, 106.5, hy: 3.8)
  mark-x(246.5, 108.0, hy: 3.8)
  mark-x(301.0, 124.5, hy: 5.0)
  mark-x(320.0, 122.5, hy: 3.8)
  mark-x(341.0, 122.5, hy: 3.8)

  // ---- 数据系列 B：空心圆（4 个位于左半，3 个位于右侧同一高度）----
  mark-circle(80, 136.0, hy: 5.0)
  mark-circle(135, 155.0, hy: 4.2)
  mark-circle(174, 166.0, hy: 4.2)
  mark-circle(302, 183.5, hy: 4.2)
  mark-circle(320.5, 183.5, hy: 4.2)
  mark-circle(341, 183.5, hy: 4.2)

  // ---- 数据系列 C：星号 *（2 个位于左半、3 个位于右下同一高度）----
  mark-star(135.5, 215.5, hy: 4.5)
  mark-star(174.5, 222.0, hy: 4.5)
  mark-star(302, 226.5, hy: 4.5)
  mark-star(320.5, 226.5, hy: 4.5)
  mark-star(341, 226.5, hy: 4.5)

  // ---- 文字 ----
  // 标题：基线置于绘图区上方居中位置
  draw.content(P(235.5, 24), anchor: "center",
    text(size: 19.3pt, fill: c-ink, "cmc for Oil Phase w tridecanal"))
  // 纵轴刻度标签：右对齐于纵轴左侧 21 px 的竖线上
  for (v, yy) in y-ticks {
    draw.content(P(57, yy + 3.5), anchor: "east",
      text(size: 19pt, fill: c-ink, v))
  }
})
