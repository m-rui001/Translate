// =====================================================================
// 图 5.5 —— 偏微分代数方程（PDAE）系统的离散化流程示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_5.png（1061×533 px）
//
// 画面元素：
//   * 上方 "Discretization System" 框：两个二阶差商近似公式（a 对 b、c）；
//   * 中间 "Transformation Specification" 框：变量与网格下标映射（C→a、x→b、
//     y→c 以及边界 x=0/1、y=0/1 对应的网格编号）；
//   * 下方左侧 "Original PDAE System" 框：原始二维 Laplace 型 PDAE 及边界条件；
//   * 下方右侧 "Discretized PDAE System" 框：离散化后的差分方程及边界条件；
//   * 三条箭头：离散系统 → 变换规范 → 原始系统 → 离散化系统。
//
// 坐标约定：沿用原图像素值（左上角原点，y 向下），经 P(x, y) 换算到 cm 画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：1061 : 533，宽 16 cm
#let u = 16 / 1061
#set page(width: 16cm, height: 533 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 颜色与线型（原图为纯黑白线稿）
#let c-ink = rgb("#231F20")
#let box-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let line-stroke = stroke(paint: c-ink, thickness: 1.0pt)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 圆角矩形框（像素坐标）
#let rounded-box(x0, y0, x1, y1, r: 10) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: box-stroke, radius: r * u)
}

// 实心箭头（自 a 指向 b，像素坐标）；hl 箭头长度、hw 半宽（像素）
#let arrow(a, b, hl: 15, hw: 9) = {
  let (ax, ay) = (a.at(0), a.at(1))
  let (bx, by) = (b.at(0), b.at(1))
  let dx = bx - ax
  let dy = by - ay
  let d = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / d, dy / d)
  let (px, py) = (-uy, ux)
  draw.line(P(a.at(0), a.at(1)), P(bx - ux * hl * 0.9, by - uy * hl * 0.9), stroke: line-stroke)
  draw.line(
    P(bx, by),
    P(bx - ux * hl + px * hw, by - uy * hl + py * hw),
    P(bx - ux * hl - px * hw, by - uy * hl - py * hw),
    close: true,
    fill: c-ink,
    stroke: none,
  )
}

// 英文标题（无衬线，左对齐/居中由 anchor 控制）
#let caption-text(x, y, body, size: 10.5pt, anchor: "north-west") = {
  draw.content(P(x, y), text(size: size, fill: c-ink, body), anchor: anchor)
}

// 数学公式：在像素位置放置行内/行间公式
#let formula(x, y, body, anchor: "north-west") = {
  draw.content(P(x, y), text(size: 8.2pt, body), anchor: anchor)
}

// ---------------------------------------------------------------------
// 框体
// ---------------------------------------------------------------------
#let draw-boxes() = {
  rounded-box(254, 41, 580, 179)   // 上：离散化系统
  rounded-box(254, 245, 462, 455)  // 中：变换规范
  rounded-box(12, 301, 226, 519)   // 左下：原始 PDAE 系统
  rounded-box(502, 324, 1048, 519) // 右下：离散化后的 PDAE 系统
}

// ---------------------------------------------------------------------
// 标题文字
// ---------------------------------------------------------------------
#let draw-titles() = {
  caption-text(256, 13, "Discretization System", size: 8.8pt)
  // 变换规范（两行，居中于箭头右侧）
  caption-text(368, 198, "Transformation", size: 8.8pt, anchor: "north")
  caption-text(368, 226, "Specification", size: 8.8pt, anchor: "north")
  // 原始 PDAE 系统（两行，左对齐）
  caption-text(17, 252, "Original PDAE", size: 8.8pt)
  caption-text(17, 277, "System", size: 8.8pt)
  // 离散化后的 PDAE 系统（单行）
  caption-text(505, 299, "Discretized PDAE System", size: 8.8pt)
  // 变换应用（两行，居中）
  caption-text(364, 462, "Transformation", size: 8.8pt, anchor: "north")
  caption-text(350, 495, "Application", size: 8.8pt, anchor: "north")
}

// ---------------------------------------------------------------------
// 公式内容
// ---------------------------------------------------------------------

// 上框：两个二阶导数差商近似
#let top-formulas() = {
  formula(416, 55, $ (∂^2 a)/(∂ b^2) = ((a_(i+1,j) + a_(i-1,j) - 2 dot a_(i,j)))/((b_(i+1) - b_(i-1)^2)) $, anchor: "north")
  formula(416, 112, $ (∂^2 a)/(∂ c^2) = ((a_(i,j+1) + a_(i,j-1) - 2 dot a_(i,j)))/((b_(j+1) - b_(j-1)^2)) $, anchor: "north")
}

// 中框：变量与边界下标映射（7 行）
#let middle-mappings() = {
  let rows = (
    (261, $C -> a$),
    (289, $x -> b$),
    (321, $y -> c$),
    (345, $x = 0 -> i = 0$),
    (372, $x = 1 -> i = N_i + 1$),
    (400, $y = 0 -> j = 0$),
    (428, $y = 1 -> j = N_j + 1$),
  )
  for (y, eq) in rows {
    formula(278, y, eq)
  }
}

// 左下框：原始 PDAE 方程及边界条件
#let left-formulas() = {
  formula(118, 331, $ (∂^2 C)/(∂ x^2) + (∂^2 C)/(∂ y^2) = 0 $, anchor: "north")
  formula(118, 384, $ C_|_(x=0, 0 <= y <= 1) = C_1 $, anchor: "north")
  formula(118, 412, $ C_|_(x=1, 0 <= y <= 1) = C_2 $, anchor: "north")
  formula(118, 440, $ C_|_(0 < x < 1, y=0) = C_3 $, anchor: "north")
  formula(118, 468, $ C_|_(0 < x < 1, y=1) = C_4 $, anchor: "north")
}

// 右下框：离散化后的差分方程及边界条件
#let right-formulas() = {
  formula(
    775,
    340,
    $ ((C_(i+1,j) + C_(i-1,j) - 2 dot C_(i,j)))/((x_(i+1) - x_(i-1)^2)) + ((C_(i,j+1) + C_(i,j-1) - 2 dot C_(i,j)))/((y_(j+1) - y_(j-1)^2)) = 0 $,
    anchor: "north",
  )
  formula(535, 398, $ C_(i=0,j) = C_1 $)
  formula(535, 426, $ C_(i=N_i+1,j) = C_2 $)
  formula(535, 454, $ C_(i,j=0) = C_3 $)
  formula(535, 482, $ C_(i,j=N_j+1) = C_4 $)
}

// ---------------------------------------------------------------------
// 箭头
// ---------------------------------------------------------------------
#let draw-arrows() = {
  // 离散化系统（顶框）→ 变换规范（中框）
  arrow((281.5, 178), (281.5, 245))
  // 原始 PDAE 系统（左框）→ 离散化后的 PDAE 系统（右框）
  arrow((225, 496.5), (502, 496.5))
}

// ---------------------------------------------------------------------
// 绘制入口
// ---------------------------------------------------------------------
#canvas({
  // 白色底：固定画布边界为整页
  draw.rect((0cm, 0cm), (16cm, -533 * u * 1cm), fill: white, stroke: none)

  draw-boxes()
  draw-arrows()
  draw-titles()

  top-formulas()
  middle-mappings()
  left-formulas()
  right-formulas()
})
