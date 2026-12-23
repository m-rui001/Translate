// =====================================================================
// 图 3.71 —— 气体持率 φ 随搅拌频率 n 的变化（实验点与关联式直线）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_71.png（554×430 px）
//
// 内容：
//   * 横轴：搅拌频率 n [rpm]（400–1000 rpm，步长 200）；
//   * 纵轴：气体持率 φ [%]（0–12%，步长 2%）；
//   * 实验点：water（蓝色菱形）与 1-dodecene（橙色圆点），各 5 个；
//   * 两条关联式直线：water(corr.)（虚线）与 dodecane(corr.)（实线）；
//   * 左上角圆角图例框。
//
// 绘制约定：坐标直接沿用原图像素值（左上角为原点，y 向下），
// 由 P(x, y) 统一换算到画布（单位 cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 11
#let u = W / 554
#set page(width: W * 1cm, height: 430 * u * 1cm, margin: 0pt)
// 原图为无衬线字体（Arial/Helvetica）
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#000000") // 坐标框、文字与关联式线
#let c-blue   = rgb("#0EAEE5") // water 实验点（青蓝色菱形）
#let c-orange = rgb("#FDBD29") // 1-dodecene 实验点（橙色圆点）
#let c-grid   = rgb("#B0B0B0") // 浅灰网格线

#let grid-stroke  = stroke(paint: c-grid, thickness: 0.55pt)
#let frame-stroke = stroke(paint: c-ink, thickness: 1.2pt)
#let mark-stroke  = stroke(paint: c-ink, thickness: 1.1pt)
#let solid-line   = stroke(paint: c-ink, thickness: 1.4pt)
#let dashed-line  = stroke(paint: c-ink, thickness: 1.4pt, dash: (6pt, 3.5pt))

// ---------------------------------------------------------------------
// 坐标换算：数据坐标 → 原图像素坐标
// ---------------------------------------------------------------------
#let X(n) = 115 + (n - 400) / 600 * (512 - 115) // 400–1000 rpm → 115–512 px
#let Y(v) = 344 - v / 12 * (344 - 23)           // 0–12 % → 344–23 px

// 蓝色菱形数据点
#let diamond(n, v, r: 6.5) = {
  let x = X(n)
  let y = Y(v)
  draw.line(
    P(x, y - r),
    P(x + r, y),
    P(x, y + r),
    P(x - r, y),
    close: true,
    fill: c-blue,
    stroke: mark-stroke,
  )
}

// 橙色圆点数据点
#let dot(n, v, r: 5.6) = draw.circle(
  P(X(n), Y(v)),
  radius: r * u,
  fill: c-orange,
  stroke: mark-stroke,
)

#canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(554, 430), fill: white, stroke: none)

  // ---------------- 网格线（先画，位于数据与坐标框下层） ----------------
  // 纵向网格：400、600、800、1000 rpm
  for n in (400, 600, 800, 1000) {
    draw.line(P(X(n), 23), P(X(n), 344), stroke: grid-stroke)
  }
  // 横向网格：0%、2%、…、12%
  for k in range(0, 7) {
    draw.line(P(115, Y(k * 2)), P(512, Y(k * 2)), stroke: grid-stroke)
  }

  // ---------------- 坐标框 ----------------
  draw.rect(P(115, 23), P(512, 344), stroke: frame-stroke)

  // ---------------- 两条关联式直线 ----------------
  // water(corr.)：虚线，自 (450 rpm, 1.9%) 延伸至右边界 (1000 rpm, 6.6%)
  draw.line(P(X(450), Y(1.9)), P(X(1000), Y(6.6)), stroke: dashed-line)
  // dodecane(corr.)：实线，自 (450 rpm, 2.3%) 延伸至右边界 (1000 rpm, 8.3%)
  draw.line(P(X(450), Y(2.3)), P(X(1000), Y(8.3)), stroke: solid-line)

  // ---------------- 实验数据点 ----------------
  // water（蓝色菱形）：5 个实验点
  diamond(600, 1.1)
  diamond(700, 2.7)
  diamond(800, 4.9)
  diamond(900, 6.15)
  diamond(1000, 7.4)
  // 1-dodecene（橙色圆点）：5 个实验点
  dot(600, 2.55)
  dot(700, 4.3)
  dot(800, 6.15)
  dot(900, 8.5)
  dot(1000, 10.6)

  // ---------------- 坐标轴刻度与标签 ----------------
  // 横轴：400、600、800、1000
  for n in (400, 600, 800, 1000) {
    draw.line(P(X(n), 344), P(X(n), 344 + 5), stroke: frame-stroke)
    draw.content(P(X(n), 370), text(size: 10pt, fill: c-ink, [#n]), anchor: "center")
  }
  // 纵轴：0%–12%（间隔 2%）
  for k in range(0, 7) {
    let v = k * 2
    draw.line(P(115, Y(v)), P(115 - 5, Y(v)), stroke: frame-stroke)
    draw.content(P(83, Y(v)), text(size: 10pt, fill: c-ink, [#v%]), anchor: "east")
  }
  // 横轴标题
  draw.content(
    P((115 + 512) / 2, 411),
    text(size: 11pt, weight: "bold", fill: c-ink, [Stirring frequency n [rpm]]),
    anchor: "center",
  )
  // 纵轴标题（旋转 -90°，自下而上阅读）
  draw.content(
    P(36, (23 + 344) / 2),
    text(
      size: 11pt,
      weight: "bold",
      fill: c-ink,
      rotate(-90deg, reflow: true, [Gas hold-up φ[%]]),
    ),
    anchor: "center",
  )

  // ---------------- 左上角图例框 ----------------
  draw.rect(
    P(122, 28),
    P(326, 133),
    radius: 7 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
  // 第 1 行：water(exp.)（蓝色菱形）
  draw.line(
    P(138, 36.5),
    P(145, 43.5),
    P(138, 50.5),
    P(131, 43.5),
    close: true,
    fill: c-blue,
    stroke: mark-stroke,
  )
  draw.content(P(160, 43.5), text(size: 10pt, fill: c-ink, [water(exp.)]), anchor: "west")
  // 第 2 行：water(corr.)（虚线）
  draw.line(P(126, 67), P(153, 67), stroke: dashed-line)
  draw.content(P(160, 67), text(size: 10pt, fill: c-ink, [water(corr.)]), anchor: "west")
  // 第 3 行：1-dodecene (exp.)（橙色圆点）
  draw.circle(P(138, 91), radius: 5.6 * u, fill: c-orange, stroke: mark-stroke)
  draw.content(P(160, 91), text(size: 10pt, fill: c-ink, [1-dodecene (exp.)]), anchor: "west")
  // 第 4 行：dodecane(corr.)（实线）
  draw.line(P(126, 113), P(153, 113), stroke: solid-line)
  draw.content(P(160, 113), text(size: 10pt, fill: c-ink, [dodecane(corr.)]), anchor: "west")
})
