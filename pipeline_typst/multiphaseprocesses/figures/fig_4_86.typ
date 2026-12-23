// =====================================================================
// 图 4.86 —— 原图仅含一个圆角方框被裁切后留下的底边（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_86.png（1176×52 px）
//
// 原图是一张表/流程图最底部的狭窄横条：左右两条竖边（x = 450.5、789）
// 自画面上沿伸入，经约 8 px 圆角转为 y = 13.5 的底边横线。
// 图内无文字、无其他图形；这里按原图像素几何精确重绘该圆角框底边。
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1176 : 52，宽 24 cm
#let u = 24 / 1176
#set page(width: 24cm, height: 52 * u * 1cm, margin: 0pt)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 线条颜色与线宽（原图为约 1.5 px 的深灰线 → 0.9 pt）
#let c-ink = rgb("#2F2D2E")
#let outline = (paint: c-ink, thickness: 0.9pt, cap: "butt", join: "round")

// 底边圆角框的几何常量（px）
#let xl = 450.5 // 左侧竖边
#let xr = 789.0 // 右侧竖边
#let yb = 13.5  // 底边横线
#let r  = 8.0   // 圆角半径（圆心 y = yb - r = 5.5）

#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(1176, 52), fill: white, stroke: none)

  // 左侧竖边（自画面上沿伸入）
  draw.line(P(xl, 0), P(xl, yb - r), stroke: outline)
  // 左下圆角：以 (xl + r, yb - r) 为圆心，自 180° 到 270°（弧起点在左竖边末端）
  draw.arc(
    P(xl, yb - r),
    start: 180deg,
    stop: 270deg,
    radius: r * u,
    stroke: outline,
  )
  // 底部横线
  draw.line(P(xl + r, yb), P(xr - r, yb), stroke: outline)
  // 右下圆角：以 (xr - r, yb - r) 为圆心，自 270° 到 360°（弧起点在底边右端）
  draw.arc(
    P(xr - r, yb),
    start: 270deg,
    stop: 360deg,
    radius: r * u,
    stroke: outline,
  )
  // 右侧竖边（自画面上沿伸入）
  draw.line(P(xr, yb - r), P(xr, 0), stroke: outline)
})
