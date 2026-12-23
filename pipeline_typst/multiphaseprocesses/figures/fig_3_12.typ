// =====================================================================
// 图 3.12 —— 表面活性剂质量分数与温度对相行为的影响（双面板实验数据图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_12.png（1058×479 px）
//
// 画面构成：
//   (a) 不同表面活性剂质量分数 w_surfactant 下的浊点/相变温度 T：
//       实心方块（高温分支）与空心方块（低温分支）两组数据；
//   (b) 温度 T 随参数 γ 的变化：青色三角形两组数据（上、下两条曲线），
//       黑色方块两组数据（一条先升后降、并在 γ>0.17 后急剧下降；一条平坦，
//       标注 α=0.5）。
// 坐标：原图像素（左上原点、y 向下）→ P(x,y)；数据点坐标由像素反算并四舍五入。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 24 / 1058
#set page(width: 24cm, height: 479 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-cyan = rgb("#0EAEE5") // 青色数据点/曲线
#let c-ink  = rgb("#1A1A1A") // 黑色数据点、坐标轴、文字

#let axis-stroke = stroke(paint: c-ink, thickness: 1.3pt)
#let curve-stroke = stroke(paint: c-ink, thickness: 1.3pt)
#let cyan-stroke = stroke(paint: c-cyan, thickness: 1.6pt)

// ---------------------------------------------------------------------
// 通用绘图辅助
// ---------------------------------------------------------------------

// 黑色方块标记（实心 square）
#let sq-solid(x, y) = draw.rect(P(x - 4.5, y - 4.5), P(x + 4.5, y + 4.5), fill: c-ink, stroke: none)

// 黑色方块标记（空心 square）
#let sq-hollow(x, y) = draw.rect(
  P(x - 4.5, y - 4.5),
  P(x + 4.5, y + 4.5),
  fill: white,
  stroke: stroke(paint: c-ink, thickness: 1.3pt),
)

// 青色三角形标记（顶点向上）：中心 (x, y)，底边半宽 6.5 px、高 13 px
#let tri-solid(x, y) = draw.line(
  P(x - 6.5, y + 4.5),
  P(x + 6.5, y + 4.5),
  P(x, y - 8.5),
  close: true,
  fill: c-cyan,
  stroke: stroke(paint: c-cyan, thickness: 0.6pt),
)

// Catmull-Rom 样条：把数据点（像素坐标）连成平滑折线。
//   pts：((x, y), …) 像素坐标；seg：每段细分数
#let smooth-curve(pts, seg: 12) = {
  let n = pts.len()
  let out = ()
  let pt(i) = {
    // 两端外推一个虚拟点，保证端点切线自然
    if i < 0 { (2 * pts.at(0).at(0) - pts.at(1).at(0), 2 * pts.at(0).at(1) - pts.at(1).at(1)) }
    else if i >= n { (2 * pts.at(n - 1).at(0) - pts.at(n - 2).at(0), 2 * pts.at(n - 1).at(1) - pts.at(n - 2).at(1)) }
    else { pts.at(i) }
  }
  for k in range(0, n - 1) {
    let p0 = pt(k - 1)
    let p1 = pt(k)
    let p2 = pt(k + 1)
    let p3 = pt(k + 2)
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
// 子图 (a) 的坐标换算
//   原图像素标定：x=91.5 → 0.00，x=468 → 0.30（1255 px / 单位）；
//                y=393 → 20 °C，y=102 → 80 °C（4.85 px / °C）
// ---------------------------------------------------------------------
#let ax(x) = 91.5 + x * 1255
#let ay(y) = 393 - (y - 20) * 4.85

// 子图 (b) 的坐标换算
//   x=622.5 → 0.00，x=1027 → 0.30（1348.3 px / 单位）；
//   y=373 → 60 °C，y=95 → 130 °C（3.97 px / °C）
#let bx(x) = 622.5 + x * 1348.3
#let by(y) = 373 - (y - 60) * 3.97

// 子图编号圆圈 + 斜体字母
#let panel-tag(x, y, label) = {
  draw.circle(P(x, y), radius: 15 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(x, y), text(font: "Times New Roman", style: "italic", weight: "bold", size: 14pt)[#label], anchor: "center")
}

// ---------------------------------------------------------------------
// 子图 (a)
// ---------------------------------------------------------------------
#let panel-a() = {
  // 坐标轴：x 轴 0.00~0.30（y=393），y 轴 20~83.5（x=91.5）
  draw.line(P(91.5, 393), P(468, 393), stroke: axis-stroke)
  draw.line(P(91.5, 393), P(91.5, 86), stroke: axis-stroke)
  // x 轴刻度：每 0.025 一小格，带标签的 0.05 大格略长
  for i in range(0, 13) {
    let x = 91.5 + i * 31.375
    let big = calc.even(i)
    draw.line(P(x, 393), P(x, if big { 401 } else { 398 }), stroke: axis-stroke)
    if big {
      let lab = ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25", "0.30").at(calc.quo(i, 2))
      draw.content(P(x, 418), text(font: "Times New Roman", size: 11pt)[#lab], anchor: "center")
    }
  }
  // y 轴刻度：20~80 每 10 °C 一格
  for i in range(0, 7) {
    let y = 393 - i * 48.5
    draw.line(P(91.5, y), P(83, y), stroke: axis-stroke)
    draw.content(P(76, y), text(font: "Times New Roman", size: 11pt)[#{ 20 + i * 10 }], anchor: "east")
  }
  // 轴标题
  draw.content(P(22, 245), rotate(-90deg, origin: center, reflow: true)[T / °C], anchor: "center")
  draw.content(P(298, 437), text(font: "Times New Roman", size: 12pt)[w], anchor: "center")
  draw.content(P(325, 447), text(font: "Times New Roman", size: 9pt)[surfactant], anchor: "center")

  // 实心方块数据（高温分支）
  for (x, y) in (
    (0.005, 79.2), (0.010, 79.9), (0.010, 74.0), (0.019, 74.0),
    (0.028, 71.1), (0.066, 71.5), (0.077, 72.0), (0.090, 72.0),
    (0.105, 73.1), (0.120, 75.1), (0.164, 77.0), (0.216, 78.8),
    (0.218, 80.4), (0.241, 82.1),
  ) {
    sq-solid(ax(x), ay(y))
  }
  // 空心方块数据（低温分支）
  for (x, y) in (
    (0.007, 53.0), (0.008, 56.1), (0.025, 47.5), (0.039, 42.2),
    (0.057, 49.0), (0.064, 52.6), (0.065, 54.7), (0.084, 54.4),
    (0.095, 58.6), (0.108, 61.0), (0.109, 59.8), (0.160, 69.0),
  ) {
    sq-hollow(ax(x), ay(y))
  }
  panel-tag(34, 30, "a")
}

// ---------------------------------------------------------------------
// 子图 (b)
// ---------------------------------------------------------------------
#let panel-b() = {
  // 坐标轴：x 轴 0.00~0.30（y=393），y 轴 60~132.8（x=622.5）
  draw.line(P(622.5, 393), P(1027, 393), stroke: axis-stroke)
  draw.line(P(622.5, 393), P(622.5, 82), stroke: axis-stroke)
  // x 轴刻度：每 0.025 一小格，每 0.05 标注
  for i in range(0, 13) {
    let x = 622.5 + i * 33.708
    let big = calc.even(i)
    draw.line(P(x, 393), P(x, if big { 401 } else { 398 }), stroke: axis-stroke)
    if big {
      let lab = ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25", "0.30").at(calc.quo(i, 2))
      draw.content(P(x, 418), text(font: "Times New Roman", size: 11pt)[#lab], anchor: "center")
    }
  }
  // y 轴刻度：60~130 每 10 °C 标注，每 5 °C 一小格
  for i in range(0, 15) {
    let y = 373 - i * 19.85
    let big = calc.even(i) // 每 10 °C（偶数序号）带标签
    let major = calc.even(i)
    draw.line(P(622.5, y), P(if big { 614 } else { 617 }, y), stroke: axis-stroke)
    if major {
      draw.content(P(608, y), text(font: "Times New Roman", size: 11pt)[#{ 60 + i * 5 }], anchor: "east")
    }
  }
  // 轴标题
  draw.content(P(570, 245), rotate(-90deg, origin: center, reflow: true)[T / °C], anchor: "center")
  draw.content(P(837, 447), text(font: "Times New Roman", size: 12pt)[γ], anchor: "center")

  // --- 青色曲线（上分支）：穿过除 (0.253, 99.8) 外各点，在 0.25 附近下凹后回升 ---
  {
    let pts = (
      (bx(0.031), by(120.1)), (bx(0.051), by(125.0)), (bx(0.081), by(121.3)),
      (bx(0.122), by(115.0)), (bx(0.182), by(112.4)), (bx(0.226), by(104.9)),
      (bx(0.252), by(102.2)), (bx(0.277), by(109.9)),
    )
    draw.line(..smooth-curve(pts), stroke: cyan-stroke)
  }
  // --- 青色曲线（下分支）：起点在 γ≈0.04，穿过 0.08 之后各点 ---
  {
    let pts = (
      (bx(0.040), by(95.6)), (bx(0.081), by(90.4)), (bx(0.101), by(84.5)),
      (bx(0.123), by(87.2)), (bx(0.144), by(88.1)), (bx(0.182), by(91.8)),
      (bx(0.205), by(93.1)), (bx(0.227), by(92.4)), (bx(0.252), by(94.3)),
      (bx(0.277), by(93.3)),
    )
    draw.line(..smooth-curve(pts), stroke: cyan-stroke)
  }
  // 青色三角形数据点（上分支 8 个 + 下分支 10 个）
  for (x, y) in (
    (0.031, 120.1), (0.051, 125.0), (0.081, 121.3), (0.122, 115.0),
    (0.182, 112.4), (0.226, 104.9), (0.253, 99.8), (0.277, 109.9),
  ) {
    tri-solid(bx(x), by(y))
  }
  for (x, y) in (
    (0.031, 97.4), (0.081, 90.4), (0.101, 84.5), (0.123, 87.2),
    (0.144, 88.1), (0.182, 91.8), (0.205, 93.1), (0.227, 92.4),
    (0.252, 94.3), (0.277, 93.3),
  ) {
    tri-solid(bx(x), by(y))
  }

  // --- 黑色曲线 1（上分支）：先升后降，γ>0.17 后急剧下降 ---
  {
    let pts = (
      (bx(0.017), by(75.6)), (bx(0.036), by(79.0)), (bx(0.053), by(82.4)),
      (bx(0.078), by(83.0)), (bx(0.101), by(80.4)), (bx(0.125), by(79.5)),
      (bx(0.152), by(76.0)), (bx(0.173), by(72.8)), (bx(0.187), by(68.8)),
      (bx(0.207), by(62.0)), (bx(0.215), by(61.3)), (bx(0.224), by(60.3)),
    )
    draw.line(..smooth-curve(pts), stroke: curve-stroke)
  }
  // --- 黑色曲线 2（平坦分支，α=0.5） ---
  {
    let pts = (
      (bx(0.017), by(68.1)), (bx(0.020), by(69.1)), (bx(0.031), by(68.4)),
      (bx(0.042), by(67.6)), (bx(0.053), by(66.5)), (bx(0.065), by(69.3)),
      (bx(0.075), by(69.3)), (bx(0.090), by(69.8)), (bx(0.099), by(68.8)),
      (bx(0.108), by(69.9)), (bx(0.118), by(69.8)), (bx(0.131), by(70.3)),
      (bx(0.144), by(70.3)), (bx(0.156), by(71.0)), (bx(0.173), by(71.3)),
      (bx(0.187), by(71.7)), (bx(0.202), by(72.7)), (bx(0.217), by(73.1)),
      (bx(0.224), by(73.4)),
    )
    draw.line(..smooth-curve(pts), stroke: curve-stroke)
  }
  // 黑色方块数据点
  for (x, y) in (
    (0.017, 75.6), (0.036, 79.0), (0.053, 82.4), (0.078, 83.0),
    (0.101, 80.4), (0.125, 79.5), (0.152, 76.0), (0.173, 72.8),
    (0.207, 62.0), (0.215, 61.3), (0.224, 60.3),
  ) {
    sq-solid(bx(x), by(y))
  }
  for (x, y) in (
    (0.017, 68.1), (0.020, 69.1), (0.031, 68.4), (0.042, 67.6),
    (0.053, 66.5), (0.065, 69.3), (0.075, 69.3), (0.090, 69.8),
    (0.099, 68.8), (0.108, 69.9), (0.118, 69.8), (0.131, 70.3),
    (0.144, 70.3), (0.156, 71.0), (0.173, 71.3), (0.187, 71.7),
    (0.202, 72.7), (0.217, 73.1), (0.224, 73.4),
  ) {
    sq-solid(bx(x), by(y))
  }
  // 标注 α=0.5
  draw.content(P(950, 302), text(font: "Times New Roman", weight: "bold", size: 14pt)[α=0.5], anchor: "west")
  panel-tag(557, 30, "b")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(1058, 479), fill: white, stroke: none)
  panel-a()
  panel-b()
})
