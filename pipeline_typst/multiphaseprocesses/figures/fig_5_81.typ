// =====================================================================
// 图 5.81 —— 区间估计/优化预测控制（移动时域）时序示意图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_81.png（1060×721 px）
//
// 画面结构：
//   * 左侧 6 个圆角步骤框（第1步 状态估计 / 步骤2 模拟 / 步骤3 计算最佳轨迹 1 /
//     步骤4 状态估计 / 步骤5 模拟 / 第6步 计算最佳轨迹 2），每步通过花括号
//     与时间轴对应；
//   * 中间时间轴：t0..t5，五条竖向虚线把时间分成区间；
//   * 区间 1：灰底测量值波形块（措施 / ×ments 1）、黄色虚线框“已验证的测量值/
//     模型状态估计值 1”、橙色 SE 1、“内/外”、Sim 1 竖条、红圈标记的“模拟轨迹 1”、
//     选项 1 与橙色“优化轨迹 1”阶梯块；
//   * 区间 2：灰底测量值波形块（措施 / 第2部分）、黄色虚线框“已验证的测量值/
//     模型状态估计值 2”、橙色 SE 1、“内/外”、SIM 卡 2 竖条、红圈标记的“模拟轨迹 2”、
//     选项 2 与橙色“最佳轨迹 2”阶梯块；
//   * 右上角图例：虚线框（Measured or 计算数据）、实线框（Calculation 块）以及
//     SE/Sim/Opt 缩写说明。
// 坐标均以原图像素为单位（左上原点、y 向下），经 P(x,y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1060×721，宽 18 cm，保持原图宽高比
#let W = 18
#let u = W / 1060
#set page(width: W * 1cm, height: 721 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---- 颜色与线型常量（自原图取样） ----
#let c-ink = rgb("#221F20")
#let c-gray = rgb("#BBBEC0")
#let c-orange = rgb("#FDBD29")
#let c-lblue = rgb("#4EC3EB")
#let c-dblue = rgb("#0EAEE5")
#let c-red = rgb("#ED1C24")
#let c-white = rgb("#FFFFFF")
#let st-box = stroke(paint: c-ink, thickness: 1.3pt)
#let st-thin = stroke(paint: c-ink, thickness: 1.0pt)
#let st-dash = stroke(paint: c-ink, thickness: 1.1pt, dash: (4pt, 3pt))
#let st-red = stroke(paint: c-red, thickness: 1.6pt)

// 竖向时间虚线位置（t1..t4）与左右边框
#let t = (164, 341, 517, 693, 869, 1046)

// 椭圆折线（用于圈出模拟轨迹块两端）
#let ellipse-lines(cx, cy, rx, ry, stroke) = {
  let pts = range(0, 40).map(i => {
    let a = i * 9deg
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, close: true, stroke: stroke)
}

// 灰色测量值块内的波浪曲线（左端 x0，宽约 424 px）
#let wave-curve(x0, ybase) = {
  let rel = (
    (0, 14), (10, 13), (17, 6), (26, -1), (35, -4), (44, 0), (52, 12),
    (60, 14), (68, 6), (75, 2), (82, 6), (89, 14), (96, 8), (103, 0),
    (111, -5), (121, -3), (131, 6), (141, 11), (153, 15), (168, 13),
    (183, 9), (198, 8), (213, 7), (228, 9), (243, 7), (251, 1), (260, -7),
    (270, -10), (280, -5), (289, 5), (298, 13), (307, 7), (316, 0),
    (324, -3), (333, 1), (341, 9), (350, 12), (359, 5), (367, -4),
    (376, -8), (386, -4), (395, 5), (405, 11), (415, 13), (424, 11),
  )
  draw.line(..rel.map(((dx, dy)) => P(x0 + dx, ybase + dy)), stroke: stroke(paint: c-ink, thickness: 1.9pt))
}

// 灰色测量值块里的“□ ←→ ×”测量标记行（y=100 或 407 附近）
#let measure-row(x0, x1, y) = {
  let xs = (x0, x0 + 88, x0 + 176, x0 + 264, x0 + 352)
  let xm = (x0 + 44, x0 + 132, x0 + 220, x0 + 308, x0 + 396)
  let ar = stroke(paint: c-ink, thickness: 1.2pt)
  for i in range(0, 5) {
    // □ 方块（白底黑框）
    draw.rect(P(xs.at(i) - 6, y - 6), P(xs.at(i) + 6, y + 6), fill: c-white, stroke: st-thin)
    // 双箭头到 ×
    draw.line(P(xs.at(i) + 8, y), P(xm.at(i) - 7, y), stroke: ar,
      mark: (start: "stealth", end: "stealth", size: 2.8pt))
    // × 叉号
    let c = xm.at(i)
    draw.line(P(c - 6, y - 6), P(c + 6, y + 6), stroke: stroke(paint: c-ink, thickness: 1.8pt))
    draw.line(P(c - 6, y + 6), P(c + 6, y - 6), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  }
  // 末尾从最后一个 □ 到右边界的双箭头 + ×
  draw.line(P(xs.at(4) + 8, y), P(x1 - 8, y), stroke: ar,
    mark: (start: "stealth", end: "stealth", size: 2.8pt))
  draw.line(P(x1 - 6, y - 6), P(x1 + 0, y + 6), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.line(P(x1 - 6, y + 6), P(x1 + 0, y - 6), stroke: stroke(paint: c-ink, thickness: 1.8pt))
}

// 橙色阶梯块（优化轨迹/最佳轨迹）：外框 + 内部台阶折线
#let step-block(x0, y0, x1, y1, track) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-orange, stroke: none)
  // 上/下边界：虚线，左/右边界：实线
  draw.line(P(x0, y0), P(x1, y0), stroke: st-dash)
  draw.line(P(x0, y1), P(x1, y1), stroke: st-dash)
  draw.line(P(x0, y0), P(x0, y1), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.line(P(x1, y0), P(x1, y1), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  // 轨迹台阶
  draw.line(..track.map(((px, py)) => P(px, py)) + (P(track.last().at(0), track.last().at(1)),),
    stroke: stroke(paint: c-ink, thickness: 1.8pt))
}

// 左侧步骤框（含花括号）
#let step-box(y0, y1, lines) = {
  draw.rect(P(17, y0), P(131, y1), radius: 9 * u, fill: c-white, stroke: st-box)
  let n = lines.len()
  let dy = 15
  let ystart = (y0 + y1) / 2 - (n - 1) * dy / 2
  for (i, line) in lines.enumerate() {
    draw.content(P(74, ystart + i * dy), anchor: "center", text(size: 8.5pt, fill: c-ink, line))
  }
  // 右侧花括号（尖端朝左指向步骤框）
  let ym = (y0 + y1) / 2
  draw.line(
    P(159, y0), P(152, y0 + 8), P(152, ym - 6), P(145, ym),
    P(152, ym + 6), P(152, y1 - 8), P(159, y1),
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
}

// 竖向虚线
#let vdash(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: st-dash)

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(1060, 721), fill: c-white, stroke: none)

  // ================= 时间轴边框与竖向虚线 =================
  for x in t.slice(1, 5) {
    vdash(x, 12, 678)
  }
  draw.rect(P(164, 12), P(1046, 678), stroke: stroke(paint: c-ink, thickness: 1.6pt))

  // 时间刻度标签 t0..t5（斜体 t + 下标）
  let tlab = ([$t_0$], [$t_1$], [$t_2$], [$t_3$], [$t_4$], [$t_5$])
  for (i, x) in t.enumerate() {
    draw.content(P(x, 700), anchor: "center", text(size: 11pt, fill: c-ink, tlab.at(i)))
  }

  // ================= 左侧 6 个步骤框 =================
  step-box(133, 188, ([第1步:], [状态估计], [on horizon 1]))
  step-box(228, 284, ([步骤2:], [模拟], [of [t2, t3]]))
  step-box(298, 378, ([步骤3:], [计算最佳], [轨迹 1], [[t3, t4]]))
  step-box(444, 500, ([步骤4:], [状态估计], [on horizon 2]))
  step-box(540, 596, ([步骤5:], [模拟], [[t3, t4]]))
  step-box(610, 675, ([第6步:], [计算最佳], [轨迹 [t,ts]]))

  // ================= 区间 1（上半部分） =================
  // --- 灰色测量值块 1 ---
  draw.rect(P(164, 54), P(588, 110), fill: c-gray, stroke: none)
  draw.rect(P(164, 54), P(588, 110), stroke: st-dash)
  wave-curve(164, 76)
  measure-row(166, 588, 100)
  draw.content(P(590, 84), anchor: "west", text(size: 10pt, fill: c-ink)[措施])
  draw.content(P(586, 100), anchor: "west", text(size: 10pt, fill: c-ink)[×ments 1])
  // 灰色块下方两处小注释箭头（f 息 / t 结果）
  draw.line(P(255, 129), P(255, 113), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(255, 112), P(242, 124), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(255, 112), P(268, 124), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(243.5, 132), anchor: "west", text(size: 5pt, style: "italic", fill: c-ink)[f])
  draw.content(P(263, 141), anchor: "center", text(size: 6pt, fill: c-ink)[息])
  draw.line(P(323, 129), P(323, 113), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(323, 112), P(310, 124), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(323, 112), P(337, 124), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.content(P(309, 131), anchor: "west", text(size: 6pt, style: "italic", fill: c-ink)[t])
  draw.content(P(323.5, 141), anchor: "center", text(size: 7pt, fill: c-ink)[结果])

  // --- 橙色 SE 1 小块（虚线框） ---
  draw.rect(P(518, 118), P(616, 137), fill: c-orange, stroke: st-dash)
  draw.content(P(567, 128), anchor: "center", text(size: 8pt, fill: c-ink)[SE 1])
  // SE 1 框内右侧向下小箭头
  draw.line(P(583, 121), P(583, 132), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(583, 133), P(578, 128), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(583, 133), P(588, 128), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(518, 153), anchor: "west", text(size: 8pt, fill: c-ink)[内侧外侧])

  // --- 已验证的测量值/模型状态估计值 1 ---
  draw.rect(P(164, 168), P(516, 203), fill: c-orange, stroke: st-dash)
  draw.content(P(171, 186), anchor: "west", text(size: 9pt, fill: c-ink)[已验证的测量值/模型状态估计值 1])
  // 右端红圈
  ellipse-lines(513, 186, 9, 18, st-red)
  // 套 / 姓名首字母缩写 及向下小箭头
  draw.content(P(520, 219), anchor: "west", text(size: 8.5pt, fill: c-ink)[套])
  draw.content(P(519, 236), anchor: "west", text(size: 4.3pt, fill: c-ink)[姓名首字母缩写])
  draw.line(P(509, 244), P(517, 254), P(525, 244), stroke: stroke(paint: c-ink, thickness: 1.4pt))

  // --- Sim 1 竖条及两侧竖虚线 ---
  vdash(617, 150, 260)
  vdash(633, 150, 260)
  draw.rect(P(619, 217), P(631, 250), fill: c-dblue, stroke: st-thin)
  draw.content(P(638, 232), anchor: "west", text(size: 8.5pt, fill: c-ink)[Sim 1])

  // --- 模拟轨迹 1（浅蓝虚线块 + 两端红圈） ---
  draw.rect(P(521, 262), P(690, 295), fill: c-lblue, stroke: st-dash)
  draw.content(P(525, 282), anchor: "west", text(size: 10pt, fill: c-ink)[模拟轨迹 1])
  ellipse-lines(521, 279, 9, 19, st-red)
  ellipse-lines(690, 279, 9, 19, st-red)
  // 右侧 套 / 姓名首字母缩写
  draw.content(P(700, 251), anchor: "west", text(size: 8.5pt, fill: c-ink)[套])
  draw.content(P(700, 268), anchor: "west", text(size: 4.3pt, fill: c-ink)[姓名首字母缩写])

  // --- 指向选项 1 的斜箭头 ---
  draw.line(P(653, 297), P(641, 310), stroke: stroke(paint: c-ink, thickness: 1.3pt),
    mark: (end: "stealth", size: 4pt))

  // --- 选项 1 ---
  draw.rect(P(633, 311), P(681, 344), fill: c-orange, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(657, 328), anchor: "center", text(size: 8pt, fill: c-ink)[选项1])

  // --- 优化轨迹 1（橙色阶梯块 + 标签） ---
  step-block(694, 311, 869, 347, (
    (694, 332), (727, 332), (727, 320), (754, 320), (754, 346), (780, 346),
    (780, 296), (804, 296), (804, 346), (828, 346), (828, 322), (850, 322),
    (850, 340), (869, 340),
  ))
  draw.content(P(778, 305), anchor: "center", text(size: 9pt, fill: c-ink)[优化轨迹 1])

  // ================= 区间 2（下半部分） =================
  // --- 灰色测量值块 2 ---
  draw.rect(P(341, 361), P(765, 417), fill: c-gray, stroke: none)
  draw.rect(P(341, 361), P(765, 417), stroke: st-dash)
  wave-curve(341, 383)
  measure-row(341, 765, 407)
  draw.content(P(771, 390), anchor: "west", text(size: 10pt, fill: c-ink)[措施])
  draw.content(P(760, 404), anchor: "west", text(size: 10pt, fill: c-ink)[×第2部分])

  // --- 橙色 SE 1 小块（下方） ---
  draw.rect(P(695, 427), P(762, 440), fill: c-orange, stroke: st-dash)
  draw.content(P(728, 434), anchor: "center", text(size: 7pt, fill: c-ink)[SE 1])
  // SE 1 框内右侧向下小箭头
  draw.line(P(756, 428), P(756, 437), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(756, 438), P(751, 434), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(756, 438), P(761, 434), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(693, 458), anchor: "west", text(size: 8pt, fill: c-ink)[内/外])

  // --- 已验证的测量值/模型状态估计值 2 ---
  draw.rect(P(341, 480), P(692, 514), fill: c-orange, stroke: st-dash)
  draw.content(P(348, 497), anchor: "west", text(size: 9pt, fill: c-ink)[已验证的测量值/模型状态估计值 2])
  ellipse-lines(689, 497, 9, 18, st-red)
  // 套 / 姓名首字母缩写 及向下小箭头
  draw.content(P(696, 529), anchor: "west", text(size: 8.5pt, fill: c-ink)[套])
  draw.content(P(696, 546), anchor: "west", text(size: 4.3pt, fill: c-ink)[姓名首字母缩写])
  draw.line(P(686, 558), P(696, 569), P(706, 558), stroke: stroke(paint: c-ink, thickness: 1.4pt))

  // --- SIM 卡 2 竖条及两侧竖虚线 ---
  vdash(795, 505, 570)
  vdash(808, 505, 570)
  draw.rect(P(796, 526), P(808, 559), fill: c-dblue, stroke: st-thin)
  draw.content(P(815, 542), anchor: "west", text(size: 8.5pt, fill: c-ink)[SIM 卡 2])

  // --- 模拟轨迹 2（浅蓝虚线块 + 两端红圈） ---
  draw.rect(P(697, 571), P(865, 602), fill: c-lblue, stroke: st-dash)
  draw.content(P(701, 587), anchor: "west", text(size: 10pt, fill: c-ink)[模拟轨迹 2])
  ellipse-lines(697, 587, 9, 19, st-red)
  ellipse-lines(865, 587, 9, 19, st-red)
  // 右侧 套 / 姓名首字母缩写
  draw.content(P(877, 559), anchor: "west", text(size: 8.5pt, fill: c-ink)[套])
  draw.content(P(877, 573), anchor: "west", text(size: 4.3pt, fill: c-ink)[姓名首字母缩写])

  // --- 指向选项 2 的斜箭头 ---
  draw.line(P(846, 603), P(832, 618), stroke: stroke(paint: c-ink, thickness: 1.3pt),
    mark: (end: "stealth", size: 4pt))

  // --- 选项 2 ---
  draw.rect(P(810, 622), P(858, 655), fill: c-orange, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  draw.content(P(834, 639), anchor: "center", text(size: 8pt, fill: c-ink)[选项2])

  // --- 最佳轨迹 2（橙色阶梯块 + 标签） ---
  step-block(871, 621, 1044, 655, (
    (871, 636), (898, 636), (898, 624), (926, 624), (926, 648), (952, 648),
    (952, 613), (980, 613), (980, 650), (1006, 650), (1006, 629), (1030, 629),
    (1030, 641), (1044, 641),
  ))
  draw.content(P(953, 606), anchor: "center", text(size: 9pt, fill: c-ink)[最佳轨迹 2])

  // ================= 右上角标题与图例 =================
  draw.content(P(602, 24), anchor: "west", text(size: 10pt, fill: c-ink)[来自上一页的控件])
  draw.content(P(602, 45), anchor: "west", text(size: 10pt, fill: c-ink)[优化轨迹])

  // 图例框 1：虚线框（测量或计算数据）
  draw.rect(P(900, 30), P(1040, 86), radius: 8 * u, fill: c-white, stroke: st-dash)
  draw.content(P(970, 48), anchor: "center", text(size: 8pt, fill: c-ink)[Measured or])
  draw.content(P(970, 68), anchor: "center", text(size: 8pt, fill: c-ink)[计算数据])

  // 图例框 2：实线框（优化计算块）
  draw.rect(P(905, 104), P(1035, 154), radius: 8 * u, fill: c-white, stroke: stroke(paint: c-ink, thickness: 1.8pt))
  draw.content(P(970, 119), anchor: "center", text(size: 8pt, fill: c-ink)[Calculation])
  draw.content(P(970, 139), anchor: "center", text(size: 8pt, fill: c-ink)[块])

  // 缩写说明
  draw.content(P(872, 181), anchor: "west", text(size: 8pt, fill: c-ink)[SE: 状态估算])
  draw.content(P(872, 207), anchor: "west", text(size: 8pt, fill: c-ink)[Sim: 模拟])
  draw.content(P(868, 231), anchor: "west", text(size: 9.5pt, fill: c-ink)[Opt: 优化])
})
