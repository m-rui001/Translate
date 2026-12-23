// =====================================================================
// 图 3.55 —— 氢甲酰化反应总览：(a) 反应式；(b) 催化剂预平衡与催化循环；
//            (c) 操作态 IR 热图与扰动实验
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_55.png（906×1406 px）
//
// 版式（全部按原图像素坐标定位，左上原点、y 向下，经 P() 换算至画布）：
//   (a) 反应式：灰/绿拼图胶囊，1-烯烃（typed-smiles）→ 正构醛（typed-smiles），
//       条件框内注 [cat.] 与 CO/H₂；
//   (b) 催化剂预平衡：PC1（蓝，Rh(acac)(CO)₂）、PC2（绿，Rh(acac)(P∩P)）、
//       橙色 Rh(P∩P)(CO)₂H、灰色叉形 TC 与 Dimer，Δt 平衡箭头连接；
//       下方催化循环 nHYFO：1、2、3n、4n、5n、6n 与灰色 5nCO 叉形，
//       有机链段（烯烃/烷基/酰基）由 typed-smiles 绘制，Rh/P∩P/CO/H 用 CeTZ 排版；
//   (c) 操作态 IR 热图：蓝底 + 绿/黄/棕特征带（示意近似），外框 268–633 × 844–1308，
//       上下波数刻度（2140→1960 cm⁻¹，竖向标签）、右侧时间轴（0/4.0/5.5 h）、
//       左侧三块催化剂色块与底部/右侧扰动标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 906×1406，宽 14 cm
#let W = 14
#let u = W / 906
#set page(width: W * 1cm, height: 1406 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 线宽换算：1 原图像素 ≈ 0.44 pt
#let lw(px) = px * u * 28.346 * 1pt

// 文字 helper
#let T(x, y, body, size: 8pt, weight: "regular", fill: rgb("#1B1B1B"), anchor: "center", style: "normal", font: "Arial") = draw.content(
  P(x, y), anchor: anchor, text(font: font, size: size, fill: fill, weight: weight, style: style, body),
)

// 线段
#let L(x1, y1, x2, y2, w: 1.0, col: rgb("#1B1B1B")) = draw.line(
  P(x1, y1), P(x2, y2), stroke: stroke(paint: col, thickness: lw(w)),
)

// 箭头头部（在 (x,y) 沿单位方向 (ux,uy) 绘制两翼）
#let barb(x, y, ux, uy, head: 6, hw: 3.2, w: 1.0, col: rgb("#1B1B1B")) = {
  draw.line(P(x, y), P(x - ux * head - uy * hw, y - uy * head + ux * hw), stroke: stroke(paint: col, thickness: lw(w)))
  draw.line(P(x, y), P(x - ux * head + uy * hw, y - uy * head - ux * hw), stroke: stroke(paint: col, thickness: lw(w)))
}

// 直线箭头
#let arrow(x1, y1, x2, y2, w: 1.0, head: 6, col: rgb("#1B1B1B")) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: stroke(paint: col, thickness: lw(w)))
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  barb(x2, y2, dx / d, dy / d, head: head, hw: head * 0.55, w: w, col: col)
}

// 折线/曲线箭头（沿 pts 折线，末端加箭头）
#let curve-arrow(pts, w: 1.2, head: 6, col: rgb("#1B1B1B")) = {
  let ps = pts.map(q => P(q.at(0), q.at(1)))
  draw.line(..ps, stroke: stroke(paint: col, thickness: lw(w)))
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  if d > 0 {
    barb(b.at(0), b.at(1), dx / d, dy / d, head: head, hw: head * 0.55, w: w, col: col)
  }
}

// 平衡箭头（上弧向右、下弧向左，原图的弧形双鱼钩）
#let equil(x1, x2, y, w: 1.0) = {
  let xm = (x1 + x2) / 2
  curve-arrow(((x1, y - 1), (xm, y - 15), (x2, y - 10)), w: w, head: 6)
  curve-arrow(((x2, y + 1), (xm, y + 15), (x1, y + 10)), w: w, head: 6)
}

// 圆弧折线（螯合弧）：cx,cy 圆心；a0,a1 角度（度，y 向上坐标）；r 半径（像素）
#let arc-path(cx, cy, r, a0, a1, w: 1.0, steps: 18) = {
  let pts = ()
  for k in range(steps + 1) {
    let a = (a0 + (a1 - a0) * k / steps) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, stroke: stroke(paint: rgb("#1B1B1B"), thickness: lw(w)))
}

// 哈什键（由细到粗的短斜线）
#let hashed-wedge(x1, y1, x2, y2, n: 4, w: 0.85) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  for k in range(n) {
    let t = (k + 1) / (n + 1)
    let bx = x1 + dx * t
    let by = y1 + dy * t
    let h = 1.0 + 3.0 * t
    draw.line(P(bx - nx * h, by - ny * h), P(bx + nx * h, by + ny * h), stroke: stroke(paint: rgb("#1B1B1B"), thickness: lw(w)))
  }
}

// 实心楔形键：窄端 (x1,y1) → 宽端 (x2,y2)
#let wedge-bond(x1, y1, x2, y2, hw: 3.6) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  let t = calc.max(0, d - 8)
  let bx = x1 + ux * t
  let by = y1 + uy * t
  draw.line(P(x1, y1), P(bx + nx * hw, by + ny * hw), P(bx - nx * hw, by - ny * hw), close: true, fill: rgb("#1B1B1B"), stroke: none)
}

// P∩P 螯合配体：两个 P 原子 + 左侧螯合弧 + 上哈什键/下实楔键连到 Rh(rx,ry)
#let phosphine(rx, ry, px: 20, py: 11, r: 13, arc-dx: 15) = {
  let x1 = rx - px
  let y1 = ry - py
  let x2 = rx - px
  let y2 = ry + py
  T(x1, y1, [P], size: 7.4pt)
  T(x2, y2, [P], size: 7.4pt)
  arc-path(x1 - arc-dx + 2, ry, r, 100, 260, w: 1.0)
  hashed-wedge(x1 + 4, y1 + 3, rx - 8, ry - 3, n: 3)
  wedge-bond(x2 + 2, y2 - 2, rx - 6, ry + 3, hw: 2.8)
  // P 向 Rh 的键：上哈什键直接到 Rh 附近；下实楔键已画
}

// 分子 helper（typed-smiles 缩放；原点为分子中心）
#let mol(smi, x, y, s, rot: 0deg, mirror: none, fs: 6pt, bw: 1.2pt) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(smi, origin: P(x, y), color: false, rotation: rot, mirror: mirror, font-size: fs, bond-stroke: bw)
})

// 圆角矩形块
#let rbox(x0, y0, x1, y1, fill, r: 10, edge: none) = draw.rect(
  P(x0, y0), P(x1, y1), radius: r * u, fill: fill,
  stroke: if edge == none { none } else { stroke(paint: edge, thickness: lw(1.2)) },
)

// 灰色叉形块（4 臂 X 形 + 白色菱形中心；模拟原图 Rh 簇的灰色叉形底）
#let cross(xc, yc, w, h, fill: rgb("#A7A9AC")) = {
  // 两条 45° 交叉的矩形条 → 4 臂 X 形（臂宽取短边 0.38，端头平切）
  let t = 0.38 * calc.min(w, h)
  let half = (w / 2) * calc.sqrt(2) - t / 2
  let s = t / 2
  let bar(dx, dy) = {
    let px = -dy
    let py = dx
    draw.line(
      P(xc + half * dx + s * px, yc + half * dy + s * py),
      P(xc + half * dx - s * px, yc + half * dy - s * py),
      P(xc - half * dx - s * px, yc - half * dy - s * py),
      P(xc - half * dx + s * px, yc - half * dy + s * py),
      close: true, fill: fill, stroke: none,
    )
  }
  bar(0.70710678, 0.70710678)
  bar(0.70710678, -0.70710678)
}

// 带圈面板字母（衬线粗斜体，同原图）
#let letter(x, y, ch) = {
  draw.circle(P(x, y), radius: 15.5 * u, fill: white, stroke: stroke(paint: rgb("#1B1B1B"), thickness: lw(1.5)))
  T(x, y + 1, ch, size: 11.5pt, weight: "bold", style: "italic", font: "Times New Roman")
}

// =====================================================================
// 颜色
// =====================================================================
#let c-blue = rgb("#18AEE4")
#let c-green = rgb("#89C763")
#let c-orange = rgb("#FDBD29")
#let c-gray = rgb("#CCCED0")
#let c-dgray = rgb("#A7A9AC")
#let ink = rgb("#1B1B1B")

// =====================================================================
// (a) 反应式
// =====================================================================
#let section-a() = {
  letter(27.5, 28, "a")
  T(350, 38, [Hydroformylation], size: 13pt, weight: "bold")

  // 拼图胶囊：左侧灰色块（带白色圆缺口）+ 右侧绿色块（左右圆形凸耳）
  draw.rect(P(132, 72), P(484, 163), radius: 14 * u, fill: c-gray, stroke: none)
  draw.circle(P(132, 117), radius: 16.5 * u, fill: white, stroke: none)
  draw.rect(P(285, 74), P(462, 161), radius: 12 * u, fill: c-green, stroke: none)
  draw.circle(P(276, 117), radius: 19 * u, fill: c-green, stroke: none)
  draw.circle(P(464, 117), radius: 18 * u, fill: c-green, stroke: stroke(paint: c-gray, thickness: lw(2.0)))

  // 条件文字（黑字直接压在胶囊上，无白底框）与箭头
  T(304, 103, [[cat.]], size: 11pt)
  arrow(263, 117, 340, 117, w: 1.2, head: 6)
  T(307, 128, [CO/H#sub[2]], size: 9.5pt)

  // 1-烯烃 R₃–CH₂–CH=CH₂（左端双键，右端 R₃）
  mol("C=CC{R_3}", 208, 117, 0.39, fs: 6pt, bw: 1.3pt)
  // 正构醛 O=CH–CH₂–CH₂–CH₂–R₃
  mol("[H]C(=O)CCC{R_3}", 409, 116, 0.37, fs: 6pt, bw: 1.3pt)
}

// =====================================================================
// (b) 催化剂预平衡 + 催化循环
// =====================================================================
#let section-b() = {
  letter(27.5, 196.5, "b")
  T(78, 205, [Catalyst], size: 10pt, weight: "bold", anchor: "west")
  T(78, 230, [pre-equilibrium], size: 10pt, weight: "bold", anchor: "west")

  // 虚线上边界
  draw.line(P(28, 395), P(890, 395), stroke: stroke(paint: ink, thickness: lw(1.3), dash: (5.5pt, 3.5pt)))

  // ---------------- 预平衡：PC1（蓝） ----------------
  rbox(28, 255, 124, 389, c-blue, r: 12)
  T(87, 374, [PC1], size: 9pt, weight: "bold")
  // 两个 CO（左侧）
  T(43, 306, [OC], size: 7.4pt)
  T(43, 331, [OC], size: 7.4pt)
  L(52, 309, 61, 317, w: 0.9)
  L(52, 329, 61, 324, w: 0.9)
  // Rh 与原位配位的 acac 环（按原图坐标：O–C1=C2–C3–O 螯合环）
  T(70, 320, [Rh], size: 8pt)
  T(80, 295, [O], size: 7.4pt)
  T(80, 344, [O], size: 7.4pt)
  L(73, 312, 78, 303, w: 0.9)
  L(73, 328, 78, 337, w: 0.9)
  // O=C1（双键，水平）
  L(88, 292, 100, 292, w: 0.9)
  L(91, 298, 98, 298, w: 0.9)
  // C1–C2（双键，斜向右下）
  L(100, 292, 112, 315, w: 0.9)
  L(96, 300, 106, 317, w: 0.9)
  // C2–C3（双键，斜向左下）
  L(112, 317, 100, 338, w: 0.9)
  L(107, 318, 99, 334, w: 0.9)
  // C3–O（单键，水平）
  L(100, 340, 88, 343, w: 0.9)
  L(98, 341, 91, 343, w: 0.9)
  // 两个甲基支链
  L(100, 289, 116, 279, w: 0.9)
  L(100, 338, 116, 361, w: 0.9)

  // ---------------- 预平衡：PC2（绿） ----------------
  rbox(209, 255, 305, 389, c-green, r: 12)
  T(245, 374, [PC2], size: 9pt, weight: "bold")
  // P∩P 螯合配体
  T(231, 301, [P], size: 7.4pt)
  T(231, 325, [P], size: 7.4pt)
  arc-path(225, 316, 13, 100, 260, w: 1.0)
  hashed-wedge(236, 304, 246, 313, n: 3)
  wedge-bond(236, 322, 248, 317, hw: 2.4)
  T(255, 315, [Rh], size: 8pt)
  // acac 螯合环
  T(263, 291, [O], size: 7.4pt)
  T(263, 338, [O], size: 7.4pt)
  L(258, 307, 262, 299, w: 0.9)
  L(258, 323, 262, 331, w: 0.9)
  L(271, 291, 285, 291, w: 0.9)
  L(271, 297, 283, 297, w: 0.9)
  L(285, 291, 296, 315, w: 0.9)
  L(289, 303, 293, 314, w: 0.9)
  L(296, 316, 285, 338, w: 0.9)
  L(288, 333, 285, 323, w: 0.9)
  L(285, 340, 271, 340, w: 0.9)
  L(283, 334, 272, 334, w: 0.9)
  L(285, 288, 299, 273, w: 0.9)
  L(285, 340, 299, 358, w: 0.9)

  // ---------------- 预平衡：橙色 Rh(P∩P)(CO)₂H ----------------
  rbox(400, 257, 496, 362, c-orange, r: 12)
  T(445, 287, [H], size: 7.4pt)
  T(475, 285, [RS], size: 7.4pt)
  L(445, 294, 445, 306, w: 0.9)
  L(456, 315, 465, 315, w: 0.9)
  T(425, 301, [P], size: 7.4pt)
  T(425, 325, [P], size: 7.4pt)
  arc-path(420, 315, 13, 100, 260, w: 1.0)
  hashed-wedge(432, 303, 442, 311, n: 3)
  wedge-bond(433, 322, 444, 317, hw: 2.4)
  T(449, 315, [Rh], size: 7.4pt)
  T(450, 342, [CO], size: 7.4pt)
  T(456, 336, [CO], size: 7.4pt)
  L(449, 326, 449, 333, w: 0.9)

  // ---------------- 灰色叉形 TC 与 Dimer ----------------
  cross(641, 316, 100, 100, fill: c-dgray)
  T(445, 287, [H], size: 7.4pt)
  T(609, 303, [OC], size: 6.4pt)
  T(609, 328, [OC], size: 6.4pt)
  T(449, 315, [Rh], size: 7.4pt)
  T(678, 316, [CO], size: 6.4pt)
  T(646, 344, [CO], size: 7.0pt)
  T(670, 374, [TC], size: 9pt, weight: "bold")

  cross(835, 316, 100, 100, fill: c-dgray)
  T(834, 279, [O], size: 7.4pt)
  T(804, 294, [OC], size: 7.4pt)
  T(864, 293, [CO], size: 7.4pt)
  T(792, 316, [OC], size: 6.2pt)
  T(449, 315, [Rh], size: 7.4pt)
  T(449, 315, [Rh], size: 7.4pt)
  T(876, 316, [CO], size: 6.2pt)
  T(804, 337, [OC], size: 7.4pt)
  T(862, 338, [CO], size: 7.4pt)
  T(834, 353, [O], size: 7.4pt)
  T(835, 374, [Dimer], size: 9pt, weight: "bold")

  // ---------------- 预平衡箭头与条件 ----------------
  equil(128, 204, 316)
  T(158, 272, [P∩P], size: 9pt)
  T(185, 360, [2 CO], size: 9pt)
  equil(310, 396, 316)
  T(343, 270, [2 CO, H#sub[2]], size: 9pt)
  T(345, 352, [acac-H], size: 9pt)
  equil(510, 586, 316)
  T(535, 270, [2 CO], size: 9pt)
  T(530, 352, [P∩P], size: 9pt)
  equil(704, 777, 316)
  T(736, 270, [H#sub[2]], size: 9pt)

  // 橙色框 → 循环物种 1 的向下箭头（CO）
  arrow(462, 364, 462, 438, w: 1.0, head: 6)
  T(478, 412, [CO], size: 8.5pt)

  // ---------------- 图例：n-aldehyde（绿框）与 1-alkene（黑框） ----------------
  rbox(248, 433, 345, 496, white, r: 8, edge: rgb("#8CC63F"))
  mol("[H]C(=O)CCC{R}", 296, 452, 0.23, fs: 5.6pt, bw: 1.0pt)
  T(296, 480, [n-aldeyhde], size: 7.6pt)  // 原图拼写即 n-aldeyhde（保留原文）
  // 绿色小方块（R 基团图例）
  draw.rect(P(355, 447), P(370, 462), fill: white, stroke: stroke(paint: rgb("#8CC63F"), thickness: lw(1.5)))
  // 1-alkene 黑框 + 内部骨架；右侧空心圆为 R 基团图例
  rbox(495, 432, 562, 492, white, r: 8, edge: ink)
  mol("C=CC{R}", 526, 456, 0.29, fs: 5.6pt, bw: 1.0pt)
  T(528, 480, [1-alkene], size: 7.6pt)
  draw.circle(P(580, 452.5), radius: 8.5 * u, fill: white, stroke: stroke(paint: ink, thickness: lw(1.4)))

  // ---------------- 催化循环 ----------------
  T(81, 470, [Catalytic], size: 10pt, weight: "bold", anchor: "west")
  T(81, 493, [cycle], size: 10pt, weight: "bold", anchor: "west")
  T(446, 600, [nHYFO], size: 9.5pt, weight: "bold")

  // 物种 6n（左上）：Rh(P∩P)(H)₂(CO) + 酰基链（C(=O)CCC{R}）
  mol("C(=O)CCC{R}", 347, 541, 0.34, mirror: "vertical", fs: 5.8pt, bw: 1.1pt)
  L(316, 556, 325, 549, w: 1.0)
  T(316, 563, [Rh], size: 6.8pt)
  T(300, 555, [P], size: 6.8pt)
  T(300, 578, [P], size: 6.8pt)
  arc-path(284, 566, 13, 100, 260, w: 0.9)
  hashed-wedge(304, 558, 309, 561, n: 2)
  wedge-bond(303, 576, 309, 566, hw: 2.2)
  T(341, 557, [H], size: 6.8pt)
  T(341, 574, [H], size: 6.8pt)
  T(320, 585, [CO], size: 6.8pt)
  L(324, 565, 335, 560, w: 0.8)
  L(324, 568, 335, 572, w: 0.8)
  L(319, 570, 320, 578, w: 0.8)
  T(357, 592, [6n], size: 9pt, weight: "bold")

  // 物种 5n（左中）：Rh(P∩P)(CO) + 酰基链
  mol("C(=O)CCC{R}", 347, 647, 0.34, mirror: "vertical", fs: 5.8pt, bw: 1.1pt)
  L(321, 663, 325, 655, w: 1.0)
  T(321, 672, [Rh], size: 6.8pt)
  T(302, 664, [P], size: 6.8pt)
  T(302, 688, [P], size: 6.8pt)
  arc-path(286, 676, 13, 100, 260, w: 0.9)
  hashed-wedge(306, 668, 312, 670, n: 2)
  wedge-bond(305, 686, 312, 676, hw: 2.2)
  T(321, 695, [CO], size: 6.8pt)
  L(321, 678, 321, 688, w: 0.8)
  T(357, 690, [5n], size: 9pt, weight: "bold")

  // 物种 5nCO（左下灰色叉形）：Rh(P∩P)(CO)₂(酰基)
  cross(161.5, 675.5, 100, 100, fill: c-dgray)
  mol("C(=O)CCC{R}", 185, 644, 0.235, rot: -32deg, mirror: "vertical", fs: 5.8pt, bw: 1.1pt)
  T(162, 673, [Rh], size: 6.8pt)
  T(142, 666, [P], size: 6.8pt)
  T(142, 689, [P], size: 6.8pt)
  arc-path(126, 678, 13, 100, 260, w: 0.9)
  hashed-wedge(146, 670, 153, 672, n: 2)
  wedge-bond(145, 687, 153, 677, hw: 2.2)
  T(196, 674, [CO], size: 6.8pt)
  T(162, 696, [CO], size: 6.8pt)
  L(171, 674, 187, 674, w: 0.8)
  L(162, 682, 162, 688, w: 0.8)
  T(204, 707, [5nCO], size: 7.6pt, weight: "bold")
  L(160, 648, 160, 662, w: 0.9)

  // 物种 1（顶部）：Rh(P∩P)(H)(CO)
  T(449, 471, [H], size: 6.8pt)
  T(451, 500, [Rh], size: 6.8pt)
  T(429, 485, [P], size: 6.8pt)
  T(429, 509, [P], size: 6.8pt)
  arc-path(413, 497, 13, 100, 260, w: 0.9)
  hashed-wedge(433, 488, 442, 494, n: 2)
  wedge-bond(433, 506, 442, 502, hw: 2.2)
  T(454, 526, [CO], size: 6.8pt)
  L(450, 477, 450, 491, w: 0.8)
  L(451, 505, 451, 518, w: 0.8)
  T(437, 535, [1], size: 9pt, weight: "bold")

  // 物种 2（右上）：Rh(P∩P)(H)(CO)(烯烃配合物)
  mol("C=CC{R}", 608, 566, 0.29, rot: 12deg, fs: 5.8pt, bw: 1.1pt)
  T(549, 543, [H], size: 6.8pt)
  T(549, 566, [Rh], size: 6.8pt)
  T(529, 559, [P], size: 6.8pt)
  T(529, 583, [P], size: 6.8pt)
  arc-path(513, 571, 13, 100, 260, w: 0.9)
  hashed-wedge(533, 562, 542, 566, n: 2)
  wedge-bond(533, 580, 542, 572, hw: 2.2)
  T(549, 590, [CO], size: 6.8pt)
  L(549, 549, 549, 558, w: 0.8)
  L(549, 572, 549, 584, w: 0.8)
  T(579, 598, [2], size: 9pt, weight: "bold")

  // 物种 3n（右下）：Rh(P∩P)(CO)(烷基链)
  mol("CCC{R}", 583, 645, 0.37, fs: 5.8pt, bw: 1.1pt)
  L(547, 661, 556, 650, w: 1.0)
  T(547, 672, [Rh], size: 6.8pt)
  T(528, 664, [P], size: 6.8pt)
  T(528, 688, [P], size: 6.8pt)
  arc-path(512, 676, 13, 100, 260, w: 0.9)
  hashed-wedge(532, 667, 540, 671, n: 2)
  wedge-bond(532, 686, 540, 677, hw: 2.2)
  T(547, 696, [CO], size: 6.8pt)
  L(547, 660, 547, 650, w: 0.8)
  L(547, 678, 547, 689, w: 0.8)
  T(578, 691, [3n], size: 9pt, weight: "bold")

  // 物种 4n（底部）：Rh(P∩P)(CO)₂-烷基（原图 4n 链未画 O）
  mol("CCC{R}", 456, 710, 0.33, rot: 90deg, fs: 5.8pt, bw: 1.1pt)
  L(446, 739, 453, 733, w: 1.0)
  T(446, 744, [Rh], size: 6.8pt)
  T(414, 736, [P], size: 6.8pt)
  T(416, 759, [P], size: 6.8pt)
  arc-path(400, 748, 13, 100, 260, w: 0.9)
  hashed-wedge(418, 738, 430, 742, n: 2)
  wedge-bond(418, 757, 430, 749, hw: 2.2)
  T(471, 744, [CO], size: 6.8pt)
  T(438, 766, [CO], size: 6.8pt)
  L(455, 744, 462, 744, w: 0.8)
  L(447, 749, 447, 758, w: 0.8)
  T(479, 772, [4n], size: 9pt, weight: "bold")

  // ---------------- 循环箭头 ----------------
  // 6n → 1（右上弧）
  curve-arrow(((352, 521), (370, 498), (392, 487)), w: 1.4, head: 6)
  // 1 → 2（右下弧）
  curve-arrow(((480, 494), (500, 510), (527, 527)), w: 1.4, head: 6)
  // 2 → 3n（向下）
  curve-arrow(((559, 602), (556, 618), (556, 633)), w: 1.4, head: 6)
  // 3n ⇌ 4n（CO 出入，左下弧）
  curve-arrow(((531, 707), (512, 722), (493, 736)), w: 1.2, head: 5)
  curve-arrow(((495, 728), (513, 713), (530, 702)), w: 1.2, head: 5)
  T(540, 743, [CO], size: 8.5pt)
  // 4n ⇌ 5n（底部双弧）
  curve-arrow(((392, 712), (368, 722), (340, 734)), w: 1.2, head: 5)
  curve-arrow(((340, 726), (366, 716), (390, 707)), w: 1.2, head: 5)
  // 5n ⇌ 6n（竖直双向，H₂）
  curve-arrow(((300, 627), (294, 613), (300, 599)), w: 1.2, head: 5)
  curve-arrow(((305, 599), (309, 613), (303, 627)), w: 1.2, head: 5)
  T(276, 616, [H#sub[2]], size: 9pt, weight: "bold")
  // 5nCO ⇌ 5n（CO）
  equil(210, 250, 666, w: 0.9)
  T(244, 636, [CO], size: 8.5pt)
}

// =====================================================================
// (c) 操作态 IR 热图 + 催化剂配合物 + 扰动标注
// =====================================================================
// 热图外框与波数/时间映射（按原图量取）
#let HX0 = 268.0
#let HX1 = 633.0
#let HY0 = 844.0
#let HY1 = 1308.0
// 波数：2140 cm⁻¹ → x=286；1960 cm⁻¹ → x=613（两侧各留 18 px 边距）
#let wav-c(w) = 286 + (2140 - w) / 180 * 327
// 时间：0 h → y=1275；5.5 h → y=950（每秒约 59.1 px/h，向上为时间增大）
#let time-y(t) = 1275 - 59.1 * t

// 高斯核（用于热图色带/上边缘凸起）
#let gauss(x, c, s) = calc.exp(-calc.pow((x - c) / s, 2))

// 热图着色区上边缘（有若干向上凸起的峰，对应强吸收带）
#let ytop(x) = (
  930
    - 30 * gauss(x, wav-c(2020), 9)
    - 14 * gauss(x, wav-c(2070), 11)
    - 16 * gauss(x, wav-c(1985), 11)
    - 8 * gauss(x, wav-c(1958), 9)
    - 6 * gauss(x, wav-c(2106), 13)
)

// 热图着色区下边缘（轻微波浪）
#let ybase(x) = 1276 - 8 * calc.sin((x - 268) * 0.075) - 6 * gauss(x, wav-c(2020), 12)

// 竖直色带：从 y0 到 y1 的矩形（固定宽度）
#let vstrip(xc, half, y0, y1, col, op: 100%) = draw.rect(
  P(xc - half, y0), P(xc + half, y1), fill: col.transparentize(100% - op), stroke: none,
)

// 热图：蓝底 + 多个竖直特征带（蓝→青→绿→黄→棕），为原图的示意近似
#let heat-c() = {
  // 蓝色底
  draw.rect(P(HX0, 900), P(HX1, 1278), fill: rgb("#17B4D9"), stroke: none)
  // 深浅蓝竖向条带（模拟等高线纹理）
  let blues = (
    (2136, 5, "#0F9BC4", 55%), (2124, 4, "#6FD0E8", 45%), (2112, 6, "#128FB8", 50%),
    (2096, 8, "#3FC0DE", 50%), (2084, 5, "#0E88B0", 55%), (2062, 7, "#25B0D4", 55%),
    (2050, 5, "#0E88B0", 55%), (2036, 8, "#188BB4", 50%), (2008, 7, "#25A8CC", 50%),
    (1994, 6, "#0E88B0", 55%), (1968, 8, "#1892BC", 55%),
  )
  for (w, hw, col, op) in blues {
    vstrip(wav-c(w), hw, 890, 1280, rgb(col), op: op)
  }
  // 2140 附近亮青带
  vstrip(wav-c(2138), 6, 900, 1280, rgb("#8FD4EC"), op: 55%)
  // --- 特征带（从底向上，主带 2020 最强） ---
  // 2070：青 + 绿（底段）
  vstrip(wav-c(2070), 10, 910, 1280, rgb("#7FD2E8"), op: 55%)
  vstrip(wav-c(2070), 6, 1060, 1280, rgb("#7CC65A"), op: 60%)
  vstrip(wav-c(2070), 3.5, 1160, 1280, rgb("#D6D64E"), op: 60%)
  // 2020：主强带（青→绿→黄→棕芯，向上延伸到接近框架顶部）
  vstrip(wav-c(2020), 16, 880, 1280, rgb("#8FD2E8"), op: 55%)
  vstrip(wav-c(2020), 10, 880, 1280, rgb("#7CC65A"), op: 70%)
  vstrip(wav-c(2020), 6, 900, 1280, rgb("#E6D44A"), op: 75%)
  vstrip(wav-c(2020), 2.6, 920, 1280, rgb("#B08A2C"), op: 85%)
  vstrip(wav-c(2021), 1.2, 960, 1210, rgb("#8A6A20"), op: 80%)
  // 2002：短黄绿带
  vstrip(wav-c(2002), 5, 1130, 1280, rgb("#8CC85C"), op: 55%)
  vstrip(wav-c(2002), 2.2, 1210, 1280, rgb("#DAD852"), op: 60%)
  // 1985：青 + 绿
  vstrip(wav-c(1985), 11, 900, 1280, rgb("#8FD2E8"), op: 50%)
  vstrip(wav-c(1985), 6, 1080, 1280, rgb("#7CC65A"), op: 60%)
  vstrip(wav-c(1985), 3, 1180, 1280, rgb("#D4D64E"), op: 55%)
  // 1958：绿
  vstrip(wav-c(1958), 9, 900, 1280, rgb("#7FD2E8"), op: 50%)
  vstrip(wav-c(1958), 5, 1100, 1280, rgb("#7CC65A"), op: 60%)
  // 2106：底部小绿峰
  vstrip(wav-c(2108), 5, 1190, 1280, rgb("#7CC65A"), op: 55%)
}

#let section-c() = {
  letter(27.5, 904.5, "c")

  // --- 热图着色区（多边形填充） ---
  {
    let top = ()
    let bot = ()
    let x = HX0
    while x <= HX1 {
      top.push(P(x, ytop(x)))
      bot.push(P(x, ybase(x)))
      x += 3
    }
    let pts = top + bot.rev()
    draw.line(..pts, close: true, fill: rgb("#17B4D9"), stroke: none)
  }
  // 色带限制在 [900,1278]，用白色上下遮罩裁到波浪边界
  heat-c()
  {
    // 上遮罩：框顶 844 → ytop(x) 曲线
    let pts = (P(HX0, HY0), P(HX1, HY0))
    let x = HX1
    while x >= HX0 {
      pts.push(P(x, ytop(x)))
      x -= 3
    }
    draw.line(..pts, close: true, fill: white, stroke: none)
    // 下遮罩：ybase(x) 曲线 → 框底 1308
    let pts2 = ()
    let x2 = HX0
    while x2 <= HX1 {
      pts2.push(P(x2, ybase(x2)))
      x2 += 3
    }
    pts2.push(P(HX1, HY1))
    pts2.push(P(HX0, HY1))
    draw.line(..pts2, close: true, fill: white, stroke: none)
  }

  // --- 白色区域内的浅灰竖向网格线（主刻度处） ---
  for w in range(2140, 1959, step: -20) {
    let px = wav-c(w)
    draw.line(P(px, HY0), P(px, ytop(px)), stroke: stroke(paint: rgb("#E2E2E2"), thickness: lw(0.7)))
    draw.line(P(px, ybase(px)), P(px, HY1), stroke: stroke(paint: rgb("#E2E2E2"), thickness: lw(0.7)))
  }

  // --- 外框 ---
  draw.rect(P(HX0, HY0), P(HX1, HY1), fill: none, stroke: stroke(paint: ink, thickness: lw(1.0)))

  // --- 上下波数刻度：每 10 cm⁻¹ 小刻度；每 20 cm⁻¹ 主刻度 + 竖向标签 ---
  for w in range(1960, 2141, step: 10) {
    let px = wav-c(w)
    let major = calc.rem(w - 1960, 20) == 0
    let tl = if major { 7.0 } else { 4.0 }
    draw.line(P(px, HY0), P(px, HY0 - tl), stroke: stroke(paint: ink, thickness: lw(0.9)))
    draw.line(P(px, HY1), P(px, HY1 + tl), stroke: stroke(paint: ink, thickness: lw(0.9)))
  }
  for w in range(2140, 1959, step: -20) {
    let px = wav-c(w)
    draw.content(P(px, 813), anchor: "center", text(fill: ink, size: 8.5pt, rotate(-90deg, reflow: true, str(w))))
    draw.content(P(px, 1341), anchor: "center", text(fill: ink, size: 8.5pt, rotate(-90deg, reflow: true, str(w))))
  }
  T(446, 1385, [Wavenumber / cm#super[-1]], size: 10.5pt, weight: "bold")

  // --- 左右竖直向上箭头（时间轴） ---
  arrow(268, 1280, 268, 888, w: 1.2, head: 7)
  arrow(632, 1280, 632, 888, w: 1.2, head: 7)
  // 时间刻度与标签（0 / 4.0 / 5.5 h）
  for (yy, lab) in ((1275, "0"), (1038, "4.0"), (950, "5.5")) {
    L(632, yy, 646, yy, w: 1.0)
    T(648, yy + 1, lab, size: 6.8pt, anchor: "west")
  }
  T(640, 897, [Time / h], size: 10.5pt, weight: "bold", anchor: "west")

  // --- 左侧三个催化剂配合物色块（底部带右向箭头） ---
  rbox(80, 940, 246, 1180, rgb("#FDBD29"), r: 10)
  T(163, 1065, [HRh(CO)#sub[2]#[(P∩P)]], size: 10.5pt, weight: "bold")
  arrow(80, 1180, 268, 1180, w: 1.3, head: 7)
  rbox(80, 1188, 246, 1225, rgb("#89C763"), r: 8)
  T(163, 1208, [Rh(acac)(P∩P)], size: 9.5pt, weight: "bold")
  arrow(80, 1225, 268, 1225, w: 1.3, head: 7)
  rbox(80, 1233, 246, 1269, rgb("#18AEE4"), r: 8)
  T(163, 1254, [Rh(acac)(CO)#sub[2]], size: 9.5pt, weight: "bold")
  arrow(80, 1269, 268, 1269, w: 1.3, head: 7)

  // --- 底部说明箭头与文字 ---
  arrow(160, 1350, 160, 1304, w: 1.8, head: 8)
  T(164, 1370, [Catalyst complex], size: 10.5pt, weight: "bold")
  arrow(760, 1350, 760, 1304, w: 1.8, head: 8)
  T(748, 1368, [Perturbation], size: 10.5pt, weight: "bold")

  // --- 右侧扰动实验标注（左向箭头 + 上方文字） ---
  // 1-alkene
  arrow(854, 1037, 676, 1037, w: 1.1, head: 7)
  T(728, 1025, [1-alkene], size: 8.8pt, weight: "bold")
  // CO/H₂ = 1:1
  arrow(854, 1177, 676, 1177, w: 1.1, head: 7)
  T(735, 1165, [CO/H#sub[2] = 1:1], size: 8.6pt, weight: "bold")
  // P∩P
  arrow(854, 1222, 676, 1222, w: 1.1, head: 7)
  T(707, 1210, [P∩P], size: 8.6pt, weight: "bold")
  // Rh(acac)(CO)₂
  arrow(854, 1267, 676, 1267, w: 1.1, head: 7)
  T(745, 1254, [Rh(acac)(CO)#sub[2]], size: 8.6pt, weight: "bold")
}

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(906, 1406), fill: white, stroke: none)
  section-a()
  section-b()
  section-c()
})
