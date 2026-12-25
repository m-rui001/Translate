// ─────────────────────────────────────────────────────────────────────────────
// 图 22.1  变暖气候影响蠕虫生活史各阶段与宿主易感性状的概念模型（改绘自 Marcogliese 2001）
//   六个方框：Egg、Free-living stage、Larval stage in intermediate host、
//             Adult in definitive host、Hosts、Environmental factors。
//   连线语义：
//     黑色实线  → 温度对寄生虫阶段与宿主的直接效应（自 “Warmer climate” 发出）；
//     深蓝虚线  → 寄生虫生活史阶段序列进展（Egg→自由生活→幼虫→成虫，以及自成虫回到卵的回路）；
//     浅蓝(青)实线 → 变暖气候经宿主性状修饰对寄生虫生活史阶段的效应（自 Hosts 发出）；
//     红色实线  → 与变暖气候相关的环境扰动对寄生虫阶段与宿主的效应（自 Environmental factors 发出）。
//   所有方框、连线与文字位置均按原图像素坐标 1:1 量取；箭头为空心三角。
// ─────────────────────────────────────────────────────────────────────────────
#set page(width: 13.0cm, height: 9.59cm, margin: 0pt)
#set text(font: "Arial", size: 6.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1232
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 连线颜色（原图取色）
#let cRed = rgb("#ee6e6c")    // 红色：环境扰动效应
#let cTeal = rgb("#54c9c6")   // 青绿：宿主性状修饰效应
#let cBlue = rgb("#3e6090")   // 深蓝：生活史阶段序列（虚线）

// 文本行：x 为左对齐起点，yc 为文字带垂直中心
#let line(x, yc, body, size: 6.6pt, weight: "regular") = draw.content(
  P(x, yc), text(size: size, weight: weight, body), anchor: "west")

// 折线（可带圆角/虚线）
#let poly(pts, col: black, th: 1.0pt, dash: none) = draw.line(
  ..pts.map(p => P(p.at(0), p.at(1))),
  stroke: (paint: col, thickness: th, dash: dash, join: "round", cap: "round"))

// 空心三角箭头：tip 为尖端，dir 为单位方向向量（指向尖端）
#let head(tip, dir, col: black, L: 28, Wd: 18, th: 1.2pt) = {
  let (dx, dy) = dir
  // 底边中心（y 向下坐标）
  let bx = tip.at(0) - dx * L
  let by = tip.at(1) - dy * L
  // 垂直方向单位向量
  let px = -dy
  let py = dx
  let half = Wd / 2
  let a = P(tip.at(0), tip.at(1))
  let b = P(bx + px * half, by + py * half)
  let c = P(bx - px * half, by - py * half)
  draw.line(a, b, c, close: true, fill: white, stroke: (paint: col, thickness: th, join: "round"))
}

// 竖直向下箭头（线 + 空心三角）
#let downArrow(x, y0, y1, col: black, th: 1.0pt, L: 28, Wd: 18, dash: none) = {
  poly(((x, y0), (x, y1 - L * 0.75)), col: col, th: th, dash: dash)
  head((x, y1), (0, 1), col: col, L: L, Wd: Wd)
}
// 水平向右箭头
#let rightArrow(x0, x1, y, col: black, th: 1.0pt, L: 24, Wd: 18, dash: none) = {
  poly(((x0, y), (x1 - L * 0.75, y)), col: col, th: th, dash: dash)
  head((x1, y), (1, 0), col: col, L: L, Wd: Wd)
}
// 竖直向上箭头
#let upArrow(x, y0, y1, col: black, th: 1.0pt, L: 24, Wd: 18) = {
  poly(((x, y0), (x, y1 + L * 0.75)), col: col, th: th)
  head((x, y1), (0, -1), col: col, L: L, Wd: Wd)
}

// 方框
#let box(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.35pt, join: "round"))

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -9.59cm), fill: white, stroke: none)

  // ── 一、先画全部连线（方框后画，覆盖线端）──
  // 1. 黑色实线：温度直接效应
  poly(((450, 34), (45.5, 34), (45.5, 790 - 21)))
  head((45.5, 790), (0, 1))
  poly(((450, 85.5), (174.5, 85.5), (174.5, 337 - 21)))
  head((174.5, 337), (0, 1))
  poly(((502.5, 167), (502.5, 408 - 21)))
  head((502.5, 408), (0, 1))
  poly(((786, 126.5), (952.5, 126.5), (952.5, 481 - 21)))
  head((952.5, 481), (0, 1))
  poly(((803, 47.5), (1634.5, 47.5), (1634.5, 634 - 21)))
  head((1634.5, 634), (0, 1))
  poly(((798, 85.5), (1150 - 18, 85.5)))
  head((1150, 85.5), (1, 0))

  // 2. 红色实线：环境扰动效应（全部自 Environmental factors 方框发出）
  poly(((1175, 197.5), (80.5, 197.5), (80.5, 800 - 21)))
  head((80.5, 800), (0, 1), col: cRed)
  poly(((1175, 238.5), (205.5, 238.5), (205.5, 342 - 21)))
  head((205.5, 342), (0, 1), col: cRed)
  poly(((1175, 290.5), (534, 290.5), (534, 409 - 21)))
  head((534, 409), (0, 1), col: cRed)
  poly(((1175, 335.5), (983.5, 335.5), (983.5, 481 - 21)))
  head((983.5, 481), (0, 1), col: cRed)
  poly(((1588.5, 458), (1588.5, 634 - 21)))
  head((1588.5, 634), (0, 1), col: cRed)

  // 3. 青绿实线：宿主性状修饰效应（全部自 Hosts 方框发出）
  upArrow(279.5, 828, 616, col: cTeal, L: 24, Wd: 18)
  poly(((327.5, 828), (327.5, 650), (450 - 18, 650)))
  head((450, 650), (1, 0), col: cTeal, L: 24, Wd: 18)
  poly(((369.5, 828), (369.5, 727.5)))
  poly(((279.5, 727.5), (892 - 18, 727.5)))
  head((892, 727.5), (1, 0), col: cTeal, L: 24, Wd: 18)
  poly(((426, 953.5), (1362 - 18, 953.5)))
  head((1362, 953.5), (1, 0), col: cTeal, L: 24, Wd: 18)

  // 4. 深蓝虚线：生活史阶段序列
  let dash = (array: (7pt, 6pt), phase: 0pt)
  rightArrow(379, 450, 520.5, col: cBlue, th: 1.1pt, L: 22, Wd: 20, dash: dash)
  rightArrow(821, 896, 589, col: cBlue, th: 1.1pt, L: 22, Wd: 20, dash: dash)
  rightArrow(1291, 1362, 727, col: cBlue, th: 1.1pt, L: 22, Wd: 20, dash: dash)
  // 自成虫底部（1454,1003）向下→左→上→右回到卵
  poly(((1454, 1003), (1454, 1226), (5, 1226), (5, 483.5), (124 - 18, 483.5)), col: cBlue, th: 1.1pt, dash: dash)
  head((124, 483.5), (1, 0), col: cBlue, L: 20, Wd: 20)

  // ── 二、六个方框（白底粗黑边）──
  box(131, 377, 379, 587)     // Egg
  box(468, 445, 821, 694)     // Free-living stage
  box(914, 515, 1291, 901)    // Larval stage in intermediate host
  box(1367, 659, 1666, 1003)  // Adult in definitive host
  box(39, 830, 426, 1179)     // Hosts
  box(1175, 69, 1605, 458)    // Environmental factors

  // ── 三、标题 ──
  draw.content(P(615, 44), text(size: 14pt, weight: "bold", [气候]), anchor: "center")
  draw.content(P(614, 112), text(size: 14pt, weight: "bold", [变暖]), anchor: "center")

  // ── 四、框内文字（左对齐；标题加粗）──
  // Egg
  line(162, 427.5, [卵], size: 6.9pt, weight: "bold")
  line(162, 476.5, [孵化])
  line(162, 511, [发育])
  line(162, 547, [寿命])

  // Free-living stage
  line(505, 494, [自由生活阶段], size: 6.9pt, weight: "bold")
  line(505, 547, [发育])
  line(505, 581, [运动能力])
  line(505, 612.5, [生境选择])
  line(505, 651, [寿命])

  // Larval stage in intermediate host
  line(948, 561.5, [中间宿主内的], size: 6.9pt, weight: "bold")
  line(948, 597, [幼虫阶段], size: 6.9pt, weight: "bold")
  line(948, 648.5, [定植])
  line(948, 687.5, [发育])
  line(948, 722, [繁殖力])
  line(948, 754.5, [（吸虫）])
  line(948, 787.5, [生境选择])
  line(948, 827, [病理])
  line(948, 861, [寿命])

  // Adult in definitive host
  line(1399, 693, [终宿主内的], size: 6.9pt, weight: "bold")
  line(1399, 733, [成虫], size: 6.9pt, weight: "bold")
  line(1399, 785.5, [定植])
  line(1399, 820.5, [生境选择])
  line(1399, 855.5, [成熟])
  line(1399, 894, [产卵力])
  line(1399, 929.5, [病理])
  line(1399, 964, [寿命])

  // Hosts
  line(65, 875, [宿主], size: 6.9pt, weight: "bold")
  line(65, 924.5, [行为])
  line(65, 963, [摄食])
  line(65, 995.5, [代谢])
  line(65, 1035, [免疫应答])
  line(65, 1069, [发育与生长])
  line(65, 1105, [分布范围])
  line(65, 1137, [种群规模])

  // Environmental factors（原图把 Environmental 拆成两行：Environment / al factors）
  line(1213, 105.5, [环境因素], size: 6.9pt, weight: "bold")
  line(1213, 201.5, [降水与水文])
  line(1213, 236, [富营养化])
  line(1213, 267.5, [酸化])
  line(1213, 302.5, [分层与缺氧])
  line(1213, 341, [海平面上升与盐度])
  line(1213, 373.5, [冰盖])
  line(1213, 407.5, [紫外辐射])
})
