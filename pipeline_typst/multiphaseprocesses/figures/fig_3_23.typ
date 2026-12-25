// =====================================================================
// 图 3.23 —— DMF + 癸烷 + 醛三元双水相体系的界面张力与界面浓度分布
//   面板 (a)：液-液界面张力 σ^{LLE} 随醛的摩尔分数 x^F_aldehyde 的变化，
//             四条实线分别为 decanal（红）、dodecanal（蓝）、butanal（黑）、
//             octanal（绿）的关联曲线，方块为实验数据点；
//   面板 (b)：界面附近醛的摩尔分数 x_ald 沿界面法向距离 z 的分布曲线。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_23.png（1000×536 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点、y 向下），用 P(x, y) 换算到画布；
//   * 曲线逐点取样后以折线连接；方块数据点由统一函数 square() 绘制；
//   * 两个面板的坐标框分别位于 x=81.5..470.5 与 x=588.5..981.5。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例 1000 : 536，宽 18 cm
#let u = 18 / 1000
#set page(width: 18cm, height: 536 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色与基本样式（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#231F20")
#let c-red   = rgb("#ED1C24")
#let c-blue  = rgb("#0EAEE5")
#let c-green = rgb("#89C763")
#let ink-st  = stroke(paint: c-ink, thickness: 1pt)
#let sw-curve = 1.5pt // 实线曲线线宽

// 折线（输入像素坐标点列）
#let poly(pts, col, thickness: sw-curve) = {
  let st = stroke(paint: col, thickness: thickness)
  for i in range(1, pts.len()) {
    let a = pts.at(i - 1)
    let b = pts.at(i)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
  }
}

// 实验数据方块：中心 (cx, cy)，边长 9 px，黑色描边 + 指定填充色
#let square(cx, cy, fill-color) = {
  let h = 4.5
  draw.rect(
    P(cx - h, cy - h),
    P(cx + h, cy + h),
    fill: fill-color,
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
// 面板编号：带圈斜体衬线小写字母（与原图左上角一致）
#let panel-tag(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 19 * u, fill: white, stroke: ink-st)
  draw.content(P(cx, cy), anchor: "center",
    text(font: "Times New Roman", size: 17pt, style: "italic", weight: "bold", fill: c-ink, letter))
}

#canvas({
  // 白色底板：铺满整页，固定画布边界
  draw.rect(P(0, 0), P(1000, 536), fill: white, stroke: none)

  // ===================================================================
  // 面板 (a)：σ^{LLE}–x 曲线（坐标框 x=81.5~470.5，y=86.5~446.5）
  // ===================================================================
  {
    // --- 坐标框 ---
    panel-tag(36, 33, [a])
    draw.rect(P(81.5, 86.5), P(470.5, 446.5), stroke: ink-st, fill: none)

    // --- 横轴刻度（向外，即向下），主刻度对应 0.05（间距 70.6 px），次刻度 0.025 ---
    //   主刻度位置：x = 82 + k*70.6（0.00, 0.05, …, 0.25），次刻度位于其间
    for k in range(0, 11) {
      let x = 82 + k * 35.3
      let len = if calc.even(k) { 13 } else { 7 }
      draw.line(P(x, 446.5), P(x, 446.5 + len), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
    // --- 纵轴刻度（向内，即向右），每 0.5 一格（21.1 px），整数格为长刻度 ---
    for k in range(0, 17) {
      let y = 446.5 - k * 21.1
      let len = if calc.even(k) { 13 } else { 8 }
      draw.line(P(81.5, y), P(81.5 + len, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }

    // --- 横轴数字标注（y≈476） ---
    for (i, s) in ((0, "0.00"), (1, "0.05"), (2, "0.10"), (3, "0.15"), (4, "0.20"), (5, "0.25")) {
      draw.content(P(82 + i * 70.6, 478), anchor: "center", text(fill: c-ink, [#s]))
    }
    // --- 纵轴数字标注（x≈74 右对齐） ---
    for i in range(0, 9) {
      draw.content(P(74, 446.5 - i * 42.25), anchor: "east", text(fill: c-ink, [#str(i)]))
    }

    // --- 轴标题 ---
    draw.content(P(30, 280), anchor: "center", angle: 90deg,
      text(fill: c-ink, size: 10.5pt)[#text(style: "italic")[σ]#super[LLE] (mN/m)])
    draw.content(P(268, 514), anchor: "center", text(fill: c-ink, size: 10.5pt)[#text(style: "italic")[x]#super[F]#sub[醛]])

    // --- 四条关联曲线 ---
    // decanal（红）：自 (108, 115) 下降至 (417, 371)
    poly((
      (108, 115), (112, 124), (117, 137), (125, 162), (135, 192), (145, 210),
      (155, 225), (165, 241), (180, 262), (200, 280), (225, 300), (250, 315),
      (275, 329), (300, 339), (325, 348), (350, 355), (375, 362), (400, 367),
      (417, 371),
    ), c-red)
    // dodecanal（蓝）：自 (99, 150) 下降至 (297, 352)
    poly((
      (99, 150), (103, 167), (111, 185), (119, 217), (127, 239), (135, 258),
      (143, 275), (151, 285), (159, 296), (167, 304), (175, 310), (183, 315),
      (191, 319), (199, 323), (215, 330), (231, 336), (247, 340), (263, 343),
      (279, 347), (297, 352),
    ), c-blue)
    // butanal（黑）：自 (100, 332) 下降至 (415, 430)
    poly((
      (100, 332), (115, 335), (127, 341), (140, 344), (155, 349), (170, 355),
      (185, 360), (200, 366), (215, 372), (230, 378), (245, 384), (260, 389),
      (275, 394), (290, 399), (305, 404), (320, 408), (335, 413), (350, 416),
      (365, 420), (380, 423), (395, 426), (415, 430),
    ), c-ink)
    // octanal（绿）：自 (110, 346) 下降至 (292, 438)
    poly((
      (110, 346), (125, 353), (140, 363), (155, 375), (170, 386), (185, 393),
      (200, 401), (215, 409), (230, 415), (245, 421), (260, 428), (275, 433),
      (292, 438),
    ), c-green)

    // --- 实验数据方块 ---
    // decanal（红）
    for (x, y) in ((109, 160.5), (172.5, 272.5), (299.5, 377.5), (368, 407.5)) {
      square(x, y, c-red)
    }
    // dodecanal（蓝）
    for (x, y) in ((110.5, 180.5), (154.5, 280.5), (202, 330.5), (248.5, 360.5), (293.5, 383.5)) {
      square(x, y, c-blue)
    }
    // butanal（黑）
    for (x, y) in ((126.6, 341.4), (169, 356.5), (216.5, 375), (262.5, 388.5), (308, 400), (349, 411)) {
      square(x, y, c-ink)
    }
    // octanal（绿）
    for (x, y) in ((116.5, 355.5), (138, 369.5), (166.5, 388), (216.5, 414.5), (267, 431.9)) {
      square(x, y, c-green)
    }

    // --- 曲线名称标注 ---
    // 原图 (a) 面板中的曲线名称使用无衬线字体
    draw.content(P(285, 157), anchor: "center", text(font: "Arial", fill: c-ink, size: 13pt)[DMF+decane+aldehyde])
    draw.content(P(219, 209), anchor: "center", text(font: "Arial", fill: c-blue, size: 13pt)[十二醛])
    draw.content(P(338, 316), anchor: "center", text(font: "Arial", fill: c-red, size: 13pt)[癸醛])
    draw.content(P(128, 311), anchor: "center", text(font: "Arial", fill: c-ink, size: 13pt)[丁醛])
    draw.content(P(134, 417), anchor: "center", text(font: "Arial", fill: c-green, size: 13pt)[辛醛])
  }

  // ===================================================================
  // 面板 (b)：x_ald 沿 z 的分布（坐标框 x=588.5~981.5，y=86.5~449.5）
  // ===================================================================
  {
    // --- 坐标框 ---
    panel-tag(514, 33, [b])
    draw.rect(P(588.5, 86.5), P(981.5, 449.5), stroke: ink-st, fill: none)

    // --- 横轴刻度（向外，自 0 到 2.5，每 0.1 一格：15.42 px；0.5 为长刻度） ---
    //   原图 0.0 位于 x=588.5、2.5 位于 x=974，25 格等距
    for k in range(0, 26) {
      let x = 588.5 + k * 15.42
      // 主刻度（0.5 的整数倍）长 8 px，其余短 4 px
      let long = k == 0 or k == 5 or k == 10 or k == 15 or k == 20 or k == 25
      draw.line(P(x, 449.5), P(x, 449.5 + if long { 8 } else { 4 }), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
    // --- 纵轴刻度（向内，每 0.01 一格：36.3 px；每 0.02 为长刻度） ---
    for k in range(0, 11) {
      let y = 449.5 - k * 36.3
      let len = if calc.even(k) { 13 } else { 7 }
      draw.line(P(588.5, y), P(588.5 + len, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }

    // --- 横轴数字标注（y≈471） ---
    for (i, s) in ((0, "0.0"), (1, "0.5"), (2, "1.0"), (3, "1.5"), (4, "2.0"), (5, "2.5")) {
      draw.content(P(588.5 + i * 77.1, 472), anchor: "center", text(fill: c-ink, [#s]))
    }
    // --- 纵轴数字标注（x≈581 右对齐） ---
    for (i, s) in ((0, "0.00"), (1, "0.02"), (2, "0.04"), (3, "0.06"), (4, "0.08"), (5, "0.10")) {
      draw.content(P(581, 449.5 - i * 72.6), anchor: "east", text(fill: c-ink, [#s]))
    }

    // --- 轴标题 ---
    draw.content(P(531, 268), anchor: "center", angle: 90deg,
      text(fill: c-ink, size: 10.5pt)[#text(style: "italic")[x]#sub[醛]])
    draw.content(P(786, 511), anchor: "center", text(fill: c-ink, size: 10.5pt)[z (nm)])

    // --- 三条浓度分布曲线 ---
    // decanal（红）：峰值约 0.0875，位于 z≈0.67
    poly((
      (588.5, 290), (605, 273), (620, 252), (635, 223), (650, 188), (665, 158),
      (680, 139), (695, 132), (710, 137.5), (725, 153), (740, 173.5), (755, 197),
      (770, 220.5), (785, 243), (800, 265), (815, 285), (830, 301), (845, 314.5),
      (860, 325.5), (875, 334.5), (890, 342.5), (905, 348.5), (920, 353.5),
      (935, 357.5), (950, 361.5), (965, 364), (981, 366.5),
    ), c-red)
    // dodecanal（蓝）：峰值约 0.076，位于 z≈0.70
    poly((
      (588.5, 336), (605, 328), (620, 311.5), (635, 279), (650, 243), (665, 207),
      (680, 183), (695, 173.5), (710, 176.5), (725, 190), (740, 208.5), (755, 229),
      (770, 249), (785, 269), (800, 285), (815, 298), (830, 307.5), (845, 318),
      (860, 321.5), (875, 326.5), (890, 330.5), (905, 334.5), (920, 337.5),
      (935, 340.5), (950, 343.5), (965, 345.5), (981, 347),
    ), c-blue)
    // butanal（黑）：峰值约 0.058，位于 z≈0.75，终点止于 z≈2.2
    poly((
      (588.5, 402), (605, 396.5), (620, 387.5), (635, 367.5), (650, 328),
      (665, 289.5), (680, 261), (695, 244.5), (710, 239.5), (725, 242.5),
      (740, 252.5), (755, 265.5), (770, 279), (785, 290.5), (800, 299.5),
      (815, 305.5), (830, 310), (845, 313.5), (860, 316.5), (875, 319.5),
      (890, 321.5), (905, 323.5), (920, 325.5), (927, 326.5),
    ), c-ink)

    // --- 曲线名称标注 ---
    draw.content(P(845, 203), anchor: "center", text(fill: c-red, size: 13pt)[十二醛])
    draw.content(P(866, 254), anchor: "center", text(fill: c-blue, size: 13pt)[辛醛])
    draw.content(P(730, 301), anchor: "center", text(fill: c-ink, size: 13pt)[丁醛])
    draw.content(P(798, 419), anchor: "center", text(fill: c-ink, size: 13.5pt, weight: "bold")[DMF+decane+aldehyde])
  }
})
