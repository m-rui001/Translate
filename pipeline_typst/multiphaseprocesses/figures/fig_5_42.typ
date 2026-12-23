// =====================================================================
// 图 5.42 —— E(S)–Var(S) 选择性走势与 ΔE1 ≈ ΔE2 的几何说明（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_42.png（683×450 px）
//
// 画面结构：
//   * 直角坐标系：横轴 Var(S)（1…7），纵轴 E(S)（61…68）；
//     浅灰虚线网格（横纵均按刻度），外框黑色；
//   * 一条蓝色单调下降凸曲线，自左上角 A 点（红圈）经 B 点（绿圈）至右下角 C 点（橙圈）；
//   * 两条黑色水平粗虚线：分别过 A 的高度与 B 的高度；
//   * 两个竖向双箭头：ΔE₁（A、B 两水平线之间）、ΔE₂（B 水平线与 C 水平高度之间），
//     右侧标注 ΔE₁ ≈ ΔE₂。
// 曲线由原图逐列采样得到的折线点绘制（采样点约 10 px 间隔，陡降段 4 px 间隔）。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布坐标；
//   * 配色取自原图；全部为 CeTZ 矢量代码。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 683×450，宽 14 cm（保持原图宽高比）
#let u = 14 / 683
#set page(width: 14cm, height: 450 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#221F20") // 坐标轴、文字、黑虚线、箭头
#let c-grid   = rgb("#939597") // 浅灰虚线网格
#let c-blue   = rgb("#0EAEE5") // 蓝色曲线
#let c-red    = rgb("#ED1C24") // A 点红圈
#let c-green  = rgb("#89C763") // B 点绿圈
#let c-orange = rgb("#FDBD29") // C 点橙圈
#let c-white  = white

// ---------------------------------------------------------------------
// 坐标几何常量（原图像素）
// ---------------------------------------------------------------------
#let x0 = 75      // 左轴（Var(S)=1）
#let x1 = 663.5   // 右轴（Var(S)=7）
#let y0 = 23.5    // 上轴（E(S)=61）
#let y1 = 376     // 下轴（E(S)=68）
#let tick-len = 11

// 横轴刻度：1…7，均匀分布在 x0..x1（每格 98.08 px）
#let xticks = (75, 173, 271, 369, 467, 565, 663.5)
// 纵轴刻度：61…68，均匀分布在 y0..y1（每格 50.36 px）
#let yticks = (23.5, 73.8, 124.1, 174.4, 224.7, 275.0, 325.4, 376)

// 两条黑色水平虚线的 y 像素及左右端点
#let dash-top = (28.5, 98, 659)    // 过 A 点高度
#let dash-mid = (194.5, 163, 659)  // 过 B 点高度

// ---------------------------------------------------------------------
// 蓝色曲线采样点（原图像素，逐列取自原图）
// ---------------------------------------------------------------------
#let curve = (
  (104, 28.0), (108, 45.5), (112, 66.5), (116, 87.5), (120, 108.5),
  (124, 129.5), (128, 150.5), (132, 170.5), (136, 178.5), (140, 183.0),
  (144, 187.0), (152, 198.0), (160, 206.5), (172, 219.0), (184, 228.0),
  (196, 238.0), (208, 247.0), (220, 254.5), (232, 261.0), (244, 268.0),
  (256, 275.0), (268, 279.5), (280, 283.5), (292, 287.5), (304, 291.0),
  (316, 295.0), (328, 298.5), (340, 301.5), (352, 304.0), (364, 307.0),
  (376, 309.5), (388, 312.5), (400, 315.5), (412, 317.5), (424, 319.5),
  (436, 321.5), (448, 323.5), (460, 325.5), (472, 327.5), (484, 329.5),
  (496, 331.5), (508, 332.5), (520, 333.5), (532, 334.5), (544, 335.5),
  (556, 336.5), (568, 338.0), (580, 339.5), (592, 340.5), (604, 341.5),
  (616, 341.5), (628, 341.5), (640, 341.5), (652, 342.0),
)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 空心彩色圆环（A/B/C 标记点）
#let ring(cx, cy, r, col) = draw.circle(
  P(cx, cy),
  radius: r * u,
  fill: c-white,
  stroke: stroke(paint: col, thickness: 1.3pt),
)

// 竖直双箭头（实心三角箭头），自 (x, ya) 至 (x, yb)，两端皆收尖
#let double-arrow(x, ya, yb, head: 14, half-w: 9) = {
  let hw = half-w
  // 轴身
  draw.line(P(x, ya + head - 1), P(x, yb - head + 1), stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 上箭头（指向 ya）
  draw.line(P(x, ya), P(x + hw, ya + head), P(x - hw, ya + head), close: true, fill: c-ink, stroke: none)
  // 下箭头（指向 yb）
  draw.line(P(x, yb), P(x + hw, yb - head), P(x - hw, yb - head), close: true, fill: c-ink, stroke: none)
}

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(683, 450), fill: c-white, stroke: none)

  // ---------------- 浅灰虚线网格 ----------------
  let gs = stroke(paint: c-grid, thickness: 0.9pt, dash: (5pt, 4pt))
  for x in xticks.slice(1, 6) {
    draw.line(P(x, y0), P(x, y1), stroke: gs)
  }
  for y in yticks.slice(1, 7) {
    draw.line(P(x0, y), P(x1, y), stroke: gs)
  }

  // ---------------- 两条黑色水平虚线 ----------------
  let bs = stroke(paint: c-ink, thickness: 1.6pt, dash: (7pt, 4pt))
  draw.line(P(dash-top.at(1), dash-top.at(0)), P(dash-top.at(2), dash-top.at(0)), stroke: bs)
  draw.line(P(dash-mid.at(1), dash-mid.at(0)), P(dash-mid.at(2), dash-mid.at(0)), stroke: bs)

  // ---------------- 蓝色曲线 ----------------
  let curve-pts = curve.map(((x, y)) => P(x, y))
  draw.line(..curve-pts, stroke: stroke(paint: c-blue, thickness: 1.8pt))

  // ---------------- 三个标记点 ----------------
  ring(104.5, 30.5, 7.5, c-red) // A
  ring(148, 194, 7.5, c-green) // B
  ring(653.5, 342, 7.5, c-orange) // C

  // ---------------- 两个竖直双箭头 ----------------
  double-arrow(204.5, 35, 188) // ΔE₁
  double-arrow(626.5, 204, 331) // ΔE₂

  // ---------------- 坐标轴外框与刻度 ----------------
  let ax = stroke(paint: c-ink, thickness: 1.2pt)
  draw.line(P(x0, y0), P(x1, y0), stroke: ax)
  draw.line(P(x0, y1), P(x1, y1), stroke: ax)
  draw.line(P(x0, y0), P(x0, y1), stroke: ax)
  draw.line(P(x1, y0), P(x1, y1), stroke: ax)
  for (i, x) in xticks.enumerate() {
    draw.line(P(x, y1), P(x, y1 + tick-len), stroke: ax)
    draw.content(P(x, y1 + 25), text(fill: c-ink, size: 10pt, str(i + 1)), anchor: "center")
  }
  for (i, y) in yticks.enumerate() {
    draw.line(P(x0, y), P(x0 - tick-len, y), stroke: ax)
    draw.content(P(x0 - 19, y), text(fill: c-ink, size: 10pt, str(61 + i)), anchor: "east")
  }

  // ---------------- 坐标轴标题 ----------------
  draw.content(
    P(24, 200),
    rotate(-90deg, reflow: true, text(fill: c-ink, size: 11pt)[E(S)]),
    anchor: "center",
  )
  draw.content(P(370, 418), text(fill: c-ink, size: 11pt)[Var(S)], anchor: "center")

  // ---------------- 文字标注 ----------------
  // A、B、C 点名称（斜体）
  draw.content(P(92, 42), text(fill: c-ink, size: 13pt, style: "italic")[A], anchor: "center")
  draw.content(P(133, 212), text(fill: c-ink, size: 13pt, style: "italic")[B], anchor: "center")
  draw.content(P(650, 362), text(fill: c-ink, size: 13pt, style: "italic")[C], anchor: "center")

  // ΔE1、ΔE2 及关系式
  draw.content(P(178, 141), text(fill: c-ink, size: 11pt)[ΔE#sub[1]], anchor: "center")
  draw.content(P(598, 262), text(fill: c-ink, size: 11pt)[ΔE#sub[2]], anchor: "center")
  draw.content(P(570, 102), text(fill: c-ink, size: 11pt)[ΔE#sub[1] ≈ ΔE#sub[2]], anchor: "center")
})
