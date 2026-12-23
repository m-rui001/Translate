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
#set page(width: 20cm, height: 1159 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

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
  // 白色底板：固定画布为原图范围 (0,0)~(1056,1159)
  draw.rect(P(0, 0), P(1056, 1159), fill: white, stroke: none)

  // ===================================================================
  // 子图 (a) 吸附等温线
  // ===================================================================
  // --- 三条计算曲线（先画曲线，标记压在上面）---
  plot-fn(a-px, a-py, langmuir(2.115), 0, 1, c-red)
  plot-fn(a-px, a-py, langmuir(1.497), 0, 1, c-cyan)
  plot-fn(a-px, a-py, langmuir(1.090), 0, 1, c-ink)
  // --- 实验点 ---
  for (x, v) in a-black-pts { square(a-px(x), a-py(v), c-ink) }
  for (x, v) in a-cyan-pts  { square(a-px(x), a-py(v), c-cyan) }
  for (x, v) in a-red-pts { square(a-px(x), a-py(v), c-red) }
  // --- 坐标轴 ---
  let a-xt = ((0.0, true), (0.1, false), (0.2, true), (0.3, false), (0.4, true), (0.5, false),
    (0.6, true), (0.7, false), (0.8, true), (0.9, false), (1.0, true))
  let a-yt = ((0.0, true), (0.1, false), (0.2, true), (0.3, false), (0.4, true), (0.5, false),
    (0.6, true), (0.7, false), (0.8, true), (0.9, false), (1.0, true))
  axes(74, 510, 447, a-px, a-py, a-xt, a-yt)
  // --- 刻度数字 ---
  let a-labels = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    draw.content(P(a-px(k * 0.2), 466), text(size: 11pt, fill: c-ink)[#a-labels.at(k)], anchor: "center")
    draw.content(P(64, a-py(k * 0.2)), text(size: 11pt, fill: c-ink)[#a-labels.at(k)], anchor: "east")
  }
  // --- 轴标题 ---
  draw.content(P(26, 271), rotate(-90deg, text(size: 13pt, fill: c-ink)[$w_1^I$]), anchor: "center")
  draw.content(P(291, 497), text(size: 13pt, fill: c-ink)[$w_1^(II)$], anchor: "center")
  // --- 图例（右下）---
  legend-at(
    ((c-ink, [T=283.15 K]), (c-cyan, [T=293.15 K]), (c-red, [T=303.15 K])),
    338.5, 356, (281.5, 304.5, 327.5),
  )

  // ===================================================================
  // 子图 (b) 溶胀度 q
  // ===================================================================
  // --- 三条线性回归直线：x 范围 0.048 ~ 0.595 ---
  {
    let xa = 0.048
    let xb = 0.595
    // 由原图直线两端点反算：黑 y=1.2203→1.3513，青 y=1.155→1.2985，红 y=1.0923→1.216
    let lines = (
      (c-ink, 1.2203, 1.3513),
      (c-cyan, 1.1548, 1.2985),
      (c-red, 1.0923, 1.2160),
    )
    for (col, ya, yb) in lines {
      draw.line(P(b-px(xa), b-py(ya)), P(b-px(xb), b-py(yb)), stroke: stroke(paint: col, thickness: 1.5pt))
    }
  }
  // --- 实验点 ---
  for (x, v) in b-black-pts { square(b-px(x), b-py(v), c-ink) }
  for (x, v) in b-cyan-pts  { square(b-px(x), b-py(v), c-cyan) }
  for (x, v) in b-red-pts { square(b-px(x), b-py(v), c-red) }
  // --- 坐标轴 ---
  // x: 0..0.65，每 0.05 一条刻度，0.1 为主刻度
  let b-xt = ((0.00, true), (0.05, false), (0.10, true), (0.15, false), (0.20, true), (0.25, false),
    (0.30, true), (0.35, false), (0.40, true), (0.45, false), (0.50, true), (0.55, false),
    (0.60, true), (0.65, false))
  // y: 1.10..1.35，每 0.025 一条刻度，0.05 为主刻度
  let b-yt = ((1.10, true), (1.125, false), (1.15, true), (1.175, false), (1.20, true),
    (1.225, false), (1.25, true), (1.275, false), (1.30, true), (1.325, false), (1.35, true))
  axes(607, 1043, 447, b-px, b-py, b-xt, b-yt)
  // --- 刻度数字 ---
  let b-xlabels = ("0.0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6")
  for k in range(0, 7) {
    draw.content(P(b-px(k * 0.1), 466), text(size: 11pt, fill: c-ink)[#b-xlabels.at(k)], anchor: "center")
  }
  let b-ylabels = ("1.10", "1.15", "1.20", "1.25", "1.30", "1.35")
  for k in range(0, 6) {
    let v = 1.10 + k * 0.05
    draw.content(P(596, b-py(v)), text(size: 11pt, fill: c-ink)[#b-ylabels.at(k)], anchor: "east")
  }
  // --- 轴标题 ---
  draw.content(P(574, 271), rotate(-90deg, text(size: 15pt, fill: c-ink)[$q$]), anchor: "center")
  draw.content(P(803, 497), text(size: 13pt, fill: c-ink)[$w_1^I$], anchor: "center")
  // --- 图例（右下）---
  legend-at(
    ((c-ink, [T=283.15 K]), (c-cyan, [T=293.15 K]), (c-red, [T=303.15 K])),
    902, 919, (370.5, 393.5, 416.5),
  )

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

  // ===================================================================
  // 子图标识 (a) / (b)
  // ===================================================================
  panel-letter(30, 29, [a])
  panel-letter(559, 29, [b])

  // ===================================================================
  // 图注（英文原文，逐行重现；首行“Figure 3.28:”加粗）
  // ===================================================================
  {
    let cap = 12.2pt
    let lx = 15
    draw.content(
      P(lx, 558),
      text(size: cap, fill: c-ink, font: "Arial")[
        #text(weight: "bold")[Figure 3.28:] (a) Adsorption isotherms of the binary system n-octane – 2,2,4-trimethylpentane on
      ],
      anchor: "west",
    )
    draw.content(
      P(lx, 590),
      text(size: cap, fill: c-ink, font: "Arial")[activated carbon and (b) degree of swelling at different temperatures, where the experiments are],
      anchor: "west",
    )
    draw.content(
      P(lx, 622),
      text(size: cap, fill: c-ink, font: "Arial")[represented by symbols and the calculation results by lines. The lines were calculated by the],
      anchor: "west",
    )
    draw.content(
      P(lx, 657),
      text(size: cap, fill: c-ink, font: "Arial")[adsorption model. The mass fraction of activated carbon was always 0.4 [83].],
      anchor: "west",
    )
  }
})
