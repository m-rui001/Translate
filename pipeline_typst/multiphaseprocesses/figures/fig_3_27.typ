// =====================================================================
// 图 3.27 —— 两种己烷异构体混合体系吸附等温线（表面过剩 ρ^ads 随压力 P 变化）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_27.png（1008×500 px）
//
// 画面结构（并排两个面板）：
//   * 左面板 (a)：hexane + 3-methyl pentane；
//   * 右面板 (b)：n-hexane + 2,3 dimethyl butane；
//   * 每个面板：黑色曲线 T = 273 K（上），青蓝色曲线 T = 298 K（下）；
//   * 每组温度又各有两条曲线（上支高吸附量，下支近饱和的低吸附量）；
//   * 纵轴 10³ ρ^ads [Å⁻³]，刻度 0.0–2.0（每 0.5 主刻度、0.25 副刻度）；
//   * 横轴 P [kPa]，左面板 0–8（步长 1 刻度，标注每 2），右面板 0–7。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布宽 20 cm，按原图比例 1008:500
#let u = 20 / 1008
#set page(width: 20cm, height: 500 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 线宽换算：1 px ≈ 0.562 pt
#let lw(px) = px * u * 28.346 * 1pt

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let ink  = rgb("#222222") // 黑曲线、坐标轴、文字
#let blue = rgb("#18B1E6") // 298 K 曲线（青蓝）
#let axis-stroke = stroke(paint: ink, thickness: lw(1.8))
#let black-curve = stroke(paint: ink, thickness: lw(2.2))
#let blue-curve  = stroke(paint: blue, thickness: lw(2.2))

// 坐标轴几何常量（原图像素）
#let y0 = 431   // 横轴高度（纵坐标 0）
#let ytop = 90  // 纵轴上端
#let y-max = 2.25 // 纵轴顶部对应值（y=110 为 2.25 的副刻度）
#let y-scale = (431 - 146) / 2.0 // 每单位纵坐标的像素数 ≈ 142.5

// 把像素曲线点列转成 canvas 折线
#let curve(pts, st) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: st)

// ---------------------------------------------------------------------
// 单个面板的公共部分：坐标轴、刻度、刻度数字
// ---------------------------------------------------------------------
//   ox：纵轴 x；ex：横轴右端 x；xmax：横轴最大值；xstep：刻度间隔值
//   xlabels：需要标注的刻度值（以字符串数组给出）
#let panel-axes(ox, ex, xmax, xstep, xlabels: ()) = {
  // 坐标轴线（L 形）
  draw.line(P(ox, y0), P(ex, y0), stroke: axis-stroke)
  draw.line(P(ox, y0), P(ox, ytop), stroke: axis-stroke)
  let xs = (ex - ox) / xmax // 每 kPa 的像素数
  // 横轴刻度（每 xstep 一格）
  let n = int(calc.round(xmax / xstep))
  for k in range(0, n + 1) {
    let x = ox + k * xstep * xs
    draw.line(P(x, y0), P(x, y0 + 6), stroke: stroke(paint: ink, thickness: lw(1.3)))
  }
  // 纵轴主/副刻度（0.25 间隔）
  for k in range(0, 10) {
    let y = y0 - k * 0.25 * y-scale
    let len = if calc.even(k) { 6 } else { 4 }
    draw.line(P(ox - len, y), P(ox, y), stroke: stroke(paint: ink, thickness: lw(1.3)))
  }
  // 横轴刻度数字
  let vals = ("0", "2", "4", "6", "8")
  for k in range(0, 5) {
    let v = k * 2
    if v <= xmax + 0.01 {
      let x = ox + v * xs
      draw.content(P(x, 452), text(size: 11pt, fill: ink, vals.at(k)), anchor: "center")
    }
  }
  // 纵轴刻度数字（0.0, 0.5, 1.0, 1.5, 2.0）
  let ylabs = ("0.0", "0.5", "1.0", "1.5", "2.0")
  for k in range(0, 5) {
    let y = y0 - k * 0.5 * y-scale
    draw.content(P(ox - 8, y + 1), text(size: 11pt, fill: ink, ylabs.at(k)), anchor: "east")
  }
  // 轴标题
  draw.content(P((ox + ex) / 2, 471), text(size: 12pt)[P [kPa]], anchor: "center")
  draw.content(
    P(ox - 50, 258),
    box(
      width: 24pt,
      height: 135pt,
      align(center + horizon, rotate(-90deg, origin: center, box(width: 140pt, text(size: 12pt)[10#super[3] ρ#super[ads] [Å#super[-3]]]))),
    ),
    anchor: "center",
  )
}

// 面板角标：圆圈 + 斜体小写字母
#let panel-tag(x, y, letter) = {
  draw.circle(P(x, y), radius: 16 * u, fill: none, stroke: stroke(paint: ink, thickness: lw(1.7)))
  draw.content(P(x, y), text(size: 13pt, style: "italic", weight: "bold", fill: ink, letter), anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板固定画布边界为原图 1008×500
  draw.rect(P(0, 0), P(1008, 500), fill: white, stroke: none)

  // ===================================================================
  // 面板 (a) —— hexane + 3-methyl pentane
  // ===================================================================
  panel-tag(31, 31, "a")
  panel-axes(72, 497, 8, 1)

  // 黑色曲线 T = 273 K（上支 + 下支）
  let a-k-upper = (
    (72, 431), (75, 409), (78, 403), (82, 399), (85, 396), (90, 393), (95, 390),
    (105, 386), (115, 380), (125, 377), (135, 373), (145, 371), (155, 368),
    (165, 365), (175, 363), (200, 355), (225, 349), (250, 341), (275, 331),
    (300, 320), (325, 307), (350, 289), (362, 275), (375, 254), (400, 190),
    (412, 166), (424, 141), (428, 135),
  )
  let a-k-lower = (
    (72, 431), (80, 417), (88, 407), (100, 403), (115, 399), (130, 396),
    (150, 393), (175, 390), (200, 388), (225, 382), (250, 378), (275, 375),
    (300, 374), (325, 372), (350, 370), (375, 368), (400, 366), (428, 364),
  )
  curve(a-k-upper, black-curve)
  curve(a-k-lower, black-curve)

  // 蓝色曲线 T = 298 K（上支 + 下支）
  let a-b-upper = (
    (72, 431), (76, 418), (82, 408), (90, 400), (97, 395), (110, 389),
    (122, 384), (147, 378), (172, 372), (197, 366), (222, 360), (247, 353),
    (272, 345), (297, 336), (322, 325), (347, 308), (372, 282), (397, 228),
    (422, 183), (429, 173),
  )
  let a-b-lower = (
    (72, 431), (85, 410), (95, 407), (110, 404), (125, 401), (145, 398),
    (165, 396), (185, 394), (205, 392), (230, 388), (255, 386), (280, 384),
    (305, 382), (330, 381), (355, 379), (380, 378), (405, 375), (428, 372),
  )
  curve(a-b-upper, blue-curve)
  curve(a-b-lower, blue-curve)

  // 面板 (a) 文字
  draw.content(P(235, 180), text(size: 12pt)[hexane + 3-methyl pentane], anchor: "center")
  draw.content(P(270, 290), text(size: 11pt)[T = 273 K], anchor: "center")
  draw.content(P(400, 342), text(size: 11pt)[T = 298 K], anchor: "center")

  // ===================================================================
  // 面板 (b) —— n-hexane + 2,3 dimethyl butane
  // ===================================================================
  panel-tag(531, 31, "b")
  panel-axes(570, 995, 7, 1)

  // 黑色曲线 T = 273 K
  let b-k-upper = (
    (570, 431), (574, 411), (578, 403), (583, 398), (590, 392), (610, 383.5),
    (630, 374.5), (650, 370), (675, 365), (700, 357.5), (725, 351.5),
    (750, 346), (775, 338.5), (800, 331), (825, 321.5), (850, 311.5),
    (875, 298), (900, 277.5), (925, 246.5), (950, 197.5), (960, 174.5),
    (970, 152), (975, 142), (977, 135),
  )
  let b-k-lower = (
    (570, 431), (580, 413), (590, 405), (610, 400), (630, 396), (650, 393),
    (675, 390), (700, 387), (725, 384), (750, 381), (775, 378), (800, 376),
    (825, 373), (850, 372), (875, 370), (900, 369), (925, 367), (950, 365),
    (975, 363),
  )
  curve(b-k-upper, black-curve)
  curve(b-k-lower, black-curve)

  // 蓝色曲线 T = 298 K
  let b-b-upper = (
    (570, 431), (574, 419), (580, 408), (590, 399), (595, 396), (620, 386),
    (645, 381), (670, 375), (695, 370), (720, 364), (745, 360), (770, 355),
    (795, 348), (820, 340), (845, 332), (870, 321), (895, 307), (920, 281),
    (945, 243), (970, 197), (978, 185),
  )
  let b-b-lower = (
    (570, 431), (580, 414), (590, 408), (610, 403), (630, 399), (650, 396),
    (675, 394), (700, 392), (725, 390), (750, 388), (775, 386), (800, 384),
    (825, 382), (850, 380), (875, 378), (900, 377), (925, 375), (950, 373),
    (975, 371), (978, 371),
  )
  curve(b-b-upper, blue-curve)
  curve(b-b-lower, blue-curve)

  // 面板 (b) 文字
  draw.content(P(760, 180), text(size: 12pt)[n-hexane + 2,3 dimethyl butane], anchor: "center")
  draw.content(P(815, 237), text(size: 11pt)[T = 273 K], anchor: "center")
  draw.content(P(835, 392), text(size: 11pt)[T = 298 K], anchor: "center")
})
