// =====================================================================
// 图 5.46 —— 周期补料/生产过程中的底物与产物浓度时序示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_46.png（704×544 px）
//
// 画面构成：
//   * 黑轴坐标系（x 轴为时间、y 轴为浓度），无刻度；
//   * 蓝色实线 Substrate：每个周期起始瞬时跃升，随后指数衰减回基线；
//   * 橙色虚线 Product：周期内由低基线快速上升至平台，平台末端垂直跌回基线；
//   * 细竖线标出周期边界（上部实线、下部虚线），顶部双箭头标注 "Cycle i"；
//   * 左侧尺寸线标注 "Preparation Time"，底部双箭头标注 "Time Horizon"；
//   * 右上角圆角图例框：蓝实线 Substrate、橙虚线 Product。
//
// 绘制约定：
//   * 全部由 CeTZ 显式绘制，曲线用 draw.hobby 过实测采样点平滑连接；
//   * 坐标沿用原图像素（左上原点，y 向下），用 P(x, y) 换算到画布（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 704 : 544，宽 14 cm ----------
#let u = 14 / 704
#set page(width: 14cm, height: 544 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------- 调色板（取自原图） ----------
#let c-ink    = rgb("#221F20") // 坐标轴、箭头、文字
#let c-blue   = rgb("#18AEE4") // 底物 Substrate 曲线
#let c-orange = rgb("#FDBD29") // 产物 Product 曲线
#let c-white  = rgb("#FFFFFF")

// ---------- 线型 ----------
// 坐标轴（原图约 3.5 px）
#let axis-stroke = stroke(paint: c-ink, thickness: 1.7pt, cap: "round", join: "round")
// 尺寸线/周期边界/箭头细线（原图约 2 px，端点为圆头）
#let thin-stroke = stroke(paint: c-ink, thickness: 1.15pt, cap: "round", join: "round")
// 蓝色实线曲线（原图约 4 px）
#let blue-stroke = stroke(paint: c-blue, thickness: 2.2pt, cap: "round", join: "round")
// 橙色虚线曲线：长划线段（原图约 22 px 实、9 px 空，线宽约 4.5 px）
#let orange-stroke = stroke(
  paint: c-orange,
  thickness: 2.4pt,
  cap: "round",
  join: "round",
  dash: (array: (11.5pt, 5pt)),
)
// 周期边界线下部虚线（原图 8 px 实、24 px 空）
#let dash-grid = stroke(
  paint: c-ink,
  thickness: 1.0pt,
  cap: "butt",
  dash: (array: (4.3pt, 12.8pt)),
)

// ---------- 蓝色底物曲线：上升沿 x0 + 指数衰减段 ----------
// 衰减段采样点（相对脉冲起点 x0 的偏移 dx 与绝对 y，单位 px）
// 由原图逐列提取，y=158 为峰值、y=450.5 为基线
#let blue-decay = (
  (0, 158), (5, 186), (10, 261), (15, 309), (20, 344), (25, 371),
  (30, 390), (35, 405), (40, 415), (45, 423), (50, 429), (55, 434),
  (60, 437), (65, 440), (70, 442), (75, 444), (80, 445), (85, 446),
  (100, 447), (110, 448), (120, 449), (132, 450.5),
)
// 四个补料脉冲的起始 x（周期长度约 147.3 px）
#let blue-starts = (42.5, 190.5, 337.5, 484.5)

// ---------- 橙色产物曲线：每个周期的上升段（相对上升起点的偏移） ----------
// 由 y=407.5 的基线平滑升至 y=211 的平台
#let orange-rise = (
  (0, 407.5), (3, 388), (7, 350), (11, 320), (15, 295), (19, 281),
  (23, 265), (27, 255), (31, 249), (35, 240), (39, 234), (43, 229),
  (47, 225), (55, 220), (63, 217), (71, 215), (79, 213), (87, 212),
  (95, 211.5), (100, 211),
)
// 每个周期的 (上升起点 s, 垂直跌落点 d)，取自原图实测
#let orange-cycles = (
  (45.0, 144.0),
  (192.2, 290.5),
  (339.4, 437.5),
  (486.4, 583.5),
)
// 橙色低基线的各段（x 起止）
#let orange-lows = (
  (21, 45),
  (144, 192.2),
  (290.5, 339.4),
  (437.5, 486.4),
  (583.5, 634),
)

// =====================================================================
#canvas({
  // 白色底矩形，固定画布边界
  draw.rect((0pt, 0pt), (14cm, -544 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 1. 周期边界竖线（x = 290.5 与 x = 436.5）
  //    上部实线到 y=213，中段虚线，底部再接一段实线到坐标轴
  // ===================================================================
  for x in (290.5, 436.5) {
    draw.line(P(x, 14), P(x, 211), stroke: thin-stroke)
    draw.line(P(x, 237), P(x, 405), stroke: dash-grid)
    draw.line(P(x, 413), P(x, 452), stroke: thin-stroke)
  }

  // ===================================================================
  // 2. 坐标轴与轴箭头
  // ===================================================================
  // x 轴：从 y 轴到右端，末端开口箭头
  draw.line(P(25, 454.5), P(690, 454.5), stroke: axis-stroke)
  draw.line(P(690, 454.5), P(676, 442.5), stroke: thin-stroke)
  draw.line(P(690, 454.5), P(676, 466.5), stroke: thin-stroke)
  // y 轴：从原点向上，顶端开口箭头
  draw.line(P(26.5, 456), P(26.5, 104), stroke: axis-stroke)
  draw.line(P(26.5, 104), P(14, 118), stroke: thin-stroke)
  draw.line(P(26.5, 104), P(39, 118), stroke: thin-stroke)

  // ===================================================================
  // 3. 尺寸标注线
  // ===================================================================
  // 顶部 "Cycle i" 双箭头：x 290 → 436，y = 51
  draw.line(P(290.5, 51), P(436.5, 51), stroke: thin-stroke)
  draw.line(P(290.5, 51), P(305, 39), stroke: thin-stroke)   // 左箭头（指向左）
  draw.line(P(290.5, 51), P(305, 63), stroke: thin-stroke)
  draw.line(P(436.5, 51), P(422, 39), stroke: thin-stroke)   // 右箭头（指向右）
  draw.line(P(436.5, 51), P(422, 63), stroke: thin-stroke)

  // 左中 "Preparation Time" 尺寸线：y = 122.5，从 x 95 到 x 350
  // 在周期边界 x=290 处有向右箭头，在 x=338 的短刻线处有向左箭头
  draw.line(P(95, 122.5), P(350, 122.5), stroke: thin-stroke)
  draw.line(P(290.5, 122.5), P(283, 117), stroke: thin-stroke) // 指向右
  draw.line(P(290.5, 122.5), P(283, 128), stroke: thin-stroke)
  draw.line(P(338, 122.5), P(351, 112.5), stroke: thin-stroke) // 指向左
  draw.line(P(338, 122.5), P(351, 132.5), stroke: thin-stroke)
  // x=338 处的竖直短刻线（标示 Preparation Time 的终点）
  draw.line(P(338, 93), P(338, 156), stroke: thin-stroke)

  // 底部 "Time Horizon" 双箭头：y = 516.5，x 44.5 → 632.5
  draw.line(P(44.5, 516.5), P(632.5, 516.5), stroke: thin-stroke)
  draw.line(P(44.5, 516.5), P(56.5, 506), stroke: thin-stroke)   // 左箭头
  draw.line(P(44.5, 516.5), P(56.5, 527), stroke: thin-stroke)
  draw.line(P(632.5, 516.5), P(620.5, 506), stroke: thin-stroke) // 右箭头
  draw.line(P(632.5, 516.5), P(620.5, 527), stroke: thin-stroke)
  // 两端的竖直延伸线：从 x 轴下方一直拉到尺寸线以下
  draw.line(P(44.5, 456), P(44.5, 530), stroke: thin-stroke)
  draw.line(P(632.5, 456), P(632.5, 530), stroke: thin-stroke)

  // ===================================================================
  // 4. 橙色虚线 Product 曲线（先画低基线段，再画各周期的上升—平台—跌落）
  // ===================================================================
  for (a, b) in orange-lows {
    draw.line(P(a, 407.5), P(b, 407.5), stroke: orange-stroke)
  }
  for (s, d) in orange-cycles {
    // 上升段：沿实测采样点的平滑曲线
    let rise-pts = orange-rise.map(((dx, dy)) => P(s + dx, dy))
    draw.hobby(..rise-pts, stroke: orange-stroke)
    // 平台段（y=211）到跌落点
    draw.line(P(s + 100, 211), P(d, 211), stroke: orange-stroke)
    // 垂直跌落回低基线
    draw.line(P(d, 211), P(d, 407.5), stroke: orange-stroke)
  }

  // ===================================================================
  // 5. 蓝色实线 Substrate 曲线
  // ===================================================================
  // 全局低基线（略高于 x 轴）
  draw.line(P(34, 450.5), P(632, 450.5), stroke: blue-stroke)
  for x0 in blue-starts {
    // 瞬时跃升的竖直边
    draw.line(P(x0, 450.5), P(x0, 158), stroke: blue-stroke)
    // 指数衰减段
    let decay-pts = blue-decay.map(((dx, dy)) => P(x0 + dx, dy))
    draw.hobby(..decay-pts, stroke: blue-stroke)
  }

  // ===================================================================
  // 6. 右上角图例
  // ===================================================================
  draw.rect(
    P(501, 26), P(691, 110),
    radius: 12 * u,
    fill: c-white,
    stroke: stroke(paint: c-ink, thickness: 1.15pt),
  )
  // 图例中的蓝色实线样本
  draw.line(P(512, 52), P(569, 52), stroke: blue-stroke)
  // 图例中的橙色虚线样本（两段短划）
  draw.line(
    P(514, 81.5), P(570, 81.5),
    stroke: stroke(
      paint: c-orange,
      thickness: 2.2pt,
      cap: "round",
      dash: (array: (7pt, 3pt)),
    ),
  )
  draw.content(P(583, 50.5), anchor: "west", text(size: 11.5pt, weight: "bold", fill: c-ink, "Substrate"))
  draw.content(P(583, 80.5), anchor: "west", text(size: 11.5pt, weight: "bold", fill: c-ink, "Product"))

  // ===================================================================
  // 7. 文字标注
  // ===================================================================
  // "Cycle i"（i 为斜体）
  draw.content(
    P(370.5, 31),
    anchor: "center",
    text(size: 13pt, fill: c-ink, [Cycle #emph[i]]),
  )
  // "Preparation Time"：位于左侧尺寸线上方
  draw.content(
    P(100, 105),
    anchor: "west",
    text(size: 13pt, fill: c-ink, "Preparation Time"),
  )
  // "Time Horizon"：位于底部尺寸线上方居中
  draw.content(
    P(338.5, 494),
    anchor: "center",
    text(size: 13pt, fill: c-ink, "Time Horizon"),
  )
})
