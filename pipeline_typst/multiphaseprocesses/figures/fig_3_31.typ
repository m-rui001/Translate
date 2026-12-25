// =====================================================================
// 图 3.31 —— 分配系数 K_x 随溶剂摩尔分数变化的实验与拟合曲线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_31.png（937×464 px）
//
// 画面结构：
//   (a) K_x 随乙腈摩尔分数 x_acetonitrile 的变化：
//       橙色三角 + 橙色拟合线（上支）、灰色方块 + 灰色拟合线（下支）；
//   (b) K_x 随 DMF 摩尔分数 x_DMF 的变化：
//       绿色星形、橙色三角、灰色方块三组数据与对应的三条衰减拟合线。
// 坐标换算：原图像素（左上原点、y 向下）→ P(x,y)；数据点由像素反算得到。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 24 / 937
#set page(width: 24cm, height: 464 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.58pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-orange = rgb("#FDBD29") // 橙色三角 / 橙色拟合线
#let c-green  = rgb("#89C763") // 绿色星形 / 绿色拟合线
#let c-gray   = rgb("#606060") // 灰色方块 / 灰色拟合线
#let c-ink    = rgb("#1A1A1A")

#let axis-stroke = stroke(paint: c-ink, thickness: 1.3pt)

// 两幅子图共用的坐标换算（a 图原点 x=67，b 图原点 x=535；y 轴 0 在 366）
//   y 方向：40.57 px / 单位；x 方向：750 px / 单位（0~0.5）
#let ya(y) = 366 - y * 40.57
#let xa(x) = 67 + x * 750
#let xb(x) = 535 + x * 750

// Catmull-Rom 样条（输入像素坐标点列，返回 P() 点数组）
#let spline(pts, seg: 14) = {
  let n = pts.len()
  let out = ()
  let at(i) = {
    if i < 0 { (2 * pts.at(0).at(0) - pts.at(1).at(0), 2 * pts.at(0).at(1) - pts.at(1).at(1)) }
    else if i >= n { (2 * pts.at(n - 1).at(0) - pts.at(n - 2).at(0), 2 * pts.at(n - 1).at(1) - pts.at(n - 2).at(1)) }
    else { pts.at(i) }
  }
  for k in range(0, n - 1) {
    let p0 = at(k - 1)
    let p1 = at(k)
    let p2 = at(k + 1)
    let p3 = at(k + 2)
    for j in range(0, seg) {
      let t = j / seg
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * ((2 * b) + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push(P(f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  let last = pts.at(n - 1)
  out.push(P(last.at(0), last.at(1)))
  out
}

// ---------------------------------------------------------------------
// 标记符号
// ---------------------------------------------------------------------

// 橙色实心三角形（黑边）：中心 (x, y) 为数据点，底边半宽 8 px，高 13 px
#let marker-triangle(x, y, col: c-orange) = draw.line(
  P(x - 8, y + 6.5),
  P(x + 8, y + 6.5),
  P(x, y - 7.5),
  close: true,
  fill: col,
  stroke: stroke(paint: c-ink, thickness: 1.1pt),
)

// 灰色实心方块（黑边，内部有一条浅色十字高光）：中心 (x, y)，边长 14 px
#let marker-square(x, y) = {
  draw.rect(P(x - 7, y - 7), P(x + 7, y + 7), fill: c-gray, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  // 方块内部的浅灰十字（原图方块内的反光纹理）
  draw.line(P(x - 6, y), P(x + 6, y), stroke: stroke(paint: rgb("#9A9A9A"), thickness: 0.9pt))
  draw.line(P(x, y - 6), P(x, y + 6), stroke: stroke(paint: rgb("#9A9A9A"), thickness: 0.9pt))
}

// 绿色实心五角星（黑边）：中心 (x, y)，外接圆半径 10 px
#let marker-star(x, y) = {
  let pts = ()
  for i in range(0, 10) {
    let ang = (-90 + i * 36) * 1deg
    let r = if calc.even(i) { 10 } else { 4.3 }
    pts.push(P(x + r * calc.cos(ang), y + r * calc.sin(ang)))
  }
  draw.line(..pts, close: true, fill: c-green, stroke: stroke(paint: c-ink, thickness: 1.0pt))
}

// 误差棒：竖直线 + 上下端帽，灰色细线。dy 为半高（数据单位），px 为单位换算
#let error-bar(x, y, dy) = {
  let y0 = ya(y - dy)
  let y1 = ya(y + dy)
  let s = stroke(paint: rgb("#7A7A7A"), thickness: 1.0pt)
  draw.line(P(x, y0), P(x, y1), stroke: s)
  draw.line(P(x - 8, y0), P(x + 8, y0), stroke: s)
  draw.line(P(x - 8, y1), P(x + 8, y1), stroke: s)
}

// 坐标框与刻度（两条子图共用）
//   x0：左边界像素；带标签的 x 轴刻度：主刻度 0.1（长 14 px）、次刻度 0.05（长 7 px）
//   y 轴：主刻度 0,2,4,6（长 15 px），次刻度 1,3,5,7（长 8 px）；刻度均向内
#let axes(x0, frame-w: 375) = {
  draw.rect(P(x0, 82), P(x0 + frame-w, 366), fill: none, stroke: axis-stroke)
  // x 刻度：0~0.5，每 0.05 一格
  for i in range(0, 11) {
    let x = x0 + i * 37.5
    let major = calc.even(i)
    let len = if major { 14 } else { 7 }
    draw.line(P(x, 82), P(x, 82 + len), stroke: axis-stroke)
    draw.line(P(x, 366), P(x, 366 - len), stroke: axis-stroke)
    if major {
      let lab = ("0", "0.1", "0.2", "0.3", "0.4", "0.5").at(calc.quo(i, 2))
      draw.content(P(x, 391), text(font: "Times New Roman", size: 10.74pt)[#lab], anchor: "center")
    }
  }
  // y 刻度：0~7，每 1 一格
  for i in range(0, 8) {
    let y = 366 - i * 40.57
    let major = calc.even(i)
    let len = if major { 15 } else { 8 }
    draw.line(P(x0, y), P(x0 + len, y), stroke: axis-stroke)
    draw.line(P(x0 + frame-w, y), P(x0 + frame-w - len, y), stroke: axis-stroke)
    if major {
      draw.content(P(x0 - 10, y), text(font: "Times New Roman", size: 10.74pt)[#{ i }], anchor: "east")
    }
  }
}

// 子图编号圆圈 + 斜体字母
#let panel-tag(x, y, label) = {
  draw.circle(P(x, y), radius: 20 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(x, y), text(font: "Times New Roman", style: "italic", weight: "bold", size: 10.74pt)[#label], anchor: "center")
}

// 轴标题 K_x（左上角，x 为下标）
#let y-label(x, y) = {
  draw.content(P(x, y), text(font: "Times New Roman", size: 12.63pt)[K#sub[x]], anchor: "west")
}

// =====================================================================
// (a) 乙腈体系
// =====================================================================
#let panel-a() = {
  axes(67)
  // 橙色拟合线（上支，近似直线）
  {
    let data = (
      (0.00, 4.42), (0.05, 4.50), (0.10, 4.57), (0.15, 4.70), (0.20, 4.79),
      (0.25, 4.87), (0.30, 5.00), (0.35, 5.14), (0.40, 5.26), (0.45, 5.41), (0.50, 5.53),
    ).map(((x, y)) => (xa(x), ya(y)))
    draw.line(..spline(data), stroke: stroke(paint: c-orange, thickness: 2.2pt))
  }
  // 灰色拟合线（下支，上凹曲线）
  {
    let data = (
      (0.00, 2.90), (0.05, 3.04), (0.10, 3.23), (0.15, 3.40), (0.20, 3.64),
      (0.25, 3.82), (0.30, 4.15), (0.35, 4.45), (0.40, 4.79), (0.45, 5.14), (0.50, 5.53),
    ).map(((x, y)) => (xa(x), ya(y)))
    draw.line(..spline(data), stroke: stroke(paint: c-gray, thickness: 2.2pt))
  }
  // 橙色三角数据点（带误差棒）
  for (x, y, dy) in ((0.128, 4.70, 0.20), (0.251, 5.59, 0.40), (0.371, 5.99, 0.50)) {
    error-bar(xa(x), y, dy)
    marker-triangle(xa(x), ya(y))
  }
  // 灰色方块数据点
  for (x, y) in ((0.125, 3.38), (0.251, 3.76), (0.381, 4.98)) {
    marker-square(xa(x), ya(y))
  }
  // 轴标题与编号
  y-label(12, 74)
  draw.content(P(253, 431), text(font: "Times New Roman", size: 12pt)[x#sub[乙腈]], anchor: "center")
  panel-tag(66, 30, "a")
}

// =====================================================================
// (b) DMF 体系
// =====================================================================
#let panel-b() = {
  axes(535)
  // 绿色拟合线（最上方，衰减最快）
  {
    let data = (
      (0.00, 5.55), (0.02, 4.78), (0.05, 3.83), (0.08, 3.09), (0.10, 2.67),
      (0.125, 2.30), (0.15, 1.89), (0.18, 1.55), (0.22, 1.20), (0.25, 0.95),
      (0.30, 0.68), (0.375, 0.42), (0.45, 0.30), (0.50, 0.27),
    ).map(((x, y)) => (xb(x), ya(y)))
    draw.line(..spline(data), stroke: stroke(paint: c-green, thickness: 2.2pt))
  }
  // 橙色拟合线（居中）
  {
    let data = (
      (0.00, 4.50), (0.02, 3.88), (0.05, 3.28), (0.08, 2.71), (0.10, 2.42),
      (0.125, 2.05), (0.15, 1.79), (0.18, 1.49), (0.22, 1.16), (0.25, 0.90),
      (0.30, 0.68), (0.375, 0.46), (0.45, 0.33), (0.50, 0.28),
    ).map(((x, y)) => (xb(x), ya(y)))
    draw.line(..spline(data), stroke: stroke(paint: c-orange, thickness: 2.2pt))
  }
  // 灰色拟合线（最下方）
  {
    let data = (
      (0.00, 2.85), (0.03, 2.50), (0.06, 2.15), (0.10, 1.75), (0.14, 1.42),
      (0.16, 1.27), (0.20, 1.04), (0.23, 0.90), (0.26, 0.78), (0.30, 0.63),
      (0.34, 0.52), (0.40, 0.42), (0.45, 0.34), (0.50, 0.29),
    ).map(((x, y)) => (xb(x), ya(y)))
    draw.line(..spline(data), stroke: stroke(paint: c-gray, thickness: 2.2pt))
  }

  // --- 三组数据点（自下而上绘制：方块 → 三角 → 星形，与原图叠放顺序一致）---
  for (x, y, dy) in ((0.131, 1.12, 0.12), (0.287, 0.44, 0.10), (0.373, 0.22, 0.08)) {
    error-bar(xb(x), y, dy)
    marker-square(xb(x), ya(y))
  }
  for (x, y, dy) in ((0.127, 1.73, 0.12), (0.253, 0.62, 0.08), (0.372, 0.48, 0.06)) {
    error-bar(xb(x), y, dy)
    marker-triangle(xb(x), ya(y))
  }
  for (x, y, dy) in ((0.120, 2.30, 0.15), (0.253, 0.90, 0.08), (0.365, 0.45, 0.06)) {
    error-bar(xb(x), y, dy)
    marker-star(xb(x), ya(y))
  }
  // 轴标题与编号
  y-label(481, 74)
  draw.content(P(721, 431), text(font: "Times New Roman", size: 12pt)[x#sub[DMF]], anchor: "center")
  panel-tag(535, 30, "b")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(937, 464), fill: white, stroke: none)
  panel-a()
  panel-b()
})
