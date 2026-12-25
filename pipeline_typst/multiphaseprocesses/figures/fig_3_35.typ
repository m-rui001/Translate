// =====================================================================
// 图 3.35 —— 界面张力 σ^LL 随温度 T 的变化（线性拟合 + 实验点）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_35.png（617×495 px）
//
// 内容：
//   * 带完整四边框的坐标图：x 轴 T / K（280–340），y 轴 σ^LL / (mN/m)（46–55）；
//   * 实线为线性拟合，虚线为外推/对比直线；
//   * 14 个黑色方块实验点。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 617 : 495，宽 16 cm
#let u = 16 / 617
#set page(width: 16cm, height: 495 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.37pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板与线型
#let c-ink = rgb("#111111")
#let axis-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let fit-stroke = stroke(paint: c-ink, thickness: 1.3pt)
#let dash-stroke = stroke(paint: c-ink, thickness: 1.3pt, dash: (9pt, 5pt))

// 坐标映射
// x: T = 280..340 K ↔ px 88..586
#let X(T) = 88 + (T - 280) / 60 * (586 - 88)
// y: σ = 46..55 mN/m ↔ px 412..12
#let Y(s) = 412 - (s - 46) / 9 * (412 - 12)

// 方块数据点（9 px 见方）
#let marker(T, sigma) = draw.rect(
  P(X(T) - 4.5, Y(sigma) - 4.5), P(X(T) + 4.5, Y(sigma) + 4.5),
  fill: c-ink, stroke: none,
)

// 刻度短线
#let tick-x(T, len: 8) = draw.line(P(X(T), 413), P(X(T), 413 - len), stroke: tick-stroke)
#let tick-y(s, len: 8) = draw.line(P(88, Y(s)), P(88 + len, Y(s)), stroke: tick-stroke)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(617, 495), fill: white, stroke: none)

  // --- 图框（四边） ---
  draw.line(P(88, 12), P(586, 12), stroke: axis-stroke)
  draw.line(P(88, 413), P(586, 413), stroke: axis-stroke)
  draw.line(P(88, 12), P(88, 413), stroke: axis-stroke)
  draw.line(P(586, 12), P(586, 413), stroke: axis-stroke)

  // --- x 轴刻度（主刻度 10 K，小刻度 5 K） ---
  for i in range(0, 13) {
    let T = 280 + i * 5
    tick-x(T, len: if calc.even(i) { 8 } else { 4 })
    // 上边框只画主刻度（向内）
    if calc.even(i) { draw.line(P(X(T), 12), P(X(T), 19), stroke: tick-stroke) }
  }
  for T in (280, 300, 320, 340) {
    draw.content(P(X(T), 432), text(size: 8.35pt, fill: c-ink, str(T)), anchor: "center")
  }

  // --- y 轴刻度（主刻度 2，小刻度 1） ---
  for s in range(46, 56) {
    tick-y(s, len: if calc.even(s) { 8 } else { 4 })
    // 右边框只画主刻度（向内）
    if calc.even(s) { draw.line(P(586, Y(s)), P(578, Y(s)), stroke: tick-stroke) }
  }
  for s in (46, 48, 50, 52, 54) {
    draw.content(P(72, Y(s) + 1), text(size: 8.35pt, fill: c-ink, str(s)), anchor: "east")
  }

  // --- 轴标题 ---
  draw.content(
    P(14, 212),
    rotate(90deg, reflow: true, text(size: 8.95pt, fill: c-ink)[#emph[σ]#super[LL] [mN/m]]),
    anchor: "center",
  )
  draw.content(P(337, 470), text(size: 8.95pt, fill: c-ink)[T / K], anchor: "center")

  // --- 拟合实线：T = 280 K 处 σ ≈ 53.49，斜率 -0.0847 mN/(m·K) ---
  draw.line(P(X(280), Y(53.49)), P(X(340), Y(48.43)), stroke: fit-stroke)

  // --- 对比虚线：T = 280 K 处 σ ≈ 52.25，T = 335.6 K 处降到 46 ---
  draw.line(P(X(280), Y(52.25)), P(X(335.6), Y(46)), stroke: dash-stroke)

  // --- 实验点 ---
  let pts = (
    (283.13, 52.94), (288.19, 52.65), (293.25, 52.29), (298.31, 51.96),
    (300.72, 51.75), (303.13, 51.48), (305.78, 51.24), (308.19, 51.03),
    (310.60, 50.81), (313.25, 50.31), (318.31, 50.11), (323.13, 49.75),
    (328.19, 49.42), (333.13, 49.19),
  )
  for (T, s) in pts { marker(T, s) }
})
