// =====================================================================
// 图 3.28/3.29 —— 二元体系吸附等温线与溶胀度（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_29.png（1056×1159 px）
//
// 包含三幅子图与图注：
//   (a) 吸附等温线：w''_1 随 w'_1 变化，三种温度（283.15/293.15/303.15 K），
//       符号为实验点、实线为吸附模型计算曲线（Langmuir 型 y=(1+b)x/(1+bx)）；
//   (b) 溶胀度 q 随 w_I_1 变化，同一组温度，实线为线性回归；
//   (c) 三种吸附剂（活性炭 / 硅胶 / 沸石）的吸附等温线对比；
//   图注为原图底部的英文说明文字（逐行重现）。
//
// 坐标换算：像素坐标（左上原点，y 向下）→ P(x, y)（cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1056×1159，宽 20 cm
#let u = 20 / 1056
#set page(width: 20cm, height: (1159 - 718) * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -(y - 718) * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#222222") // 坐标轴、曲线、文字、黑方块
#let c-cyan = rgb("#0EAEE5") // 293.15 K / 硅胶：青蓝方块与曲线
#let c-red  = rgb("#ED1C24") // 303.15 K / 沸石：红方块与曲线

// ---------------------------------------------------------------------
// 通用基础图形
// ---------------------------------------------------------------------
// 方块标记（边长 8 px，中心在数据点）
#let square(px, py, col) = draw.rect(
  P(px - 4, py - 4),
  P(px + 4, py + 4),
  fill: col,
  stroke: none,
)

// 由像素坐标点列画曲线
#let polyline(pts, col, w: 1.5pt) = {
  let q = ()
  for (x, y) in pts { q.push(P(x, y)) }
  draw.line(..q, stroke: stroke(paint: col, thickness: w))
}

// 采样函数曲线：px(x) 与 py(v) 为数据→像素换算，v(x) 为函数值
#let plot-fn(px, py, fn, x0, x1, col, step: 0.01, w: 1.5pt) = {
  let pts = ()
  let x = x0
  while x <= x1 + 1e-9 {
    pts.push((px(x), py(fn(x))))
    x += step
  }
  polyline(pts, col, w: w)
}

// 线性坐标轴（只画左轴与底轴 + 外向刻度线）
//   px / py：数据→像素换算函数；xticks / yticks：刻度数组 (值, 是否主刻度)
#let axes(x0, x1, y1, px, py, xticks, yticks) = {
  let tick-w = stroke(paint: c-ink, thickness: 1pt)
  // 左轴与底轴（L 形）
  draw.line(P(x0, py(yticks.last().at(0))), P(x0, y1), P(x1, y1),
    stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // X 轴刻度（向下，向外）
  for (v, major) in xticks {
    let len = if major { 8 } else { 4 }
    draw.line(P(px(v), y1), P(px(v), y1 + len), stroke: tick-w)
  }
  // Y 轴刻度（向左，向外）
  for (v, major) in yticks {
    let len = if major { 8 } else { 4 }
    draw.line(P(x0, py(v)), P(x0 - len, py(v)), stroke: tick-w)
  }
}

// 圈号子图标识（a / b）：黑色细圆圈 + 粗斜体字母
#let panel-letter(cx, cy, body) = {
  draw.circle(P(cx, cy), radius: 18 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.5pt))
  draw.content(P(cx, cy), text(weight: "bold", style: "italic", size: 14pt, fill: c-ink, body), anchor: "center")
}

// 图例：按显式 y 列表逐行绘制（方块 + 文字），方块在 mx、文字左对齐于 tx
#let legend-at(rows, mx, tx, ys) = {
  for (i, (col, body)) in rows.enumerate() {
    let y = ys.at(i)
    square(mx, y, col)
    draw.content(P(tx, y + 1), text(size: 11pt, fill: c-ink, body), anchor: "west")
  }
}

// =====================================================================
// 子图 (a)：坐标换算与数据
// =====================================================================
#let a-px(x) = 74 + 436 * x        // x ∈ [0,1] → 像素 74..510
#let a-py(v) = 447 - 351 * v       // v ∈ [0,1] → 像素 447..96

#let a-black-pts = ((0.166, 0.363), (0.364, 0.554), (0.467, 0.637), (0.574, 0.708), (0.786, 0.862))
#let a-cyan-pts = ((0.171, 0.383), (0.374, 0.540), (0.470, 0.664), (0.572, 0.755), (0.784, 0.886))
#let a-red-pts = ((0.173, 0.463), (0.370, 0.660), (0.474, 0.724), (0.574, 0.799), (0.792, 0.869))

// 曲线模型：y = (1+b)x / (1+b·x)，b 由原图曲线最小二乘拟合
#let langmuir(b) = (x => (1 + b) * x / (1 + b * x))

// =====================================================================
// 子图 (b)：坐标换算与数据
// =====================================================================
#let b-px(x) = 607 + 670 * x       // x ∈ [0,0.65] → 像素 607..1042.5
#let b-py(v) = 412 - (v - 1.10) / 0.05 * 58.6 // 1.10 → 412；每 0.05 为 58.6 px

#let b-black-pts = ((0.120, 1.259), (0.240, 1.290), (0.299, 1.284), (0.356, 1.298), (0.477, 1.305))
#let b-cyan-pts = ((0.119, 1.214), (0.239, 1.232), (0.297, 1.229), (0.358, 1.231), (0.476, 1.239))
#let b-red-pts = ((0.120, 1.146), (0.240, 1.156), (0.299, 1.165), (0.357, 1.164), (0.477, 1.165))

// =====================================================================
// 子图 (c)：坐标换算与数据
// =====================================================================
#let c-px(x) = 109 + 436 * x        // x ∈ [0,1] → 像素 109..545
#let c-py(v) = 1079 - 321 * v       // v ∈ [0,1.1] → 像素 1079..726

#let c-black-pts = ((0.172, 0.383), (0.378, 0.545), (0.475, 0.664), (0.576, 0.755), (0.789, 0.883))
#let c-cyan-pts = ((0.209, 0.204), (0.407, 0.385), (0.503, 0.500), (0.607, 0.587), (0.812, 0.776))
#let c-red-pts = ((0.016, 0.844), (0.209, 1.003), (0.344, 0.988), (0.477, 0.995), (0.743, 0.989))

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布为当前图范围 (0,718)~(1056,1159)
  draw.rect(P(0, 718), P(1056, 1159), fill: white, stroke: none)

  // ===================================================================
  // 子图 (c) 三种吸附剂的等温线对比
  // ===================================================================
  // --- 三条曲线 ---
  // 沸石（红）：y = 1 − 0.02·(1−x)^7.6，从 x=0.028 画到 1
  plot-fn(c-px, c-py, (x => 1 - 0.02 * calc.pow(1 - x, 7.6)), 0.028, 1, c-red)
  // 活性炭（黑）：三次多项式拟合 y = 0.9927x³ − 2.3215x² + 2.3218x + 0.012
  plot-fn(c-px, c-py, (x => 0.9927 * x * x * x - 2.3215 * x * x + 2.3218 * x + 0.012), 0, 1, c-ink)
  // 硅胶（青蓝）：对角线 y = x
  plot-fn(c-px, c-py, (x => x), 0, 1, c-cyan)
  // --- 实验点 ---
  for (x, v) in c-black-pts { square(c-px(x), c-py(v), c-ink) }
  for (x, v) in c-cyan-pts  { square(c-px(x), c-py(v), c-cyan) }
  for (x, v) in c-red-pts { square(c-px(x), c-py(v), c-red) }
  // --- 坐标轴 ---
  let c-xt = ((0.0, true), (0.1, false), (0.2, true), (0.3, false), (0.4, true), (0.5, false),
    (0.6, true), (0.7, false), (0.8, true), (0.9, false), (1.0, true))
  let c-yt = ((0.0, true), (0.1, false), (0.2, true), (0.3, false), (0.4, true), (0.5, false),
    (0.6, true), (0.7, false), (0.8, true), (0.9, false), (1.0, true), (1.1, false))
  axes(109, 545, 1079, c-px, c-py, c-xt, c-yt)
  // --- 刻度数字 ---
  let c-labels = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    draw.content(P(c-px(k * 0.2), 1098), text(size: 11pt, fill: c-ink)[#c-labels.at(k)], anchor: "center")
    draw.content(P(98, c-py(k * 0.2)), text(size: 11pt, fill: c-ink)[#c-labels.at(k)], anchor: "east")
  }
  // --- 轴标题 ---
  draw.content(P(28, 856), rotate(-90deg, text(size: 13pt, fill: c-ink)[$w_1^I$]), anchor: "center")
  draw.content(P(301, 1133), text(size: 13pt, fill: c-ink)[$w_1^(II)$], anchor: "center")
  // --- 图例（右下）---
  legend-at(
    ((c-ink, [activated carbon]), (c-cyan, [silica gel]), (c-red, [zeolite])),
    366, 389, (965, 991.5, 1018),
  )

})
