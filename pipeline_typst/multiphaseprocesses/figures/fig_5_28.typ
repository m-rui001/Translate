// =====================================================================
// 图 5.28 —— 两种采样策略下 MisC 随训练样本量的收敛对比（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_28.png（675×516 px）
//
// 图面要素：
//   * 横轴：训练样本量（training sample size），线性刻度 0 ~ 1500；
//   * 纵轴：MisC，对数刻度（主刻度 10^-1，上方为 0.2 附近，下方到约 0.011）；
//   * 红色圆点 + 实线：拉丁超立方采样（LHS）；
//   * 青色星号 + 虚线：自适应采样（Adaptive）；
//   * 各数据点带竖向误差棒，背景为灰色虚线网格。
// 所有坐标直接采用原图像素值（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：675 : 516，宽 24 cm
#let u = 24 / 675
#set page(width: 24cm, height: 516 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#221F20") // 坐标框、刻度与文字
#let c-red  = rgb("#ED1C24") // LHS 曲线与误差棒
#let c-cyan = rgb("#0EAEE5") // Adaptive 曲线与误差棒
#let c-grid = rgb("#C2C4C6") // 实线网格（10^-1 水平线、两条竖向网格线）
#let c-dash = rgb("#D2D4D6") // 虚线网格（次刻度对数网格线）

// 线型
#let frame-st  = stroke(paint: c-ink, thickness: 2pt)
#let curve-st  = stroke(paint: c-red, thickness: 1.9pt)
#let dash-st   = stroke(paint: c-cyan, thickness: 1.9pt, dash: (7pt, 6pt))
#let err-red   = stroke(paint: c-red, thickness: 1.5pt)
#let err-cyan  = stroke(paint: c-cyan, thickness: 1.5pt)
#let grid-solid = stroke(paint: c-grid, thickness: 1.2pt)
#let grid-dash  = stroke(paint: c-dash, thickness: 1.1pt, dash: (4pt, 4pt))

// 绘图区（原图像素）：左 92、右 635、上 12、下 436
#let x0 = 92
#let x1 = 635
#let y0 = 12
#let y1 = 436

// 对数网格线位置（原图像素 y）：对应 10^-1 主刻度及其次刻度
#let y-major = 114.5
#let y-minor = (130, 147, 167, 189, 216, 249, 291, 351)
// X 方向两条竖向网格线（500 与 1000 样本）
#let x-grid = (273, 454)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 红色圆点标记（白底红边圆环）
#let red-marker(x, y) = draw.circle(P(x, y), radius: 6.3 * u, fill: white, stroke: stroke(paint: c-red, thickness: 1.8pt))

// 青色星号标记（竖直 + 水平 + 两条对角线，共 4 条线）
#let cyan-marker(x, y) = {
  let r = 7.5
  for (dx, dy) in ((1, 0), (0, 1), (0.707, 0.707), (0.707, -0.707)) {
    draw.line(
      P(x - dx * r, y - dy * r),
      P(x + dx * r, y + dy * r),
      stroke: stroke(paint: c-cyan, thickness: 1.7pt),
    )
  }
}

// 误差棒：竖线 + 上下两条水平端帽（帽宽 15 px）
#let error-bar(x, yt, yb, st) = {
  draw.line(P(x, yt), P(x, yb), stroke: st)
  let cap = 7.5
  draw.line(P(x - cap, yt), P(x + cap, yt), stroke: st)
  draw.line(P(x - cap, yb), P(x + cap, yb), stroke: st)
}

// ---------------------------------------------------------------------
// 数据（原图像素坐标，逐点由原图读出）
//   每项为 (x, y, 误差棒上端 y, 误差棒下端 y)
// ---------------------------------------------------------------------
#let lhs-data = (
  (101, 128, 88, 152),
  (112, 150, 65, 177),
  (127, 180, 117, 204),
  (141, 213, 168, 228),
  (160, 238, 220, 260),
  (188, 275, 235, 291),
  (226, 294, 251, 300),
  (280, 301, 284, 337),
  (357, 362, 351, 373),
  (462, 382, 380, 398),
  (610, 390, 384, 412),
)

#let adaptive-data = (
  (102, 127, 104, 191),
  (106, 147, 128, 196),
  (110, 174, 150, 229),
  (117, 210, 178, 276),
  (127, 239, 216, 287),
  (141, 267, 229, 314),
  (160, 280, 261, 337),
  (188, 315, 292, 365),
  (226, 342, 301, 401),
  (280, 374, 343, 401),
  (357, 400, 389, 408),
  (462, 407, 399, 414),
  (609, 422, 408, 436),
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：把画布边界固定为原图范围 (0,0)~(675,516)
  draw.rect(P(0, 0), P(675, 516), fill: white, stroke: none)

  // ---------------- 背景网格 ----------------
  // 10^-1 主网格线（实线）及两条竖向网格线（实线）
  draw.line(P(x0, y-major), P(x1, y-major), stroke: grid-solid)
  for x in x-grid {
    draw.line(P(x, y0), P(x, y1), stroke: grid-solid)
  }
  // 次刻度虚线网格
  for y in y-minor {
    draw.line(P(x0, y), P(x1, y), stroke: grid-dash)
  }
  // 左侧坐标轴上的次刻度短线（朝外一小段，原图左轴内侧亦有；此处画在内侧）
  for y in y-minor {
    draw.line(P(x0, y), P(x0 + 6, y), stroke: stroke(paint: c-ink, thickness: 2pt))
    draw.line(P(x1 - 6, y), P(x1, y), stroke: stroke(paint: c-ink, thickness: 2pt))
  }

  // ---------------- 数据曲线（先画线，后画标记） ----------------
  // LHS：红色实线依次连接各点
  for i in range(1, lhs-data.len()) {
    let (xa, ya, _, _) = lhs-data.at(i - 1)
    let (xb, yb, _, _) = lhs-data.at(i)
    draw.line(P(xa, ya), P(xb, yb), stroke: curve-st)
  }
  // Adaptive：青色虚线连接各点
  for i in range(1, adaptive-data.len()) {
    let (xa, ya, _, _) = adaptive-data.at(i - 1)
    let (xb, yb, _, _) = adaptive-data.at(i)
    draw.line(P(xa, ya), P(xb, yb), stroke: dash-st)
  }

  // ---------------- 误差棒与数据标记 ----------------
  for (x, y, yt, yb) in lhs-data {
    error-bar(x, yt, yb, err-red)
    red-marker(x, y)
  }
  for (x, y, yt, yb) in adaptive-data {
    error-bar(x, yt, yb, err-cyan)
    cyan-marker(x, y)
  }

  // ---------------- 坐标框（覆盖在曲线之上；原图无顶边） ----------------
  draw.line(P(x0, y0), P(x0, y1), stroke: frame-st)
  draw.line(P(x1, y0), P(x1, y1), stroke: frame-st)
  draw.line(P(x0, y1), P(x1, y1), stroke: frame-st)

  // ---------------- 坐标轴刻度与文字 ----------------
  // 横轴主刻度：0、500、1000、1500（位于 x = 92, 273, 454, 635）
  for (x, lab) in ((92, "0"), (273, "500"), (454, "1000"), (635, "1500")) {
    draw.line(P(x, y1), P(x, y1 + 7), stroke: stroke(paint: c-ink, thickness: 2pt))
    draw.content(P(x, 448), text(size: 18pt, fill: c-ink, lab), anchor: "north")
  }
  // 横轴标题
  draw.content(P(362, 481), text(size: 18pt, fill: c-ink)[training sample size], anchor: "north")

  // 纵轴主刻度 10^-1（右对齐于坐标框左侧）
  draw.line(P(x0 - 7, y-major), P(x0, y-major), stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.content(P(x0 - 6, y-major), text(size: 18pt, fill: c-ink)[10#super[−1]], anchor: "east")

  // 纵轴标题（旋转 90°，自下而上阅读）
  draw.content(
    P(23, 224),
    rotate(-90deg, reflow: true, text(size: 20pt, fill: c-ink)[MisC]),
    anchor: "center",
  )

  // ---------------- 图例（右上角圆角框） ----------------
  draw.rect(
    P(465, 27),
    P(620, 83),
    radius: 7 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.5pt),
  )
  // LHS：红线 + 圆环 + 文字
  draw.line(P(470, 42), P(515, 42), stroke: stroke(paint: c-red, thickness: 1.5pt))
  draw.circle(P(493, 42), radius: 6.3 * u, fill: white, stroke: stroke(paint: c-red, thickness: 1.6pt))
  draw.content(P(520, 42), text(size: 19pt, fill: c-ink)[LHS], anchor: "west")
  // Adaptive：青线 + 星号 + 文字
  draw.line(P(470, 67), P(515, 67), stroke: stroke(paint: c-cyan, thickness: 1.5pt))
  {
    let (cx, cy) = (493, 67)
    let r = 7
    for (dx, dy) in ((1, 0), (0, 1), (0.707, 0.707), (0.707, -0.707)) {
      draw.line(P(cx - dx * r, cy - dy * r), P(cx + dx * r, cy + dy * r), stroke: stroke(paint: c-cyan, thickness: 1.6pt))
    }
  }
  draw.content(P(520, 67), text(size: 19pt, fill: c-ink)[Adaptive], anchor: "west")
})
