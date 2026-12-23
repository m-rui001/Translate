// =====================================================================
// 图 3.53 —— 1-烯烃异构化：催化剂预平衡、催化循环与参数筛选流程图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_53.png（715×1513 px）
//
// 三个分图：
//   (a) 异构化示意：红框内 n+m=6 的烯烃链，经 [Rh] 催化与另一链（下标 7）
//       发生链交换（灰色容器示意）；
//   (b) 催化剂预平衡（PC、Dimer、RS、H2）与催化循环（1、7i、3i、2 四个
//       Rh–P∩P 物种，红箭头为异构化 ISO 路径，黑箭头为迁移/加氢路径）；
//   (c) 参数灵敏度分析 → 参数子集选择 → 参数估计 / 实验设计 的流程图。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 715 : 1513，宽 16 cm
#let u = 16 / 715
#set page(width: 16cm, height: 1513 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 有机结构均用 typed-smiles（SMILES）绘制：
//   2-烯烃 = CC=C{R}（CH3-CH=CH-R）；1-烯烃 = C=C{R}（CH2=CH-R）
//   链交换示意 = C=CCCCC（n+m=6）与 C=CCCCCC（下标 7）
//   乙酰丙酮配体 = {Rh}1OC(C)=CC(C)O1
//   物种 3i 的支链烷基 = CC(C){R}（Rh-CH(CH3)-CH2-R? 见调用处说明）
#let mol(s, x, y, rot: 0deg, sc: 0.24) = smiles-cetz(s, origin: P(x, y),
  color: false, scale: sc, font-size: 8pt, rotation: rot)

// 调色板（取自原图）
#let c-ink  = rgb("#1A1A1A") // 文字 / 线条
#let c-red  = rgb("#EC2227") // 异构化红（方框、箭头、ISO）
#let c-gray = rgb("#BBBDC0") // 灰底（分图 a 容器、分图 c 文字底）

// 线型
#let ln   = stroke(paint: c-ink, thickness: 1.1pt, join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.9pt, join: "round")
#let red  = stroke(paint: c-red, thickness: 1.4pt, join: "round")
#let gray-st = stroke(paint: rgb("#8E9093"), thickness: 1.1pt, join: "round")

// 文字
#let T(x, y, body, sz: 9pt, bold: false, fill: c-ink, style: "normal") = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, style: style, fill: fill, body), anchor: "center")
}
// 左对齐文字
#let TL(x, y, body, sz: 9pt) = {
  draw.content(P(x, y), text(size: sz, fill: c-ink, body), anchor: "west")
}

// 折线
#let pline(pts, st: ln, close: false, fill: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st, close: close, fill: fill)

// 实心/线式箭头：tip 为尖，dir 为单位向量，双线叶
#let arrow(tip, dx, dy, hl: 12, hw: 5, st: thin) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  let bx = tip.at(0) - ux * hl
  let by = tip.at(1) - uy * hl
  draw.line(
    P(bx + px * hw, by + py * hw), P(tip.at(0), tip.at(1)), P(bx - px * hw, by - py * hw),
    stroke: st,
  )
}

// 三次贝塞尔曲线（需手动采样）
#let bezier-pts(a, b, c, d, n: 20) = {
  let pts = ()
  for i in range(0, n + 1) {
    let t = i / n
    let mt = 1 - t
    pts.push((
      mt * mt * mt * a.at(0) + 3 * mt * mt * t * b.at(0) + 3 * mt * t * t * c.at(0) + t * t * t * d.at(0),
      mt * mt * mt * a.at(1) + 3 * mt * mt * t * b.at(1) + 3 * mt * t * t * c.at(1) + t * t * t * d.at(1),
    ))
  }
  pts
}

// 曲线箭头（单线）
#let carrow(a, b, c, d, st: ln, hl: 13, hw: 5) = {
  let pts = bezier-pts(a, b, c, d)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
  arrow(d, d.at(0) - c.at(0), d.at(1) - c.at(1), hl: hl, hw: hw, st: st)
}

// 双线曲线箭头（粗箭头，两条平行曲线 + 尖端）
#let cbarrow(a, b, c, d, off: 3, st: ln, hl: 15, hw: 6) = {
  let pts = bezier-pts(a, b, c, d)
  let n = pts.len()
  let up = ()
  let dn = ()
  for i in range(0, n) {
    let p = pts.at(i)
    let q = pts.at(calc.min(i + 1, n - 1))
    let r = pts.at(calc.max(i - 1, 0))
    let dx = q.at(0) - r.at(0)
    let dy = q.at(1) - r.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len * off
    let ny = dx / len * off
    up.push(P(p.at(0) + nx, p.at(1) + ny))
    dn.push(P(p.at(0) - nx, p.at(1) - ny))
  }
  draw.line(..up, stroke: st)
  draw.line(..dn, stroke: st)
  arrow(d, d.at(0) - c.at(0), d.at(1) - c.at(1), hl: hl, hw: hw, st: st)
}

// Rh–P∩P 配合物左半部：弧形“钳口” + 上下两个 P
#let pp(x, y, r: 22) = {
  let ry = r + 8
  // cetz arc 以起点为 position：start=90° 时起点在圆心上方 ry 处，圆心 (x-16, y)
  draw.arc(P(x - 16, y - ry), start: 90deg, stop: 270deg, radius: (r * u, ry * u), stroke: thin)
  T(x - 26, y - 26, sz: 9.5pt)[P]
  T(x - 22, y + 26, sz: 9.5pt)[P]
  // 通向 Rh 的楔形键
  draw.line(P(x - 18, y - 12), P(x + 32, y - 4), stroke: thin)
  draw.line(P(x - 14, y + 12), P(x + 32, y + 4), stroke: thin)
}

// 分图编号圆圈 (a)/(b)/(c)
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 19 * u, stroke: stroke(paint: c-ink, thickness: 1.6pt), fill: white)
  draw.content(P(x, y), text(size: 14pt, style: "italic", weight: "bold", fill: c-ink, body), anchor: "center")
}

#context canvas({
  // ===================================================================
  // 分图 (a) 异构化示意
  // ===================================================================
  panel-tag(26, 30, [a])
  T(320, 70, sz: 15pt, bold: true)[Isomerization]

  // 灰色容器（圆角矩形，右端带一个白色圆形缺口）
  draw.rect(P(145, 98), P(446, 172), radius: 4 * u, fill: c-gray, stroke: gray-st)
  draw.circle(P(446, 135), radius: 21 * u, fill: white, stroke: gray-st)
  // 红框（右端以半圆凸出，表示 [Rh] 活性中心）
  draw.rect(P(170, 98), P(322, 172), fill: c-red, stroke: none)
  draw.circle(P(322, 135), radius: 21 * u, fill: c-red, stroke: none)
  draw.circle(P(322, 135), radius: 21 * u, fill: none, stroke: none)

  // 红框内文字与结构
  T(250, 116, sz: 12pt, bold: true)[n+m=6]
  // 左链：n+m=6 的烯烃链（SMILES CCC=CCC，内双键 3-己烯）
  mol("CCC=CCC", 232, 148, sc: 0.10)
  T(233, 164, sz: 10pt)[n]
  T(271, 164, sz: 10pt)[m]
  // 原图链上的重复单元括号 ( )_n、( )_m
  T(198, 140, sz: 14pt)[(]
  T(220, 140, sz: 14pt)[)]
  T(252, 140, sz: 14pt)[(]
  T(274, 140, sz: 14pt)[)]
  // [Rh] 与两条方向相反的箭头
  T(313, 126, sz: 11pt, bold: true)[[Rh]]
  draw.line(P(296, 135), P(343, 135), stroke: thin)
  arrow((341, 135), 1, 0, hl: 9, hw: 4, st: thin)
  draw.line(P(300, 142), P(345, 142), stroke: thin)
  arrow((296, 142), 1, 0, hl: 9, hw: 4, st: thin)

  // 框外右侧链（下标 7）：7 个碳的烯烃链（SMILES C=CCCCCC）
  mol("C=CCCCCC", 402, 140, sc: 0.05)
  T(424, 160, sz: 10pt)[7]

  // ===================================================================
  // 分图 (b) 催化剂预平衡与催化循环
  // ===================================================================
  panel-tag(27, 228, [b])
  T(152, 245, sz: 14pt, bold: true)[Catalyst]
  T(152, 271, sz: 14pt, bold: true)[pre-equilibrium]

  // 分隔虚线 y=470
  for i in range(0, 26) {
    let x0 = 90 + i * 24
    draw.line(P(x0, 470), P(x0 + 12, 470), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  T(130, 493, sz: 14pt, bold: true)[Catalytic]
  T(130, 519, sz: 14pt, bold: true)[cycle]

  // ---- 预平衡左侧：PC 配合物（Rh 与乙酰丙酮配体）----
  T(163, 375)[OC]
  T(163, 402)[OC]
  draw.line(P(174, 380), P(196, 385), stroke: thin)
  draw.line(P(174, 395), P(196, 390), stroke: thin)
  // 乙酰丙酮螯合配体（原图为 Rh–O–C=C–C–O 六元螯合环，金属配合物按原图手工绘制）
  T(192, 390)[Rh]
  T(202, 364)[O]
  T(202, 415)[O]
  draw.line(P(197, 381), P(203, 372), stroke: thin)
  draw.line(P(197, 399), P(203, 407), stroke: thin)
  // O=C 双键（上/下）与右侧 C=C 双键及甲基
  draw.line(P(210, 361), P(226, 361), stroke: thin)
  draw.line(P(210, 365), P(226, 365), stroke: thin)
  draw.line(P(210, 410), P(226, 410), stroke: thin)
  draw.line(P(210, 414), P(226, 414), stroke: thin)
  draw.line(P(228, 366), P(243, 389), stroke: thin)
  draw.line(P(243, 389), P(228, 413), stroke: thin)
  draw.line(P(232, 371), P(240, 384), stroke: thin)
  draw.line(P(240, 395), P(232, 409), stroke: thin)
  draw.line(P(228, 366), P(244, 350), stroke: thin)
  draw.line(P(228, 413), P(244, 430), stroke: thin)
  T(207, 456, sz: 10pt, bold: true)[PC]

  // 弧形箭头：PC → 物种 1，标注 2 CO, H2 与 P∩P；生成 acac-H
  carrow((272, 384), (292, 384), (316, 382), (338, 382), st: thin, hl: 11, hw: 4)
  T(290, 326, sz: 10pt)[2 CO, H#sub[2],]
  T(277, 343, sz: 10pt)[P∩P]
  carrow((270, 396), (278, 408), (284, 416), (290, 422), st: thin, hl: 11, hw: 4)
  T(296, 431)[acac-H]

  // ---- 物种 1（预平衡中心配合物）----
  pp(352, 388)
  T(392, 388)[Rh]
  T(392, 356)[H]
  T(392, 420)[CO]
  T(414, 388)[–CO]
  draw.line(P(402, 372), P(402, 358), stroke: thin)
  draw.line(P(402, 402), P(402, 416), stroke: thin)
  draw.line(P(408, 388), P(402, 388), stroke: thin)
  T(414, 350, sz: 10pt, bold: true)[RS]

  // 物种 1 与二聚体之间的 H2 平衡箭头
  T(462, 345)[H]
  T(472, 345)[2]
  draw.line(P(438, 367), P(498, 372), stroke: thin)
  arrow((504, 372), 1, 0, hl: 9, hw: 4, st: thin)
  draw.line(P(498, 379), P(438, 384), stroke: thin)
  arrow((432, 384), -1, 0, hl: 9, hw: 4, st: thin)

  // ---- 二聚体（Dimer）：左右对称的两个 P∩P-Rh，CO 与 μ-η2-C=O 桥 ----  // 左钳口（弧在左）
  draw.arc(P(551, 388 - 32), start: 90deg, stop: 270deg, radius: (25 * u, 32 * u), stroke: thin)
  T(545, 362)[P]
  T(545, 414)[P]
  draw.line(P(553, 372), P(561, 381), stroke: thin)
  draw.line(P(553, 404), P(561, 395), stroke: thin)
  // 右钳口（弧在右，镜像）
  draw.arc(P(633, 388 + 32), start: -90deg, stop: 90deg, radius: (25 * u, 32 * u), stroke: thin)
  T(640, 362)[P]
  T(640, 414)[P]
  draw.line(P(632, 372), P(624, 381), stroke: thin)
  draw.line(P(632, 404), P(624, 395), stroke: thin)
  // 两个 Rh、CO、桥联 C=O
  T(568, 388)[Rh]
  T(614, 388)[Rh]
  T(566, 357)[CO]
  T(590, 350)[O]
  T(590, 372)[C]
  T(590, 410)[C]
  T(590, 430)[O]
  T(612, 420)[CO]
  T(592, 456, sz: 10pt, bold: true)[Dimer]
  draw.line(P(566, 364), P(566, 380), stroke: thin)
  draw.line(P(590, 359), P(590, 365), stroke: thin)
  draw.line(P(577, 380), P(586, 374), stroke: thin)
  draw.line(P(594, 374), P(606, 380), stroke: thin)
  draw.line(P(577, 396), P(586, 409), stroke: thin)
  draw.line(P(594, 409), P(606, 396), stroke: thin)
  draw.line(P(590, 416), P(590, 423), stroke: thin)
  draw.line(P(612, 394), P(612, 407), stroke: thin)
  draw.line(P(576, 388), P(607, 388), stroke: thin)

  // 物种 1 上下方向：与 AC 的竖直箭头及 CO 脱除曲线箭头
  draw.line(P(385, 438), P(385, 508), stroke: thin)
  arrow((385, 436), 0, -1, hl: 10, hw: 4, st: thin)
  arrow((385, 512), 0, 1, hl: 10, hw: 4, st: thin)
  // CO 脱除（向下后向右）
  draw.line(P(385, 462), P(385, 480), stroke: thin)
  T(443, 470)[CO]
  carrow((386, 448), (398, 462), (416, 466), (432, 466), st: thin, hl: 10, hw: 4)

  // ---- 循环入口：2-烯烃（红框 + 红色三角）与 1-烯烃（黑框 + 圆圈）----
  pline(((198, 510), (214, 520), (198, 530)), st: red, close: true)
  draw.rect(P(233, 498), P(292, 542), radius: 5 * u, fill: white, stroke: stroke(paint: c-red, thickness: 1.4pt))
  // 2-烯烃：CH3-CH=CH-R（SMILES CC=C{R}）
  mol("CC=C{R}", 263, 520, sc: 0.12)
  T(262, 533, sz: 8pt)[2-alkene]
  // 循环右侧：1-烯烃框
  draw.rect(P(458, 498), P(529, 542), radius: 5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  // 1-烯烃：CH2=CH-R（SMILES C=C{R}）
  mol("C=C{R}", 493, 520, sc: 0.12)
  T(492, 533, sz: 8pt)[1-alkene]
  draw.circle(P(551, 520), radius: 12 * u, stroke: stroke(paint: c-ink, thickness: 2pt))

  // ---- 催化循环四个物种 ----
  // 物种 1（顶部，x≈370,y≈545）
  pp(362, 545)
  T(392, 545)[Rh]
  T(392, 520)[H]
  T(392, 582)[CO]
  T(372, 602, sz: 10pt, bold: true)[1]
  draw.line(P(392, 528), P(392, 514), stroke: thin)
  draw.line(P(392, 560), P(392, 574), stroke: thin)

  // 物种 7i（左侧，y≈672）
  pp(230, 672)
  T(260, 672)[Rh]
  T(260, 642)[H]
  T(260, 706)[CO]
  T(204, 720, sz: 10pt, bold: true)[7i]
  // 7i 上配位烯烃：CH2=CH-R（SMILES C=C{R}）
  mol("C=C{R}", 307, 676, sc: 0.13)
  draw.line(P(276, 672), P(292, 672), stroke: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))

  // 物种 2（右侧，y≈672）
  pp(458, 672)
  T(490, 672)[Rh]
  T(490, 642)[H]
  T(490, 706)[CO]
  T(522, 710, sz: 10pt, bold: true)[2]
  // 2 上配位烯烃：CH2=CH-R（SMILES C=C{R}）
  mol("C=C{R}", 540, 676, sc: 0.13)
  draw.line(P(504, 672), P(520, 672), stroke: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))

  // 物种 3i（底部，y≈802）
  pp(358, 802)
  T(392, 802)[Rh]
  T(392, 842)[CO]
  T(419, 850, sz: 10pt, bold: true)[3i]
  // 3i 的支链烷基：Rh-CH(CH3)-CH2-R（SMILES 片段 CC(C){R}）
  mol("CC(C){R}", 438, 770, rot: 30deg, sc: 0.14)

  // 红色“ISO”标识
  T(381, 670, sz: 17pt, bold: true, fill: c-red)[ISO]

  // ---- 循环内部的弯曲箭头 ----
  // 1 → 7i（红）
  carrow((292, 530), (262, 556), (250, 584), (251, 606), st: red, hl: 12, hw: 4)
  // 7i → 3i（红）
  carrow((246, 724), (248, 762), (276, 792), (322, 808), st: red, hl: 12, hw: 4)
  // 1 → 2（黑双线）
  cbarrow((410, 560), (440, 580), (468, 606), (478, 634), off: 2.5, st: ln, hl: 14, hw: 5)
  // 3i → 2（黑双线）
  cbarrow((446, 782), (478, 764), (498, 744), (502, 722), off: 2.5, st: ln, hl: 14, hw: 5)

  // ===================================================================
  // 分图 (c) 参数灵敏度分析 → 参数子集选择 → 估计 / 设计
  // ===================================================================
  panel-tag(27, 885, [c])

  // ---- 框 1：Parameter Sensitivity Analysis ----
  draw.rect(P(125, 892), P(664, 1002), radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.rect(P(133, 922), P(520, 994), fill: c-gray, stroke: none)
  T(395, 907, sz: 16.5pt, bold: true)[Parameter Sensitivity Analysis]
  TL(140, 937, sz: 10.5pt, [Strategy: calculation and transient analysis])
  TL(140, 956, sz: 10.5pt, [of parameter sensitivities with Singular Value])
  TL(140, 975, sz: 10.5pt, [Decomposition (SVD) / QR-Decomposition])
  // 公式：s̄_i = ∂c_i / ∂θ_i
  draw.content(P(598, 953), text(size: 12pt, font: "Times New Roman")[$macron(s)_i = (partial c_i)/(partial theta_i)$], anchor: "center")

  // 向下箭头
  draw.line(P(388, 1008), P(388, 1060), stroke: stroke(paint: c-ink, thickness: 1.6pt))
  arrow((388, 1070), 0, 1, hl: 16, hw: 9, st: stroke(paint: c-ink, thickness: 1.6pt))

  // ---- 框 2：Parameter Subset Selection ----
  draw.rect(P(95, 1068), P(675, 1242), radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.rect(P(103, 1115), P(667, 1234), fill: c-gray, stroke: none)
  T(385, 1093, sz: 16.5pt, bold: true)[Parameter Subset Selection]
  TL(112, 1128, sz: 10.5pt, [• Identification of sensitive parameters using Matrix FIM(t) = S(t)])
  TL(112, 1151, sz: 10.5pt, [• Number of sensitive parameters = rank(FIM(t))])
  TL(112, 1174, sz: 10.5pt, [• Straight forward model reduction (keep significant parameters!)])
  TL(140, 1193, sz: 10.5pt, [and (dynamic) experimental design])

  // 弧形箭头：框 2 → 框 4（右）
  carrow((325, 1262), (385, 1226), (470, 1226), (516, 1262), st: stroke(paint: c-ink, thickness: 1.8pt), hl: 16, hw: 7)

  // ---- 框 3：Parameter Estimation ----
  draw.rect(P(150, 1275), P(402, 1450), radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.rect(P(158, 1352), P(394, 1442), fill: c-gray, stroke: none)
  T(276, 1302, sz: 16.5pt, bold: true)[Parameter]
  T(276, 1334, sz: 16.5pt, bold: true)[Estimation]
  TL(166, 1388, sz: 10.5pt, [• Reduced models])
  TL(166, 1414, sz: 10.5pt, [• Min uncertainties])

  // ---- 框 4：Experimental Design ----
  draw.rect(P(438, 1272), P(680, 1448), radius: 10 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 2pt))
  draw.rect(P(446, 1350), P(672, 1440), fill: c-gray, stroke: none)
  T(559, 1300, sz: 16.5pt, bold: true)[Experimental]
  T(559, 1332, sz: 16.5pt, bold: true)[Design]
  TL(454, 1388, sz: 10.5pt, [• Min experimental effort])
  TL(454, 1414, sz: 10.5pt, [• Max information gain])

  // 底部弧形箭头：框 4 → 框 3（左）
  carrow((545, 1448), (495, 1484), (390, 1484), (322, 1462), st: stroke(paint: c-ink, thickness: 1.8pt), hl: 16, hw: 7)
})
