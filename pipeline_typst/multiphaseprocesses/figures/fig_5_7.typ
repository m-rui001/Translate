// =====================================================================
// 图 5.7 —— 某合成气-反应-分离-精馏工艺的详细流程图（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_7.png（1041×557 px）
//
// 图面要素：
//   * 左侧 Feed Section：进料块 1/2/3 → 圈形节点 4/5/6 → 六边形 F1~F3 → 7；
//   * F4 由底部循环线（来自塔 21 塔底）引入；F5 为反应器与 7 之间的循环；
//   * 合成气经 F6 进入反应器（内含 8/9 两段与下降箭头），顶部出 F7，
//     侧线出空白六边形；反应器底部经 F8 → 10 → F9~F11 进入沉降器；
//   * 沉降器（11/12/13 与三个白三角）分三路：顶部经 F12 → 14（油管/音量键）
//     → F15 → 17，底部 13 → 6 → 20 → F14；12 → 6 → 19 → F13；
//   * 17 顶部经 F19 → 22；右侧经 18 → F16 → 21（塔）；17/塔 21 经 15
//     （排气管体积）与 F17/F18 相连；21 塔底循环回 F4；
//   * 空白六边形与灰/黄虚线框等均按原图位置还原。
// 所有坐标均沿用原图像素值（左上原点、y 向下），经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1041 : 557，宽 24 cm
#let u = 24 / 1041
#set page(width: 24cm, height: 557 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink    = rgb("#221F20") // 线条与文字
#let c-gray   = rgb("#939597") // 深灰设备块
#let c-light  = rgb("#BBBDC0") // 浅灰设备块
#let c-cyan   = rgb("#0EAEE5") // 六边形流股标签、蓝色虚线框
#let c-yellow = rgb("#FDBD29") // 黄色虚线框（7、10、17、21）

// 线型
#let pipe-st  = stroke(paint: c-ink, thickness: 1.5pt, join: "round")
#let box-st   = stroke(paint: c-ink, thickness: 1.5pt)
#let dash-blk = stroke(paint: c-ink, thickness: 1.6pt, dash: (5pt, 3.5pt), join: "round")
#let dash-cy  = stroke(paint: c-cyan, thickness: 1.6pt, dash: (5pt, 3.5pt), join: "round")
#let dash-yl  = stroke(paint: c-yellow, thickness: 1.7pt, dash: (5pt, 3.5pt), join: "round")

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 折线管线
#let path(xs, ys, st: pipe-st) = draw.line(
  ..xs.enumerate().map(((i, x)) => P(x, ys.at(i))),
  stroke: st,
)

// 开放式箭头（V 形头）
#let head(tip-x, tip-y, dir-x, dir-y, len: 13, half: 7) = {
  let nx = -dir-y
  let ny = dir-x
  let bx = tip-x - dir-x * len
  let by = tip-y - dir-y * len
  draw.line(
    P(bx + nx * half, by + ny * half),
    P(tip-x, tip-y),
    P(bx - nx * half, by - ny * half),
    stroke: pipe-st,
  )
}

// 带箭头的直线段（水平或竖直）
#let arrow(x0, y0, x1, y1) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  draw.line(P(x0, y0), P(x1 - dx / L * 5, y1 - dy / L * 5), stroke: pipe-st)
  head(x1, y1, dx / L, dy / L)
}

// 虚线圆角框
#let dash-box(x0, y0, x1, y1, st, radius: 9) = draw.rect(
  P(x0, y0), P(x1, y1), radius: radius * u, fill: none, stroke: st,
)

// 实心设备块（可带外框/内填充）
#let block(x0, y0, x1, y1, fill, stroke: box-st) = draw.rect(
  P(x0, y0), P(x1, y1), fill: fill, stroke: stroke,
)

// 圆形节点
#let node(x, y, r: 24) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.7pt))

// 六边形流股标签（平顶六边形：左右为尖点，宽 35、高 30）
//   `k` 为编号（F_k）；`none` 表示原图中的空白六边形
#let hex(x, y, k: none) = {
  let hw = 17.5
  let hh = 15
  let dx = 8.75
  draw.line(
    P(x - hw, y), P(x - dx, y - hh), P(x + dx, y - hh),
    P(x + hw, y), P(x + dx, y + hh), P(x - dx, y + hh),
    close: true, fill: c-cyan, stroke: stroke(paint: c-ink, thickness: 1.4pt),
  )
  if k != none {
    draw.content(P(x - 4, y - 2), text(size: 14pt, fill: c-ink)[F], anchor: "center")
    draw.content(P(x + 3, y + 4), text(size: 9.5pt, fill: c-ink, k), anchor: "center")
  }
}

// 斜体编号
#let num(x, y, body, size: 14pt) = draw.content(
  P(x, y), text(size: size, style: "italic", fill: c-ink, body), anchor: "center",
)

// 中文标签
#let lab(x, y, body, size: 11pt, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: c-ink, weight: weight, body), anchor: "center",
)

// 白底倒三角（原图反应器与沉降器内的小三角）
#let tri3(x0, x1, yt, yb) = draw.line(
  P(x0, yt), P(x1, yt), P((x0 + x1) / 2, yb),
  close: true, fill: white, stroke: stroke(paint: c-ink, thickness: 1.3pt),
)

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图范围 (0,0)~(1041,557)
  draw.rect(P(0, 0), P(1041, 557), fill: white, stroke: none)

  // ---------------- 蓝色虚线框（圈 + 六边形的组合框） ----------------
  for (y0, y1) in ((159, 218), (254, 313), (348, 407)) {
    dash-box(77, y0, 187, y1, dash-cy, radius: 29.5)
  }
  dash-box(648, 312, 756, 371, dash-cy, radius: 29.5)
  dash-box(648, 406, 756, 466, dash-cy, radius: 30)
  dash-box(835, 216, 940, 276, dash-cy, radius: 30)

  // ---------------- 黄色虚线框 ----------------
  dash-box(186, 146, 229, 514, dash-yl, radius: 10)
  dash-box(331, 367, 373, 413, dash-yl, radius: 9)
  dash-box(743, 226, 785, 266, dash-yl, radius: 9)
  dash-box(962, 203, 1005, 474, dash-yl, radius: 9)

  // ---------------- 黑色虚线框 ----------------
  dash-box(12, 146, 74, 230, dash-blk)
  dash-box(12, 241, 74, 325, dash-blk)
  dash-box(12, 335, 74, 419, dash-blk)
  dash-box(268, 44, 363, 213, dash-blk)
  dash-box(453, 305, 548, 470, dash-blk)
  dash-box(617, 202, 696, 301, dash-blk)
  dash-box(771, 295, 863, 387, dash-blk)
  dash-box(771, 396, 863, 489, dash-blk)
  dash-box(962, 109, 1027, 193, dash-blk)

  // ---------------- 设备块 ----------------
  // 1、2、3：深灰外框 + 浅灰内芯
  for (yt, yb) in ((154, 223), (249, 318), (343, 412)) {
    block(21, yt, 64, yb, c-gray, stroke: none)
    block(25, yt + 4, 60, yb - 4, c-light, stroke: none)
  }
  // 7：立式长条（贯穿全高）
  block(195, 154, 221, 506, c-gray)
  // 反应器：灰色外罐 + 白底内腔（上段 8）与浅灰内腔（下段 9）
  draw.rect(P(275, 48), P(355, 204), radius: 8 * u, fill: white, stroke: stroke(paint: c-gray, thickness: 3.2pt))
  draw.rect(P(282, 56), P(349, 196), radius: 4 * u, fill: white, stroke: box-st)
  block(284, 129, 347, 195, c-light, stroke: none)
  draw.line(P(282, 128), P(349, 128), stroke: pipe-st)
  tri3(327, 342, 113, 127)
  // 10：小型深灰块（黄色虚线框内）
  block(338, 377, 366, 403, c-gray)
  // 沉降器：灰色外罐 + 11/12/13 三个浅灰块 + 三个白三角
  block(460, 308, 540, 465, c-gray)
  block(468, 325, 532, 372, c-light)
  block(468, 375, 532, 407, c-light)
  block(468, 410, 532, 454, c-light)
  tri3(513, 528, 309, 323)
  tri3(513, 528, 359, 373)
  tri3(513, 528, 394, 408)
  // 14：深灰外框 + 浅灰内芯
  block(624, 208, 690, 298, c-gray)
  block(628, 213, 686, 294, c-light, stroke: none)
  // 15（上/下两个）：深灰外框 + 浅灰内芯
  for (yt, yb) in ((303, 379), (401, 477)) {
    block(780, yt, 854, yb, c-gray)
    block(784, yt + 5, 850, yb - 5, c-light, stroke: none)
  }
  // 17：小型深灰块
  block(752, 235, 776, 256, c-gray)
  // 21：立式深灰塔
  block(971, 212, 997, 468, c-gray)
  // 22：深灰外框 + 浅灰内芯
  block(975, 117, 1018, 186, c-gray)
  block(979, 121, 1014, 182, c-light, stroke: none)

  // ---------------- 圆形节点 ----------------
  node(105, 188)
  node(105, 283)
  node(105, 376)
  node(682, 342)
  node(682, 436)
  node(862, 246)

  // ---------------- 六边形流股标签 ----------------
  hex(222, 91, k: [6])
  hex(416, 91, k: [7])
  hex(416, 170)
  hex(657, 137)
  hex(159, 188, k: [1])
  hex(588, 246, k: [12])
  hex(720, 246, k: [15])
  hex(915, 246, k: [16])
  hex(159, 283, k: [2])
  hex(254, 283, k: [5])
  hex(315, 283, k: [8])
  hex(731, 341, k: [13])
  hex(889, 341, k: [17])
  hex(408, 353, k: [9])
  hex(159, 376, k: [3])
  hex(889, 389)
  hex(408, 392, k: [10])
  hex(159, 472, k: [4])
  hex(408, 431, k: [11])
  hex(889, 435, k: [18])
  hex(731, 436, k: [14])
  hex(915, 152, k: [19])
  hex(890, 486)

  // ---------------- 管线与箭头 ----------------
  // 合成气 → F6 → 反应器
  draw.line(P(223, 38), P(223, 76), stroke: pipe-st)
  arrow(240, 91, 275, 91)
  // 反应器侧线（上）→ F7 → 向上排出
  draw.line(P(355, 91), P(399, 91), stroke: pipe-st)
  arrow(416, 76, 416, 14)
  // 反应器侧线（下）→ 空白六边形 → 向右排出
  draw.line(P(355, 170), P(399, 170), stroke: pipe-st)
  arrow(434, 170, 457, 170)
  // 反应器左侧 → F5 循环 → 回 7
  draw.line(P(275, 161), P(254, 161), P(254, 268), stroke: pipe-st)
  draw.line(P(254, 298), P(254, 331), P(221, 331), stroke: pipe-st)
  // 反应器底部 → F8 → 10
  draw.line(P(316, 213), P(315, 268), stroke: pipe-st)
  draw.line(P(315, 298), P(316, 390), stroke: pipe-st)
  arrow(316, 390, 338, 390)
  // 10 → F9 / F10 / F11
  draw.line(P(366, 390), P(366, 353), stroke: pipe-st)
  draw.line(P(366, 353), P(366, 431), stroke: pipe-st)
  arrow(366, 353, 391, 353)
  arrow(366, 392, 391, 392)
  arrow(366, 431, 391, 431)
  // F9 / F10 / F11 → 沉降器
  arrow(425, 353, 460, 353)
  arrow(425, 392, 460, 392)
  arrow(425, 431, 460, 431)
  // 1/2/3 → 4/5/6 → F1/F2/F3 → 7
  for y in (188, 283, 376) {
    draw.line(P(64, y), P(81, y), stroke: pipe-st)
    draw.line(P(129, y), P(142, y), stroke: pipe-st)
    arrow(177, y, 195, y)
  }
  // F4 进料：底部循环线（来自塔 21 塔底）→ F4 → 7
  draw.line(P(142, 472), P(116, 472), P(116, 543), P(865, 543), stroke: pipe-st)
  draw.line(P(910, 543), P(1026, 543), P(1026, 341), P(997, 341), stroke: pipe-st)
  arrow(142, 472, 195, 472)
  // 沉降器 11 → F12 → 14
  draw.line(P(532, 350), P(562, 350), P(562, 246), P(571, 246), stroke: pipe-st)
  arrow(606, 246, 624, 246)
  // 沉降器 12 → 19 → F13 → 15(上)
  draw.line(P(532, 392), P(625, 392), P(625, 342), P(658, 342), stroke: pipe-st)
  draw.line(P(706, 342), P(713, 342), stroke: pipe-st)
  arrow(749, 342, 780, 342)
  // 沉降器 13 → 20 → F14 → 15(下)
  draw.line(P(532, 436), P(658, 436), stroke: pipe-st)
  draw.line(P(706, 436), P(713, 436), stroke: pipe-st)
  arrow(749, 436, 780, 436)
  // 14 顶部 → 空白六边形 → 向上排放
  draw.line(P(657, 208), P(657, 152), stroke: pipe-st)
  draw.line(P(657, 122), P(657, 100), stroke: pipe-st)
  head(657, 87, 0, -1)
  // 14 → F15 → 17
  arrow(690, 246, 703, 246)
  arrow(738, 246, 752, 246)
  // 17 顶部 → F19 → 22
  draw.line(P(764, 235), P(764, 153), P(898, 153), stroke: pipe-st)
  arrow(933, 152, 971, 152)
  // 17 右侧 → 18 → F16 → 21
  draw.line(P(776, 246), P(838, 246), stroke: pipe-st)
  draw.line(P(886, 246), P(898, 246), stroke: pipe-st)
  arrow(933, 246, 971, 246)
  // 15(上) → F17 → 21；15(上) 底部 → 空白六边形 → 排出
  draw.line(P(854, 341), P(872, 341), stroke: pipe-st)
  arrow(907, 341, 971, 341)
  draw.line(P(817, 379), P(817, 390), P(872, 389), stroke: pipe-st)
  arrow(907, 389, 927, 389)
  // 15(下) → F18 → 21；15(下) 底部 → 空白六边形 → 排出
  draw.line(P(854, 435), P(872, 435), stroke: pipe-st)
  arrow(907, 435, 971, 435)
  draw.line(P(817, 477), P(817, 486), P(873, 486), stroke: pipe-st)
  arrow(907, 486, 932, 486)

  // ---------------- 编号 ----------------
  num(42.5, 188, [1])
  num(42.5, 283, [2])
  num(42.5, 376, [3])
  num(105, 188, [4])
  num(105, 283, [5])
  num(105, 376, [6])
  num(682, 342, [19])
  num(682, 436, [20])
  num(862, 246, [18])
  num(208, 331, [7])
  num(316, 92, [8], size: 15pt)
  num(316, 162, [9], size: 15pt)
  num(352, 390, [10], size: 12pt)
  num(487, 348, [11])
  num(487, 390, [12])
  num(487, 429, [13])
  num(657, 233, [14], size: 13pt)
  num(817, 318, [15], size: 13pt)
  num(817, 417, [15], size: 13pt)
  num(764, 246, [17], size: 12pt)
  num(985, 341, [21])
  num(996, 151, [22])

  // ---------------- 文字标签 ----------------
  lab(190, 26, [合成气], size: 12pt)
  lab(316, 26, [反应器], size: 16pt)
  lab(402, 199, [样本], size: 11pt)
  lab(407, 219, [反应器], size: 11pt)
  draw.content(P(44, 116), text(size: 13pt, weight: "bold", fill: c-ink)[Feed Section], anchor: "west")
  lab(579, 129, [样本], size: 12pt)
  lab(600, 148, [油相], size: 12pt)
  lab(495, 278, [沉降器], size: 11pt)
  lab(870, 88, [产品科], size: 11pt)
  lab(713, 516, [回收区], size: 11pt)
  lab(922, 371, [样品1], size: 11pt)
  lab(928, 393, [混合], size: 12pt)
  lab(880, 502, [样本], size: 12pt)
  lab(871, 530, [水], size: 12pt)
  // 14 内
  lab(651, 267, [油管], size: 11pt)
  lab(659, 289, [音量键], size: 11pt)
  // 15（上）内
  lab(811, 350, [排气管], size: 11pt)
  lab(806, 369, [体积], size: 9.5pt)
  // 15（下）内
  lab(812, 450, [排气管], size: 11pt)
  lab(812, 470, [体积], size: 9.5pt)
})
