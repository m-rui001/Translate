// =====================================================================
// 图 3.3 —— 合成气（syngas）体系的压力–组成相图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_3.png（944×455 px）
//
// 左右两幅子图 (a)、(b) 内容相同（仅横向平移 467 px）：
//   * 封闭矩形坐标框，横轴 x_syngas 0~0.2，纵轴 p/MPa 0~17；
//   * 三组直线与散点：
//       - 黑色实心圆 + 黑直线（最陡）；
//       - 橙色实心三角 + 橙直线（中等斜率）；
//       - 灰色实心方块 + 灰直线（较缓，末端方块略高于直线）。
// 坐标以原图像素量取（左上原点），由 P(x,y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：944 × 455 px，宽 20 cm
#let u = 20 / 944
#set page(width: 20cm, height: 455 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#221F20") // 黑：坐标框、黑圆点、黑线、文字
#let c-orange = rgb("#FDBD29") // 橙：三角与橙线
#let c-gray   = rgb("#6D6E70") // 灰：方块与灰线

#let frame-stroke  = stroke(paint: c-ink, thickness: 1.4pt)
#let tick-stroke   = stroke(paint: c-ink, thickness: 1.1pt)
#let marker-stroke = stroke(paint: c-ink, thickness: 0.8pt)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------
// 折线
#let poly(pts, col, w: 1.4pt) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: stroke(paint: col, thickness: w, join: "round"))
}
// 黑色实心圆（半径 7.5 px）
#let circle-mark(cx, cy) = draw.circle(P(cx, cy), radius: 7.5 * u, fill: c-ink, stroke: none)
// 橙色三角形（宽 15 px、高 12.5 px，黑细边）
#let tri-mark(cx, cy) = {
  draw.line(P(cx, cy - 7), P(cx - 7.5, cy + 5.5), P(cx + 7.5, cy + 5.5), close: true, fill: c-orange, stroke: marker-stroke)
}
// 灰色方块（边长 13 px，黑细边）
#let sq-mark(cx, cy) = {
  draw.rect(P(cx - 6.5, cy - 6.5), P(cx + 6.5, cy + 6.5), fill: c-gray, stroke: marker-stroke)
}
// 文字
#let label(cx, cy, size, body) = {
  draw.content(P(cx, cy), text(size: size, fill: c-ink, body), anchor: "center")
}

// ---------------------------------------------------------------------
// 单幅子图：`dx` 为相对左图原点的横向平移量（左图 0，右图 467）
// ---------------------------------------------------------------------
#let panel(dx, letter, cx) = {
  // ---- 坐标框与刻度 ----
  // 框：x 89.5~453（平移 dx），y 83~359
  draw.rect(P(89.5 + dx, 83), P(453 + dx, 359), stroke: frame-stroke)
  // x 刻度：0~0.2 每 0.025 一格，主刻度（有标注）每 0.05
  let xt = (90, 135, 180, 225.5, 271, 316.5, 362, 407.5, 453)
  for (i, x) in xt.enumerate() {
    let len = if calc.even(i) { 10 } else { 5 }
    draw.line(P(x + dx, 359), P(x + dx, 359 - len), stroke: tick-stroke)
    draw.line(P(x + dx, 83), P(x + dx, 83 + len), stroke: tick-stroke)
  }
  // y 刻度：0~15 每 2.5 一格，主刻度（有标注）每 5
  let yt = (359, 318, 277.5, 237, 196.5, 156, 115.5)
  for (i, y) in yt.enumerate() {
    let len = if calc.even(i) { 10 } else { 5 }
    draw.line(P(89.5 + dx, y), P(89.5 + dx + len, y), stroke: tick-stroke)
    draw.line(P(453 + dx, y), P(453 + dx - len, y), stroke: tick-stroke)
  }
  // 刻度数值
  for (x, s) in ((90, [0]), (180, [0.05]), (271, [0.10]), (362, [0.15]), (453, [0.20])) {
    label(x + dx, 383, 12pt, s)
  }
  for (y, s) in ((359, [0]), (277.5, [5]), (196.5, [10]), (115.5, [15])) {
    draw.content(P(70 + dx, y), text(size: 12pt, fill: c-ink, s), anchor: "east")
  }
  // 轴标题
  label(48 + dx, 80, 14pt, [p / MPa])
  draw.content(P(271 + dx, 431), text(size: 14pt, fill: c-ink, $x_("syngas")$), anchor: "center")

  // ---- 三条拟合直线 ----
  // 黑线（最陡）
  poly(((109 + dx, 329), (232 + dx, 136)), c-ink, w: 1.5pt)
  // 橙线
  poly(((112 + dx, 336), (271 + dx, 169)), c-orange, w: 1.5pt)
  // 灰线
  poly(((110 + dx, 348), (347 + dx, 177)), c-gray, w: 1.5pt)

  // ---- 散点 ----
  for (x, y) in ((125, 303), (143, 279), (162, 250), (179, 222), (201, 187), (223.5, 149)) {
    circle-mark(x + dx, y)
  }
  for (x, y) in ((119, 329), (159, 290), (205.5, 241.5), (242, 202.5), (268.5, 172)) {
    tri-mark(x + dx, y)
  }
  for (x, y) in ((124, 335), (163, 307), (201, 279), (245, 243.5), (296.5, 199.5), (347, 151)) {
    sq-mark(x + dx, y)
  }

  // ---- 子图编号圆圈 a / b ----
  draw.circle(P(cx, 28), radius: 16.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt))
  label(cx, 28, 14pt, text(font: "Times New Roman", weight: "bold", style: "italic", letter))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为整张原图范围
  draw.rect(P(0, 0), P(944, 455), fill: white, stroke: none)
  panel(0, [a], 96)
  panel(467, [b], 558)
})
