// =====================================================================
// 图 3.4 —— 液–液相平衡温度与组成的关系（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_4.png（1050×347 px）
//
// 三个子图（a，b，c）：
//   (a) 1-十二烯（w_1-dodecene）体系：较低温的拱形两相区曲线；
//   (b) 正癸烷（w_n-decane）体系：拱形曲线 + 平台区（方块/圆点/三角）；
//   (c) 正十二烷（w_n-dodecane）体系：高温对称拱形曲线（约 110 ℃）。
// 纵轴 T / °C（范围 10–130 ℃，刻度 20–120），横轴为质量分数 0–1。
// 图中曲线与散点为手工拟合/取点所得，位置与原图一致。
// 坐标沿用原图像素值（左上原点，y 向下），经 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：按原图 1050:347 比例，宽 21 cm
#let u = 21 / 1050
#set page(width: 21cm, height: 347 * u * 1cm, margin: 0pt, background: rect(width: 100%, height: 100%, fill: white))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-yellow = rgb("#F8B828") // 黄色三角
#let c-gray   = rgb("#6E6E76") // 灰色方块
#let c-dark   = rgb("#3C3C44") // 深灰圆点
#let c-ink    = rgb("#1A1A1A") // 坐标轴/文字
#let c-curve  = rgb("#2A2A2A") // 拟合曲线

// 绘图区几何常量（三个面板共用同一尺度）
#let side-top = 76    // 图框上边 y
#let side-bot = 279   // 图框下边 y（T = 10 ℃）
#let t20-y    = 262   // T = 20 ℃ 所在 y
#let px-per-t = 1.7   // 每 1 ℃ 对应的像素
#let plot-w   = 269   // 图框宽度（w: 0 → 1）
// 温度 T → 原图 y 像素
#let ty(t) = t20-y - (t - 20) * px-per-t
// 组成 w（0~1）+ 面板左边界 x0 → 画布坐标
#let pt(x0, w, t) = P(x0 + plot-w * w, ty(t))

// 平滑曲线：给定 (w, T) 控制点，用 Catmull–Rom 样条采样后连线
#let curve(x0, pts, n: 14) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, pts.len() - 1))
    for k in range(n + 1) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      // Catmull–Rom 基函数
      let w = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * s + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * s2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * s3)
      let t = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * s + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * s2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * s3)
      out.push((w, t))
    }
  }
  draw.line(..out.map(p => pt(x0, p.at(0), p.at(1))), stroke: stroke(paint: c-curve, thickness: 1.5pt), fill: none)
}

// 数据点标记
#let tri(x0, w, t) = {
  let (x, y) = pt(x0, w, t)
  let s = 7.2 * u
  draw.line((x, y + s), (x - s, y - s * 0.8), (x + s, y - s * 0.8), close: true, fill: c-yellow, stroke: stroke(paint: c-ink, thickness: 0.7pt))
}
#let sq(x0, w, t, size: 5.4) = {
  let (x, y) = pt(x0, w, t)
  let s = (size + 1.4) * u
  draw.rect((x - s, y - s), (x + s, y + s), fill: c-gray, stroke: stroke(paint: c-ink, thickness: 0.7pt))
}
#let dot(x0, w, t, size: 6.0) = {
  let (x, y) = pt(x0, w, t)
  draw.circle((x, y), radius: size * u, fill: c-dark, stroke: stroke(paint: c-ink, thickness: 0.7pt))
}

// 图框 + 刻度（面板左边界 x0）
#let frame(x0, xlabel) = {
  draw.rect(P(x0, side-top), P(x0 + plot-w, side-bot), stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: none)
  // 纵轴主刻度（20~120 ℃，步长 20）与标签
  for t in range(20, 121, step: 20) {
    let y = ty(t)
    draw.line(P(x0, y), P(x0 + 7, y), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.content(P(x0 - 6, y), box(inset: 0pt, text(size: 9pt, fill: c-ink, str(t))), anchor: "east")
  }
  // 纵轴次刻度（每 5 ℃，仅 10~130 范围内）
  for t in range(10, 131, step: 5) {
    if calc.rem(t, 20) != 0 {
      let y = ty(t)
      draw.line(P(x0, y), P(x0 + 3.5, y), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 横轴主刻度（0.2 步长）与标签
  for k in range(1, 6) {
    let w = k * 0.2
    let x = x0 + plot-w * w
    draw.line(P(x, side-bot), P(x, side-bot - 7), stroke: stroke(paint: c-ink, thickness: 1.1pt))
    draw.content(P(x, side-bot + 18), box(inset: 0pt, align(center, text(size: 9pt, fill: c-ink, ("0.2", "0.4", "0.6", "0.8", "1").at(k - 1)))))
  }
  // 横轴次刻度（每 0.05）
  for k in range(0, 21) {
    if calc.rem(k, 4) != 0 {
      let x = x0 + plot-w * (k * 0.05)
      draw.line(P(x, side-bot), P(x, side-bot - 3.5), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 原点 0 标签
  draw.content(P(x0, side-bot + 18), box(inset: 0pt, align(center, text(size: 9pt, fill: c-ink, [0]))))
  // 横轴标题
  draw.content(P(x0 + plot-w / 2, side-bot + 46), box(inset: 0pt, align(center, text(size: 9pt, fill: c-ink, xlabel))))
  // 纵轴标题 T / °C（图框左上方；左对齐避免超出页面左缘）
  draw.content(P(x0 - 60, 68), anchor: "west", box(inset: 0pt, text(size: 10pt, fill: c-ink, [T / °C])))
}

// 面板编号（带圈斜体字母）
#let panel-label(ch, x, y) = {
  draw.circle(P(x, y), radius: 17 * u, stroke: stroke(paint: c-ink, thickness: 1.1pt), fill: none)
  draw.content(P(x, y), box(inset: 0pt, text(style: "italic", weight: "bold", size: 15pt, fill: c-ink, ch)))
}

#canvas({
  // 铺满整页的白色矩形，固定画布边界
  draw.rect(P(0, 0), P(1050, 347), fill: white, stroke: none)

  // ===================================================================
  // (a) 1-十二烯体系：x0 = 68
  // ===================================================================
  let xa = 68
  frame(xa, [w#sub[1-十二烯]])
  panel-label([a], 21, 27)
  // 拟合曲线：自左下上升，约 0.55 处达最高（~65 ℃），随后下降至 ~10 ℃
  curve(xa, (
    (0.015, 10), (0.04, 15), (0.07, 21), (0.10, 30), (0.16, 41),
    (0.20, 48), (0.25, 51), (0.30, 56), (0.36, 58), (0.43, 62.5),
    (0.50, 64.8), (0.58, 64.9), (0.66, 63.4), (0.72, 61), (0.78, 56.5),
    (0.85, 48), (0.90, 36), (0.93, 24), (0.96, 14), (0.99, 10),
  ))
  // 黄色三角：原图共 10 个散点（左 5、右 5），沿曲线两侧分布
  for (w, t) in ((0.074, 15), (0.103, 25), (0.133, 35), (0.206, 50), (0.355, 60)) {
    tri(xa, w, t)
  }
  for (w, t) in ((0.697, 60), (0.808, 50), (0.902, 35), (0.927, 25), (0.942, 15)) {
    tri(xa, w, t)
  }

  // ===================================================================
  // (b) 正癸烷体系：x0 = 416
  // ===================================================================
  let xb = 416
  frame(xb, [w#sub[正癸烷]])
  panel-label([b], 399, 27)
  // 拟合曲线：在 w≈0.4~0.55 处形成约 85.5 ℃ 的宽平台，右侧下降至 10 ℃
  curve(xb, (
    (0.02, 10), (0.05, 22), (0.09, 38), (0.14, 56), (0.20, 69),
    (0.28, 79), (0.38, 84.5), (0.50, 85.5), (0.60, 85), (0.70, 82),
    (0.80, 74.5), (0.88, 62), (0.94, 47), (0.98, 30), (0.99, 15), (0.995, 10),
  ))
  // 深灰圆点（底层，直径约 12 px；多数被上层三角/方块遮住，仅在边缘露出）
  for (w, t) in ((0.042, 9.2), (0.049, 18.4), (0.059, 26.9), (0.083, 37.5),
    (0.101, 45.8), (0.135, 56.0), (0.143, 61.6), (0.189, 69.1), (0.216, 74.5),
    (0.251, 82.2), (0.300, 84.5), (0.356, 84.7), (0.426, 84.7), (0.543, 84.7),
    (0.606, 84.1), (0.741, 80.5), (0.781, 76.9), (0.806, 74.5), (0.851, 69.8),
    (0.893, 60.4), (0.915, 55.1), (0.936, 46.8), (0.960, 25.3), (0.974, 15.5),
    (0.980, 9.8)) {
    dot(xb, w, t)
  }
  // 灰色方块：中上部平台区（含左端 w≈0.13 与右端 w≈0.86 两个方点）
  for (w, t) in ((0.134, 74.8), (0.251, 82.2), (0.356, 84.7), (0.426, 84.7),
    (0.459, 85.4), (0.543, 84.7), (0.606, 84.1), (0.628, 84.8),
    (0.741, 80.5), (0.781, 76.9), (0.865, 65.1)) {
    sq(xb, w, t)
  }
  // 黄色三角：左、右两侧陡峭段（逐点量取，共 24 点）
  for (w, t) in ((0.042, 9.2), (0.045, 13.8), (0.049, 18.4), (0.059, 26.9),
    (0.083, 37.5), (0.101, 45.8), (0.135, 56.0), (0.143, 61.6), (0.189, 69.1),
    (0.216, 74.5), (0.287, 79.8), (0.329, 82.7), (0.491, 84.5), (0.654, 84.2),
    (0.683, 82.8), (0.806, 74.5), (0.851, 69.8), (0.893, 60.4), (0.915, 55.1),
    (0.936, 46.8), (0.960, 25.3), (0.965, 19.6), (0.974, 15.5), (0.980, 9.8)) {
    tri(xb, w, t)
  }

  // ===================================================================
  // (c) 正十二烷体系：x0 = 765
  // ===================================================================
  let xc = 765
  frame(xc, [w#sub[正十二烷]])
  panel-label([c], 745, 27)
  // 拟合曲线：左端陡升、宽峰约 113 ℃（w≈0.35~0.40）、右端陡降
  curve(xc, (
    (0.005, 10), (0.012, 32), (0.02, 48), (0.03, 62), (0.045, 72),
    (0.06, 79), (0.08, 86), (0.10, 92), (0.13, 98), (0.16, 102),
    (0.20, 106), (0.25, 110), (0.30, 112), (0.35, 113), (0.40, 113),
    (0.45, 112), (0.50, 111), (0.55, 109), (0.60, 106), (0.65, 102),
    (0.70, 97), (0.75, 89), (0.80, 78), (0.85, 64), (0.88, 52),
    (0.90, 41), (0.92, 29), (0.94, 18), (0.96, 10),
  ))
  // 灰色方块：曲线顶点（临界点）
  sq(xc, 0.425, 113, size: 5.0)
  // 黄色三角：两侧低组成/高组成端各 4 点
  for (w, t) in ((0.017, 15), (0.020, 24), (0.023, 33), (0.026, 42)) {
    tri(xc, w, t)
  }
  for (w, t) in ((0.934, 42), (0.950, 33), (0.959, 24), (0.960, 15)) {
    tri(xc, w, t)
  }
})
