// =====================================================================
// 图 4.98（原图含 Figure 4.97 图注）—— 液滴粒径分布与 Sauter 平均直径
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_98.png（1062×1171 px）
//
// 内容：
//   * 上排两幅累积粒径分布：(a) H20（实心圆）与 H2000（菱形）；
//     (b) H20（实心圆）与 H18（空心圆），折线连接各数据点；
//   * 中部图注（三行，Figure 4.97: 加粗）；
//   * 下排两幅 Sauter 平均直径 d32 随颗粒质量分数 w 的变化：
//     (a) HDK H20（黑空心方块）与 HDK H18（红空心圆），w = 0.25 处竖直虚线；
//     (b) 单一系列（黑空心方块，带误差棒），三条竖直分区线与 I/II/III 标识。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 1062 : 1171，宽 18 cm
#let u = 18 / 1062
#set page(width: 18cm, height: 1171 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 1 px 对应的磅值（线宽换算）
#let pt-per-px = (18 / 1062 * 72 / 2.54) * 1pt // ≈ 0.478 pt/px

// 调色板
#let c-ink   = rgb("#1A1A1A")
#let c-red   = rgb("#ED1C24")
#let c-gray  = rgb("#6D6E70") // 实心圆与菱形轮廓
#let c-lgray = rgb("#BBBDC0") // 菱形填充
#let c-grid  = rgb("#939597") // 网格线与连接折线

// 线型
#let frame-st = stroke(paint: c-ink, thickness: 2 * pt-per-px)
#let tick-st  = stroke(paint: c-ink, thickness: 1.6 * pt-per-px)
#let grid-st  = stroke(paint: c-grid, thickness: 1.3 * pt-per-px)
#let curve-st = stroke(paint: c-gray, thickness: 2 * pt-per-px, join: "round", cap: "round")

// 标记
#let open-square(cx, cy, col: c-ink) = draw.rect(
  P(cx - 4.5, cy - 4.5), P(cx + 4.5, cy + 4.5), fill: white,
  stroke: stroke(paint: col, thickness: 1.8 * pt-per-px),
)
#let open-circle(cx, cy, col: c-ink) = draw.circle(
  P(cx, cy), radius: 4.8 * u, fill: white,
  stroke: stroke(paint: col, thickness: 1.8 * pt-per-px),
)
#let filled-circle(cx, cy, col: c-gray) = draw.circle(
  P(cx, cy), radius: 5 * u, fill: col, stroke: stroke(paint: c-ink, thickness: 1.5 * pt-per-px),
)
#let diamond(cx, cy) = draw.line(
  P(cx, cy - 5.5), P(cx + 5.5, cy), P(cx, cy + 5.5), P(cx - 5.5, cy), close: true,
  fill: c-lgray, stroke: stroke(paint: c-ink, thickness: 1.5 * pt-per-px),
)

// 折线（像素坐标数组）
#let pl(pts, stroke: curve-st) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: stroke)

// 文本快捷函数
#let txt(body, x, y, size: 11pt, anchor: "base-west", fill: c-ink) = draw.content(
  P(x, y), anchor: anchor, text(size: size, fill: fill, body),
)

// ---------------------------------------------------------------------
// 数据（原图像素坐标）
// ---------------------------------------------------------------------
// 面板 (a)：H2000 菱形（自左下沿曲线逐点上升后在顶部走平）
#let a-diamond = (
  (94.8, 440), (103.5, 440), (112.1, 440), (119.4, 440), (124.3, 418.3),
  (129.6, 397.9), (138.3, 347.6), (146.0, 303), (154.5, 259.5), (162.2, 195.2),
  (170.8, 159.2), (179.5, 135.5), (188, 121), (195.5, 112.5), (204, 105),
  (213, 95), (221.5, 88.7), (229.7, 84.2), (237.5, 80.3), (246.3, 76.6),
  (254.6, 74.1), (263, 72.8), (270.4, 70.1), (279.4, 69.0), (287.7, 69.1),
  (296.5, 68.0), (304.9, 67.7), (312.5, 68.0), (321.3, 67.8), (329.9, 66.5),
  (338.4, 66.9), (345.9, 66.5), (354.9, 66.5), (363.2, 66.5), (371.9, 66.5),
  (380.4, 66.9), (388.0, 66.5), (396.9, 66.5), (405.3, 66.8), (414.0, 66.5),
  (422.6, 66.5), (430.1, 66.5), (438.9, 66.5), (447.3, 66.8), (455.6, 66.5),
  (463.4, 66.6), (472.2, 66.5), (480.9, 66.5), (489.4, 66.6), (497.6, 66.5),
  (505.4, 66.6), (514.5, 66.6),
)
// 面板 (a)：H20 实心圆
#let a-circle = (
  (127.6, 438.7), (136.2, 315.1), (145.0, 229.9), (153.5, 156.7), (161.0, 101.1),
  (169.7, 79.0), (178.1, 70.4), (186.3, 67.2), (194.2, 66.6), (202.7, 66.3),
  (211.3, 66.3), (220.1, 66.3), (228.5, 66.3), (236.4, 66.3), (260, 66.2),
  (300, 66.1), (350, 66.1), (400, 66.1),
)
// 面板 (b)：H18 空心圆
#let b-open = (
  (637.5, 435), (642.5, 426.5), (646.5, 406.5), (651, 382), (655.5, 356),
  (660, 330), (666.8, 307.7), (678.5, 250.7), (688.4, 201.4), (697.1, 159.5),
  (706.9, 125.9), (716.7, 106.2), (726.6, 90.1), (735.2, 79.0), (745, 74.7),
  (754.7, 70.5), (763.8, 69.1), (773, 67.7), (782.9, 67.8), (792.9, 66.6),
  (802.2, 66.6), (811.3, 66.5), (821.3, 66.5), (831.2, 66.5), (840.6, 66.5),
  (849.7, 66.6), (859.6, 66.5), (870.3, 66.5),
)
// 面板 (b)：H20 实心圆
#let b-filled = (
  (637.6, 435.2), (642.6, 426.5), (646.4, 406.6), (651.2, 382), (655.0, 344.9),
  (659.9, 301.5), (663.6, 257.0), (668.6, 205.0), (672.4, 159.4), (677.3, 124.6),
  (681.0, 100.0), (685.9, 86.4), (689.2, 78.1), (695, 72), (705, 69),
  (720, 67), (741.6, 66.5), (760, 66.2), (800, 66.1), (850, 66.1), (870, 66.1),
)

// 底部面板 (a)：HDK H20（黑空心方块）与 HDK H18（红空心圆）
#let da-square = ((166.0, 895.5), (249.5, 984.5), (334.0, 1018.5), (417.5, 1035.5))
#let da-circle = ((166.0, 810.0), (249.8, 840.8), (333.9, 939.2), (417.9, 936.2))

// 底部面板 (b)：单一系列（黑空心方块）(x, y, 误差棒半长)
#let db-square = (
  (644, 817.5, 8), (650.8, 918.1, 8), (657, 951.5, 8), (662, 998.5, 8),
  (682.5, 930, 8), (701.5, 918.7, 8), (721, 934, 8), (817, 999, 8),
  (913, 1019.7, 8), (1009, 1022, 8),
)

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (18, -1171 * u), fill: white, stroke: none)

  // ===================================================================
  // 上排两幅累积粒径分布
  // ===================================================================
  for (x0, x1, letter, px, cx) in ((95, 514, "(a)", 28, 40), (618, 1038, "(b)", 551, 575)) {
    // 水平网格线（0.2–0.8）
    for k in range(1, 5) {
      let yy = 439 - k * 0.2 * 373
      draw.line(P(x0, yy), P(x1, yy), stroke: grid-st)
    }
    // 坐标框
    draw.rect(P(x0, 66), P(x1, 439), fill: none, stroke: frame-st)
    // 刻入式刻度
    for k in range(0, 6) {
      let xx = x0 + k * 10 * (x1 - x0) / 50
      draw.line(P(xx, 439), P(xx, 439 - 8), stroke: tick-st)
    }
    for k in range(0, 6) {
      let yy = 439 - k * 0.2 * 373
      draw.line(P(x0, yy), P(x0 + 8, yy), stroke: tick-st)
    }
    // 刻度文字
    for k in range(0, 6) {
      let xx = x0 + k * 10 * (x1 - x0) / 50
      txt(str(k * 10), xx, 468, size: 11pt, anchor: "base")
      let v = k * 0.2
      let s = if k == 0 { "0" } else if k == 5 { "1" } else { str(calc.round(v, digits: 1)) }
      txt(s, x0 - 8, 439 - k * 0.2 * 373 + 5, size: 11pt, anchor: "base-east")
    }
    // 轴标题
    txt([Drop diameter d [μm]], (x0 + x1) / 2, 501, size: 12.5pt, anchor: "base")
    draw.content(
      P(px - 3, 252.5),
      anchor: "center",
      rotate(-90deg, reflow: true, text(size: 12.5pt, fill: c-ink)[Cumulative distribution $Q_0$ [-]]),
    )
    // 面板标号圆圈（原图为粗斜体）
    draw.circle(P(cx, 32), radius: 17.5 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
    draw.content(P(cx, 39), anchor: "base", text(size: 12pt, fill: c-ink, weight: "bold", style: "italic", letter))
  }

  // 面板 (a) 数据：菱形 + 实心圆（先画折线再画标记）
  pl(a-diamond.map(((x, y)) => (x, y)), stroke: stroke(paint: c-lgray, thickness: 2.4 * pt-per-px, join: "round"))
  pl(a-circle, stroke: stroke(paint: c-gray, thickness: 2.2 * pt-per-px, join: "round"))
  for (x, y) in a-diamond { diamond(x, y) }
  for (x, y) in a-circle { filled-circle(x, y) }

  // 面板 (a) 图例框
  draw.rect(P(169, 345), P(295, 408), fill: white, stroke: stroke(paint: c-ink, thickness: 2 * pt-per-px), radius: 9 * u)
  pl(((196, 359), (222, 359)), stroke: stroke(paint: c-lgray, thickness: 2.2 * pt-per-px))
  diamond(209, 359)
  txt([H2000], 232, 365, size: 12pt)
  pl(((196, 390), (222, 390)), stroke: stroke(paint: c-gray, thickness: 2.2 * pt-per-px))
  filled-circle(209, 390)
  txt([H20], 232, 396, size: 12pt)
  // 右侧 d32 数值框
  draw.rect(P(315, 345), P(467, 408), fill: white, stroke: stroke(paint: c-ink, thickness: 2 * pt-per-px), radius: 9 * u)
  txt([#text(style: "italic")[d]#sub[3,2]= 12.4 μm], 330, 365, size: 12pt)
  txt([#text(style: "italic")[d]#sub[3,2]= 6.6 μm], 330, 396, size: 12pt)

  // 面板 (b) 数据：空心圆 + 实心圆
  pl(b-open, stroke: stroke(paint: c-lgray, thickness: 2.2 * pt-per-px, join: "round"))
  pl(b-filled, stroke: stroke(paint: c-gray, thickness: 2.2 * pt-per-px, join: "round"))
  for (x, y) in b-open { open-circle(x, y) }
  for (x, y) in b-filled { filled-circle(x, y) }

  // 面板 (b) 图例框
  draw.rect(P(751, 345), P(861, 408), fill: white, stroke: stroke(paint: c-ink, thickness: 2 * pt-per-px), radius: 9 * u)
  pl(((780, 359), (806, 359)), stroke: stroke(paint: c-lgray, thickness: 2.2 * pt-per-px))
  open-circle(793, 359)
  txt([H18], 816, 365, size: 12pt)
  pl(((780, 390), (806, 390)), stroke: stroke(paint: c-gray, thickness: 2.2 * pt-per-px))
  filled-circle(793, 390)
  txt([H20], 816, 396, size: 12pt)
  // 右侧 d32 数值框
  draw.rect(P(876, 345), P(1032, 408), fill: white, stroke: stroke(paint: c-ink, thickness: 2 * pt-per-px), radius: 9 * u)
  txt([#text(style: "italic")[d]#sub[3,2]= 10.2 μm], 890, 365, size: 12pt)
  txt([#text(style: "italic")[d]#sub[3,2]= 6.5 μm], 890, 396, size: 12pt)

  // ===================================================================
  // 图注（三行）
  // ===================================================================
  draw.content(
    P(14, 568), anchor: "base-west",
    text(size: 13pt, fill: c-ink)[#text(weight: "bold")[Figure 4.97:] Drop size distributions of w/o PEs stabilized by 1 wt% of (a) H20 and H2000,],
  )
  txt([water:1-dodecene 1:3 v/v, prepared with UT and (b) H20 and H18, water:dodecene 1:3 w/w,], 14, 601, size: 13pt)
  txt([prepared with US. Distributions are a mean of triplicate measurements [111, 145].], 14, 634, size: 13pt)

  // ===================================================================
  // 下排面板 (a)：d32 vs 颗粒质量分数 w（0–20 μm，w 0–1.0）
  // ===================================================================
  // 面板标号圆圈
  for (px, letter) in ((30, "(a)"), (563, "(b)")) {
    draw.circle(P(px, 719), radius: 17.5 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
    txt([#letter], px, 726, size: 12pt, anchor: "base")
  }

  // —— 面板 (a) 坐标：x 82..467（0→82，1.0→418），y 784..1095（20→784，0→1095）——
  let ax(w) = 82 + w * 336
  let ay(v) = 1095 - v * 15.55
  draw.rect(P(82, 784), P(467, 1095), fill: none, stroke: frame-st)
  // 刻度
  for w in (0, 0.25, 0.5, 0.75, 1.0) {
    draw.line(P(ax(w), 1095), P(ax(w), 1087), stroke: tick-st)
    draw.line(P(ax(w), 784), P(ax(w), 792), stroke: tick-st)
    let s = if w == 0 { "0" } else if w == 1.0 { "1" } else { str(w) }
    txt(s, ax(w), 1118, size: 12pt, anchor: "base")
  }
  for v in (0, 5, 10, 15, 20) {
    draw.line(P(82, ay(v)), P(90, ay(v)), stroke: tick-st)
    draw.line(P(467, ay(v)), P(459, ay(v)), stroke: tick-st)
    txt(str(v), 74, ay(v) + 5, size: 12pt, anchor: "base-east")
  }
  // 轴标题
  txt([particle mass fraction w [wt%]], 274, 1150, size: 13pt, anchor: "base")
  draw.content(
    P(30, 940),
    anchor: "center",
    rotate(-90deg, reflow: true, text(size: 13pt, fill: c-ink)[Sauter mean diameter $d_("3,2")$ [μm]]),
  )
  // w = 0.25 处竖直虚线
  for k in range(0, 18) {
    let y1 = 784 + k * 18
    draw.line(P(ax(0.25), y1), P(ax(0.25), calc.min(y1 + 10, 1095)),
      stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
  }
  // "unstable PEs" 文字与向左箭头
  txt([unstable], 128, 744, size: 11pt, anchor: "base")
  txt([PEs], 128, 766, size: 11pt, anchor: "base")
  draw.line(P(168, 772), P(88, 772), stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
  draw.line(P(88, 772), P(98, 767), stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
  draw.line(P(88, 772), P(98, 777), stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))

  // 数据折线与标记
  pl(da-square, stroke: stroke(paint: c-ink, thickness: 1.9 * pt-per-px, join: "round"))
  for (x, y) in da-square { open-square(x, y) }
  pl(da-circle, stroke: stroke(paint: c-red, thickness: 1.9 * pt-per-px, join: "round"))
  for (x, y) in da-circle { open-circle(x, y, col: c-red) }

  // 图例框
  draw.rect(P(347, 795), P(468, 841), fill: white, stroke: stroke(paint: c-ink, thickness: 1.8 * pt-per-px), radius: 8 * u)
  pl(((357, 808), (388, 808)), stroke: stroke(paint: c-ink, thickness: 1.9 * pt-per-px))
  open-square(372.5, 808)
  txt([HDK H20], 392, 813, size: 8.2pt)
  pl(((357, 828), (388, 828)), stroke: stroke(paint: c-red, thickness: 1.9 * pt-per-px))
  open-circle(372.5, 828, col: c-red)
  txt([HDK H18], 392, 833, size: 8.2pt)

  // ===================================================================
  // 下排面板 (b)：d32 vs w（0–80 μm，w 0–1.0）
  // ===================================================================
  // x：0→625，1.0→1009（385 px/单位）；y：0→1095，80→784（3.8875 px/单位）
  let bx(w) = 625 + w * 385
  let by(v) = 1095 - v * 3.8875
  draw.rect(P(625, 784), P(1047, 1095), fill: none, stroke: frame-st)
  // 竖直分区线（w = 0.1 与 w = 0.2）
  for w in (0.1, 0.2) {
    draw.line(P(bx(w), 784), P(bx(w), 1095), stroke: stroke(paint: c-ink, thickness: 1.5 * pt-per-px))
    draw.line(P(bx(w), 784), P(bx(w), 776), stroke: tick-st)
  }
  // 刻度
  for (k, s) in ("0", "0.2", "0.4", "0.6", "0.8", "1").enumerate() {
    let w = k * 0.2
    draw.line(P(bx(w), 1095), P(bx(w), 1087), stroke: tick-st)
    draw.line(P(bx(w), 784), P(bx(w), 792), stroke: tick-st)
    txt(s, bx(w), 1118, size: 12pt, anchor: "base")
  }
  draw.line(P(bx(0.1), 1095), P(bx(0.1), 1087), stroke: tick-st)
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80) {
    draw.line(P(625, by(v)), P(633, by(v)), stroke: tick-st)
    draw.line(P(1047, by(v)), P(1039, by(v)), stroke: tick-st)
    txt(str(v), 617, by(v) + 5, size: 12pt, anchor: "base-east")
  }
  // 轴标题
  txt([particle mass fraction w [wt%]], 836, 1150, size: 13pt, anchor: "base")
  draw.content(
    P(573, 940),
    anchor: "center",
    rotate(-90deg, reflow: true, text(size: 13pt, fill: c-ink)[Sauter mean diameter $d_("3,2")$ [μm]]),
  )

  // 数据：误差棒 + 折线 + 空心方块
  for (x, y, h) in db-square {
    draw.line(P(x, y - h), P(x, y + h), stroke: stroke(paint: c-ink, thickness: 1.4 * pt-per-px))
    draw.line(P(x - 4, y - h), P(x + 4, y - h), stroke: stroke(paint: c-ink, thickness: 1.4 * pt-per-px))
    draw.line(P(x - 4, y + h), P(x + 4, y + h), stroke: stroke(paint: c-ink, thickness: 1.4 * pt-per-px))
  }
  pl(db-square.map(((x, y, h)) => (x, y)), stroke: stroke(paint: c-ink, thickness: 1.9 * pt-per-px, join: "round"))
  for (x, y, h) in db-square { open-square(x, y) }

  // 区域标号 I / II / III（斜体衬线，位于 y≈1058）
  let roman(s, x) = draw.content(P(x, 1070), anchor: "base", text(size: 17pt, fill: c-ink, s))
  roman([I], 645)
  roman([II], 684)
  roman([III], 789)
})
