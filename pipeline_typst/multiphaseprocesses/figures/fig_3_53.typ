// =====================================================================
// 图 3.53 —— 1-烯烃异构化：催化剂预平衡、催化循环与参数筛选流程图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_53.png（715×1513 px）
//
// 三个分图：
//   (a) 异构化示意：红框内 n+m=6 的 2-烯烃链，经 [Rh] 催化与灰底容器中
//       下标 7 的 1-烯烃链（CH2=CH-(CH2)7-CH3）发生链交换；
//   (b) 催化剂预平衡（PC、RS、Dimer）与催化循环（1、7i、2、3i 四个
//       Rh–P∩P 物种）。红箭头为 2-烯烃→1-烯烃 的异构化路径，黑箭头为
//       1-烯烃生成/释放路径；每个 Rh 中心均含 P∩P 双齿膦螯合配体
//       （上 P：虚楔键，下 P：实楔键）、H、CO 以及配位/插入的烯烃/烷基；
//   (c) 参数灵敏度分析 → 参数子集选择 → 参数估计 / 实验设计 的流程图。
//
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算到画布坐标。
// 小分子烯烃/烷基链用 typed-smiles（SMILES → 骨架式）绘制；金属配合物
// 的 P∩P 卡通弧、楔形键与 Rh/H/CO 按原图位置用 CeTZ 显式绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 715 : 1513，宽 16 cm
#let u = 16 / 715
#set page(width: 16cm, height: 1513 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 有机骨架统一用 typed-smiles 绘制（SMILES → 骨架式）。
// s 为相对默认键长（约 1.06 cm）的缩放；origin 为分子中心。
#let mol(o, smi, s: 0.30, font: 9pt, rot: 0deg) = {
  draw.scale(s, origin: o)
  smiles-cetz(smi, origin: o, color: false, font-size: font, rotation: rot, bond-stroke: 0.9pt)
  draw.scale(1 / s, origin: o)
}

// 调色板（取自原图）
#let c-ink  = rgb("#1A1A1A") // 文字 / 线条
#let c-red  = rgb("#EC2227") // 异构化红（方框、箭头、ISO）
#let c-gray = rgb("#BBBDBF") // 灰底（分图 a 容器、分图 c 文字底）

// 线型
#let ln   = stroke(paint: c-ink, thickness: 1.0pt, join: "round")
#let thin = stroke(paint: c-ink, thickness: 0.95pt, join: "round")
#let red  = stroke(paint: c-red, thickness: 1.2pt, join: "round")
#let gray-st = stroke(paint: rgb("#9A9A9A"), thickness: 1.0pt, join: "round")

// 文字（居中 / 左对齐）
#let T(x, y, body, sz: 11pt, bold: false, fill: c-ink, style: "normal") = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, style: style, fill: fill, body), anchor: "center")
}
#let TL(x, y, body, sz: 11pt, bold: false, fill: c-ink) = {
  draw.content(P(x, y), text(size: sz, weight: if bold { "bold" } else { "regular" }, fill: fill, body), anchor: "west")
}

// 直线键
#let bond(x1, y1, x2, y2, st: thin) = draw.line(P(x1, y1), P(x2, y2), stroke: st)
// 双键：两条平行线（off 为半间距，px）
#let dbl(x1, y1, x2, y2, off: 2.0, st: thin) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let (nx, ny) = (-dy / len * off, dx / len * off)
  draw.line(P(x1 + nx, y1 + ny), P(x2 + nx, y2 + ny), stroke: st)
  draw.line(P(x1 - nx, y1 - ny), P(x2 - nx, y2 - ny), stroke: st)
}

// 开放式 V 形箭头头部：tip 为尖端，(dx,dy) 为指向，hl 翼长、hw 半张角（像素）
#let vhead(tip, dx, dy, hl: 9, hw: 4, st: thin) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) - ux * hl + px * hw, tip.at(1) - uy * hl + py * hw), stroke: st)
  draw.line(P(tip.at(0), tip.at(1)), P(tip.at(0) - ux * hl - px * hw, tip.at(1) - uy * hl - py * hw), stroke: st)
}

// 单线直线箭头
#let arrow(tail, tip, hl: 8, hw: 3.5, st: thin) = {
  draw.line(P(tail.at(0), tail.at(1)), P(tip.at(0), tip.at(1)), stroke: st)
  vhead(tip, tip.at(0) - tail.at(0), tip.at(1) - tail.at(1), hl: hl, hw: hw, st: st)
}

// 三次贝塞尔采样
#let bezier-pts(a, b, c, d, n: 24) = {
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

// 单线曲线箭头
#let carrow(a, b, c, d, hl: 9, hw: 3.5, st: thin, head: true) = {
  let pts = bezier-pts(a, b, c, d)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
  if head { vhead(d, d.at(0) - c.at(0), d.at(1) - c.at(1), hl: hl, hw: hw, st: st) }
}

// 双线（粗）曲线箭头：两条平行贝塞尔曲线 + 末端 V 形箭头
#let cbarrow(a, b, c, d, off: 2.4, hl: 11, hw: 4.5, st: ln) = {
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
  vhead(d, d.at(0) - c.at(0), d.at(1) - c.at(1), hl: hl, hw: hw, st: st)
}

// 虚线楔形键（P → Rh 的“朝里”键）：沿线段画 n 条由短到长的横线
#let hashwedge(x1, y1, x2, y2, n: 3, base: 2.6) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  for i in range(0, n) {
    let t = 0.30 + i * 0.27
    let cx = x1 + dx * t
    let cy = y1 + dy * t
    let half = base * (0.55 + 0.45 * i)
    draw.line(P(cx - px * half, cy - py * half), P(cx + px * half, cy + py * half), stroke: thin)
  }
}

// 实心楔形键（P → Rh 的“朝外”键）：P 端宽、Rh 端收成尖
#let wedge(x1, y1, x2, y2, base: 4.2) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let (px, py) = (-uy, ux)
  let ax = x1 + dx * 0.18
  let ay = y1 + dy * 0.18
  let bx = x1 + dx * 0.92
  let by = y1 + dy * 0.92
  draw.line(P(ax + px * base, ay + py * base), P(ax - px * base, ay - py * base), P(bx, by), close: true, fill: c-ink, stroke: none)
}

// Rh–P∩P 配合物的双齿膦卡通骨架（弧在左、开口向右）：
//   px, ytop, ybot 为上下两个 P 的标签中心；rhx, rhy 为 Rh 标签中心。
//   上 P 用虚楔键、下 P 用实楔键连向 Rh。
#let core(px, ytop, ybot, rhx, rhy, ext: 6) = {
  let cy = rhy - 1
  let ry = (ybot - ytop) / 2 + ext
  let rx = 13.5
  let ax = px - 7
  let a0 = 42deg
  // CeTZ arc 的 position 是弧起点：此处为椭圆上 a0 角处
  let sx = ax + rx * calc.cos(a0)
  let sy = cy - ry * calc.sin(a0)
  draw.arc(P(sx, sy), start: a0, stop: 318deg, radius: (rx * u, ry * u), stroke: thin)
  T(px, ytop, [P], sz: 11pt)
  T(px - 0.5, ybot, [P], sz: 11pt)
  hashwedge(px + 3.5, ytop + 4.5, rhx - 5, rhy - 2.2)
  wedge(px + 3.5, ybot - 4.5, rhx - 5, rhy + 2.2)
}

// 镜像的双齿膦（弧在右、开口向左），用于二聚体右侧 Rh
#let core-r(px, ytop, ybot, rhx, rhy, ext: 6) = {
  let cy = rhy - 1
  let ry = (ybot - ytop) / 2 + ext
  let rx = 13.5
  let ax = px + 7
  let a0 = -42deg
  let sx = ax + rx * calc.cos(a0)
  let sy = cy - ry * calc.sin(a0)
  draw.arc(P(sx, sy), start: a0, stop: 42deg, radius: (rx * u, ry * u), stroke: thin)
  T(px, ytop, [P], sz: 11pt)
  T(px + 0.5, ybot, [P], sz: 11pt)
  hashwedge(px - 3.5, ytop + 4.5, rhx + 5, rhy - 2.2)
  wedge(px - 3.5, ybot - 4.5, rhx + 5, rhy + 2.2)
}

// 波浪键（烯烃链的“其余碳链”示意）
#let wavy(x1, y1, x2, y2, amp: 1.8, n: 4) = {
  let pts = ()
  for i in range(0, 21) {
    let t = i / 20
    let x = x1 + (x2 - x1) * t
    let y = y1 + (y2 - y1) * t
    let dx = x2 - x1
    let dy = y2 - y1
    let len = calc.sqrt(dx * dx + dy * dy)
    let s = calc.sin(t * n * 360deg) * amp
    pts.push(P(x - dy / len * s, y + dx / len * s))
  }
  draw.line(..pts, stroke: thin)
}

// 分图编号圆圈 (a)/(b)/(c)
#let panel-tag(x, y, body) = {
  draw.circle(P(x, y), radius: 11.5 * u, stroke: stroke(paint: c-ink, thickness: 1.4pt), fill: white)
  draw.content(P(x, y), text(size: 12pt, style: "italic", weight: "bold", fill: c-ink, body), anchor: "center")
}

#context canvas({
  // 白色满幅底板固定 bbox（否则 CeTZ 会自动平移到内容包围盒左上角，整幅漂移）
  draw.rect(P(0, 0), P(715, 1513), fill: white, stroke: none)

  // ===================================================================
  // 分图 (a) 异构化示意
  // ===================================================================
  panel-tag(26, 30, [a])
  T(307, 59, sz: 14.5pt, bold: true)[异构化]

  // 灰底容器（圆角矩形 + 右端白色圆形缺口）
  draw.rect(P(165, 98), P(471, 172), radius: 8 * u, fill: c-gray, stroke: gray-st)
  draw.circle(P(471, 141), radius: 28 * u, fill: white, stroke: gray-st)
  draw.rect(P(471, 113), P(500, 169), fill: white, stroke: none) // 擦掉缺口右半外露的圆弧描边

  // 红色活性区（圆角矩形 + 右端半圆凸出）
  draw.rect(P(167, 98), P(330, 171), radius: 2 * u, fill: c-red, stroke: none)
  draw.circle(P(330, 141), radius: 27 * u, fill: c-red, stroke: none)

  // 红框内：n+m=6 的 2-烯烃链示意（CH3-(CH2)n-CH=CH-(CH2)m-CH3）
  T(249, 116, sz: 14pt)[n+m=6]
  bond(181, 142, 196, 150)
  // 左端括号与波浪链段
  T(194, 141, sz: 13pt)[(]
  T(209, 141, sz: 13pt)[)]
  wavy(198, 150, 208, 143, amp: 1.4, n: 3)
  bond(211, 142, 222, 138)
  // 中间 C=C 双键
  dbl(222, 138, 242, 152, off: 1.8)
  bond(242, 152, 264, 141)
  // 右端括号与末端甲基
  T(253, 140, sz: 13pt)[(]
  T(271, 140, sz: 13pt)[)]
  bond(264, 141, 280, 152)
  T(216, 162, sz: 10pt)[n]
  T(273, 162, sz: 10pt)[m]

  // 灰底容器内：下标 7 的 1-烯烃链（CH2=CH-(CH2)7-CH3）
  dbl(375, 150, 394, 138.5, off: 1.8)
  bond(394, 138.5, 414, 150)
  bond(414, 150, 434, 138.5)
  T(405, 141, sz: 13pt)[(]
  T(423, 141, sz: 13pt)[)]
  T(427, 162, sz: 10pt)[7]

  // [Rh] 与两条反向平衡箭头
  T(322, 133, sz: 12.5pt, bold: true)[[Rh]]
  arrow((292, 146), (347, 146), hl: 7.5, hw: 3.2)
  arrow((349, 152), (294, 152), hl: 7.5, hw: 3.2)

  // ===================================================================
  // 分图 (b) 催化剂预平衡与催化循环
  // ===================================================================
  panel-tag(26, 238, [b])
  TL(74, 258, sz: 12.5pt, bold: true)[催化剂]
  TL(74, 281, sz: 12.5pt, bold: true)[预平衡]

  // ---- 左侧：PC 配合物（Rh(acac)(CO)2，乙酰丙酮螯合环）----
  T(160, 374, sz: 11pt)[OC]
  T(160, 403, sz: 11pt)[OC]
  bond(172, 379, 182, 385)
  bond(172, 395, 182, 389)
  T(189, 386, sz: 11pt)[Rh]
  // 螯合环：Rh–O=C(CH3)–CH=C(CH3)–O⁻（上 O 双键连 C，下 O 带负电荷）
  T(202, 363, sz: 11pt)[O]
  draw.content(P(203, 414), text(size: 12pt)[O#super[–]], anchor: "center")
  dbl(210, 363.5, 225, 366.5, off: 1.7)   // 上 O=C
  bond(227, 366, 240, 345)                // 上甲基
  bond(227, 366, 238, 389)                // C–CH
  dbl(238, 389, 228, 414, off: 2.2)       // 环内 C=C
  bond(228, 414, 241, 435)                // 下甲基
  bond(210, 414, 227, 414)                // 下 C–O
  T(207, 456, sz: 10.5pt, bold: true)[PC]

  // PC → 1：2 CO, H2, P∩P 进入；acac-H 脱除
  arrow((260, 389), (322, 389), hl: 8, hw: 3.6)
  carrow((262, 354), (267, 369), (275, 383), (287, 389), head: false)
  carrow((289, 389), (303, 393), (311, 402), (316, 413), hl: 7.5, hw: 3.4)
  T(292, 326, sz: 11pt)[2 CO, H#sub[2],]
  T(277, 344, sz: 11pt)[P∩P]
  T(313, 431, sz: 11pt)[acac-H]

  // ---- 预平衡中心：RS 配合物（Rh(H)(CO)(P∩P)(CO)）----
  core(363, 374, 399, 383, 389)
  T(383, 361, sz: 11pt)[H]
  bond(383, 368, 383, 382)
  T(384, 421, sz: 11pt)[CO]
  bond(383, 397, 383, 414)
  bond(396, 389, 407, 389)
  T(419, 389, sz: 11pt)[CO]
  T(414, 349, sz: 11pt, bold: true)[RS]

  // RS ⇌ Dimer：H2 平衡箭头
  draw.content(P(463, 344), text(size: 12pt)[H#sub[2]], anchor: "center")
  cbarrow((463, 362), (478, 372), (491, 381), (504, 388), off: 1.8, hl: 9, hw: 4.0, st: ln)
  cbarrow((507, 391), (485, 390), (463, 390), (446, 394), off: 1.8, hl: 9, hw: 4.0, st: ln)

  // ---- 二聚体（Dimer）：两个 P∩P–Rh，两个 μ-CO 桥 + 端基 CO ----
  // 左 Rh 单元
  core(544, 375, 400, 562, 390, ext: 7)
  // 右 Rh 单元（镜像）
  core-r(640, 375, 400, 612, 390, ext: 7)
  // 金属中心
  T(562, 390, sz: 11pt)[Rh]
  T(612, 390, sz: 11pt)[Rh]
  // 端基 CO
  T(566, 360, sz: 11pt)[CO]
  bond(567, 369, 567, 380)
  T(614, 414, sz: 11pt)[CO]
  bond(613, 399, 613, 407)
  // 上桥联 CO（C=O 朝上）：C 桥联两个 Rh
  T(588, 344, sz: 11pt)[O]
  T(588, 368, sz: 11pt)[C]
  dbl(588, 352, 588, 360, off: 2.0)
  bond(588, 371, 575, 384)
  bond(588, 371, 601, 384)
  // 下桥联 CO（C=O 朝下）
  T(588, 403, sz: 11pt)[C]
  T(588, 424, sz: 11pt)[O]
  dbl(588, 409, 588, 417, off: 2.0)
  bond(588, 399, 575, 394)
  bond(588, 399, 601, 394)
  // Rh–Rh 键（从两个 Rh 字母之间穿过）
  bond(573, 390, 603, 390)
  T(591, 452, sz: 11pt, bold: true)[二聚体]

  // 分隔虚线 y=484（预平衡 / 催化循环）
  draw.line(P(71, 484), P(673, 484), stroke: (paint: c-ink, thickness: 1.0pt, dash: (0.31cm, 0.20cm)))

  TL(74, 511, sz: 12.5pt, bold: true)[催化]
  TL(74, 535, sz: 12.5pt, bold: true)[循环]

  // RS ⇌ 1：竖直双向箭头；同时脱去一分子 CO（曲线箭头指向 CO）
  arrow((383, 514), (383, 438), hl: 7.5, hw: 3.4)
  arrow((389, 434), (389, 516), hl: 7.5, hw: 3.4)
  carrow((389, 432), (395, 450), (408, 461), (424, 467), hl: 8, hw: 3.6)
  T(443, 470, sz: 11pt)[CO]

  // ---- 循环入口：2-烯烃（红框 + 红色三角）与 1-烯烃（黑框 + 圆圈）----
  // 红色空心三角（Δ，表示 2-烯烃）
  draw.line(P(188, 530), P(212, 530), P(200, 508), close: true, stroke: red, fill: none)
  draw.rect(P(221, 499), P(291, 544), radius: 5 * u, fill: white, stroke: stroke(paint: c-red, thickness: 1.5pt))
  // 2-烯烃：CH3-CH=CH-R（SMILES CC=C{R}）
  mol(P(252, 517), "CC=C{R}", s: 0.31, rot: -14deg)
  T(257, 536, sz: 8.5pt)[2-烯烃]

  // 1-烯烃框：CH2=CH-CH2-R（SMILES C=CC{R}）
  draw.rect(P(458, 497), P(529, 546), radius: 5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.5pt))
  mol(P(490, 519), "C=CC{R}", s: 0.31, rot: -6deg)
  T(492, 538, sz: 8.5pt)[1-烯烃]
  draw.circle(P(546, 521), radius: 10.5 * u, stroke: stroke(paint: c-ink, thickness: 2pt))

  // ---- 循环顶部：物种 1（Rh(H)(CO)(P∩P)，饱和 16e 配合物）----
  core(365, 546, 568, 386, 562)
  T(387, 530, sz: 11pt)[H]
  bond(387, 537, 387, 553)
  T(390, 591, sz: 11pt)[CO]
  bond(386, 569, 388, 582)
  T(371, 608, sz: 11pt, bold: true)[1]

  // ---- 循环左侧：物种 7i（配位 2-烯烃：CH3-CH=CH-R）----
  core(232, 663, 686, 256, 673)
  T(258, 648, sz: 11pt)[H]
  bond(257, 655, 256, 666)
  T(258, 704, sz: 11pt)[CO]
  bond(256, 680, 257, 697)
  mol(P(300, 674), "CC=C{R}", s: 0.30, rot: -70deg)
  draw.line(P(270, 673), P(289, 673), stroke: stroke(paint: c-ink, thickness: 0.8pt, dash: (2pt, 2pt)))
  T(226, 716, sz: 11pt, bold: true)[7i]

  // ---- 循环右侧：物种 2（配位 1-烯烃：CH2=CH-CH2-R）----
  core(463, 666, 688, 484, 676)
  T(484, 650, sz: 11pt)[H]
  bond(484, 657, 484, 668)
  T(487, 707, sz: 11pt)[CO]
  bond(484, 683, 486, 700)
  mol(P(530, 674), "C=CC{R}", s: 0.30, rot: 70deg)
  draw.line(P(497, 674), P(514, 674), stroke: stroke(paint: c-ink, thickness: 0.8pt, dash: (2pt, 2pt)))
  T(517, 707, sz: 11pt, bold: true)[2]

  // ---- 循环底部：物种 3i（Rh–CH(CH3)–CH2–R 烷基插入产物）----
  core(362, 787, 811, 383, 803)
  T(389, 832, sz: 11pt)[CO]
  bond(383, 810, 387, 825)
  // 烷基链：Rh–CH(CH3)–CH2–R
  bond(383, 790, 382, 778)
  bond(382, 778, 363, 768)
  bond(382, 778, 402, 768)
  bond(402, 768, 412, 771)
  T(420, 774, sz: 11pt)[R]
  T(415, 840, sz: 11pt, bold: true)[3i]

  // 红色“ISO”标识（位于循环中央）
  T(387, 663, sz: 13.5pt, bold: true, fill: c-red)[ISO]

  // ---- 循环内部的弯曲箭头 ----
  // 1 → 7i（红，双线）：沿左侧向下
  cbarrow((342, 562), (310, 574), (266, 600), (260, 636), off: 1.8, hl: 11, hw: 4.0, st: red)
  vhead((293, 590), -0.55, 0.83, hl: 9, hw: 4.0, st: red)
  // 7i → 1（红，双线）：沿右侧向上返回；并分叉出 2-烯烃脱附箭头
  cbarrow((256, 642), (266, 606), (296, 578), (336, 557), off: 1.8, hl: 11, hw: 4.0, st: red)
  cbarrow((293, 585), (288, 575), (293, 563), (298, 552), off: 2.0, hl: 9, hw: 4.0, st: red)
  // 7i → 3i（红，双线，烷基迁移插入）
  cbarrow((250, 720), (250, 760), (288, 785), (334, 793), off: 1.8, hl: 11, hw: 4.0, st: red)
  // 1 → 2（黑，双线）：1-烯烃配位
  cbarrow((406, 570), (450, 584), (482, 606), (489, 634), off: 1.8, hl: 11, hw: 4.0, st: ln)
  // 2 → 1（黑，双线）：返回；并分叉出 1-烯烃脱附箭头
  cbarrow((493, 636), (492, 596), (452, 571), (408, 566), off: 1.8, hl: 11, hw: 4.0, st: ln)
  cbarrow((458, 584), (446, 571), (440, 562), (438, 552), off: 2.0, hl: 9, hw: 4.0, st: ln)
  // 3i → 2（黑，双线，β-H 消除）
  cbarrow((439, 786), (470, 772), (488, 750), (487, 724), off: 1.8, hl: 11, hw: 4.0, st: ln)

  // ===================================================================
  // 分图 (c) 参数灵敏度分析 → 参数子集选择 → 估计 / 设计
  // ===================================================================
  panel-tag(26, 878, [c])

  // ---- 框 1：Parameter Sensitivity Analysis ----
  draw.rect(P(124, 876), P(658, 1015), radius: 11 * u, fill: white, stroke: none)
  draw.rect(P(124, 926), P(545, 1014), radius: 3 * u, fill: c-gray, stroke: none)
  draw.rect(P(124, 876), P(658, 1015), radius: 11 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2pt))
  T(382, 900, sz: 15.5pt, bold: true)[参数敏感性分析]
  TL(144, 946, sz: 11pt)[策略：计算和瞬态分析]
  TL(144, 969, sz: 11pt)[参数敏感性（使用奇异值）]
  TL(144, 993, sz: 11pt)[分解（SVD）/QR 分解]
  // 公式：s̄_i = ∂c_i / ∂θ_i
  draw.content(P(597, 970), text(size: 15pt)[$macron(s)_i = (partial c_i)/(partial theta_i)$], anchor: "center")

  // 向下箭头
  draw.line(P(391, 1025), P(391, 1072), stroke: stroke(paint: c-ink, thickness: 1.8pt))
  vhead((391, 1073), 0, 1, hl: 18, hw: 16, st: stroke(paint: c-ink, thickness: 1.8pt))

  // ---- 框 2：Parameter Subset Selection ----
  draw.rect(P(86, 1083), P(697, 1241), radius: 11 * u, fill: white, stroke: none)
  draw.rect(P(86, 1125), P(697, 1240), radius: 3 * u, fill: c-gray, stroke: none)
  draw.rect(P(86, 1083), P(697, 1241), radius: 11 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2pt))
  T(377, 1104, sz: 15.5pt, bold: true)[参数子集选择]
  TL(109, 1146, sz: 11pt)[• 利用矩阵 FIM(t) = S(t) 辨识敏感参数]
  TL(109, 1170, sz: 11pt)[• 敏感参数数量 = rank(FIM(t))]
  TL(109, 1193, sz: 11pt)[• 直接的模型降阶（保留重要参数！）]
  TL(122, 1217, sz: 11pt)[和（动态）实验设计]

  // 弧形箭头：框 2 → 框 4（右）
  cbarrow((308, 1286), (340, 1250), (430, 1248), (478, 1286), off: 1.4, hl: 14, hw: 11, st: stroke(paint: c-ink, thickness: 1.9pt))

  // ---- 框 3：Parameter Estimation ----
  draw.rect(P(154, 1297), P(373, 1457), radius: 11 * u, fill: white, stroke: none)
  draw.rect(P(154, 1376), P(374, 1456), radius: 3 * u, fill: c-gray, stroke: none)
  draw.rect(P(154, 1297), P(373, 1457), radius: 11 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2pt))
  T(266, 1322, sz: 15.5pt, bold: true)[参数]
  T(266, 1353, sz: 15.5pt, bold: true)[估算]
  TL(165, 1401, sz: 11pt)[• 降阶模型]
  TL(165, 1425, sz: 11pt)[• 最小不确定性]

  // ---- 框 4：Experimental Design ----
  draw.rect(P(415, 1294), P(650, 1458), radius: 11 * u, fill: white, stroke: none)
  draw.rect(P(415, 1375), P(650, 1456), radius: 3 * u, fill: c-gray, stroke: none)
  draw.rect(P(415, 1294), P(650, 1458), radius: 11 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2pt))
  T(533, 1324, sz: 15.5pt, bold: true)[实验性]
  T(533, 1355, sz: 15.5pt, bold: true)[设计]
  TL(429, 1403, sz: 11pt)[• 最小的试验工作量]
  TL(429, 1427, sz: 11pt)[• 最大信息增益]

  // 底部弧形箭头：框 4 → 框 3（左）
  cbarrow((477, 1466), (440, 1497), (340, 1498), (307, 1466), off: 1.4, hl: 14, hw: 11, st: stroke(paint: c-ink, thickness: 1.9pt))
})
