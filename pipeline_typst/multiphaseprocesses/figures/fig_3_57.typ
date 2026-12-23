// =====================================================================
// 图 3.57 —— 长链烯烃异构化/氢甲酰化串联过程及催化循环复杂度总览
// 有机分子骨架全部由 typed-smiles 绘制（SMILES → 骨架式）：
//   1-烯烃 C=CCCCCCCC / 醛 {H}C(=O)CCCCCCCCCC / 2-烯烃 C/C=C/{R} /
//   支链烯烃 C/C=C\{R} / 烷烃 CCC{R} / 正构与支链醛 {H}C(=O)CCC{R}、
//   {H}C(=O)C(C)C{R} / 配合物有机配体 {R}C=C、CCC{R}、C(C)C{R}、
//   O=CC{R}、O=CC(C)C{R}；Rh、P∩P、H、CO 等无机/金属部分仍用 CeTZ。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_57.png（984×1508 px）
//
// 画面结构：
//   (a) 顶部：Isomerization（红箭头块）→ Hydroformylation（绿箭头块）反应总览，
//       中间灰块为烯烃底物；下方大括号标出 Isomerizing / Hydroformylation；
//   (b) 中部：Gas Composition 彩色点线箭头（CO 黄 → H2 蓝 → CO/H2 绿）；
//   (c) 三组逐渐复杂的催化循环微缩图：
//       1) Isomerization （仅异构化，含 1、2、3i、7i、2-alkene）；
//       2) Isomerization + Hydrogenation（加入 7n、3n、alkane）；
//       3) Isomerization + Hydrogenation + Hydroformylation（完整循环，含 4n/4i、5n/5i、6n/6i、醛）；
//   (d) 底部：黑点 Complexity 箭头，表示体系复杂性递增。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布宽 16 cm，按原图比例 984:1508
#let u = 16 / 984
#set page(width: 16cm, height: 1508 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 用 CeTZ group scale 缩放 typed-smiles 分子（键长 cm ≈ 缩放系数）
#let mol(smi, x, y, s, rot: 0deg, mirror: none, fs: 7pt, bw: 2.2pt) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(smi, origin: P(x, y), color: false, rotation: rot, mirror: mirror, font-size: fs, bond-stroke: bw)
})
// 线宽换算：1 px ≈ 0.461 pt
#let lw(px) = px * u * 28.346 * 1pt

// ---------------------------------------------------------------------
// 调色板
// ---------------------------------------------------------------------
#let ink    = rgb("#1A1A1A")
#let red    = rgb("#E8433F")
#let dred   = rgb("#B53533")
#let green  = rgb("#8CC63F")
#let dgreen = rgb("#6FAF45")
#let orange = rgb("#F5C13D")
#let dorg   = rgb("#E0A21E")
#let gray   = rgb("#B5B5B5")
#let blue   = rgb("#29ABE2")
#let yellow = rgb("#F7C43D")
#let lred   = rgb("#F5D6D4")
#let lgreen = rgb("#A9D57F")

// ---------------------------------------------------------------------
// 基础 helper
// ---------------------------------------------------------------------
#let T(x, y, body, size: 10pt, fill: ink, weight: "regular", anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, body), anchor: anchor,
)
#let L(x1, y1, x2, y2, w: 1.1) = draw.line(P(x1, y1), P(x2, y2),
  stroke: stroke(paint: ink, thickness: lw(w)))
#let DL(x1, y1, x2, y2, gap: 2.6, w: 1.0) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * gap / 2
  let ny = dx / len * gap / 2
  draw.line(P(x1 + nx, y1 + ny), P(x2 + nx, y2 + ny), stroke: stroke(paint: ink, thickness: lw(w)))
  draw.line(P(x1 - nx, y1 - ny), P(x2 - nx, y2 - ny), stroke: stroke(paint: ink, thickness: lw(w)))
}

// 二次曲线取点
#let qpt(p0, p1, b, t) = {
  let mx = (p0.at(0) + p1.at(0)) / 2
  let my = (p0.at(1) + p1.at(1)) / 2
  let dx = p1.at(0) - p0.at(0)
  let dy = p1.at(1) - p0.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let cx = mx - dy / len * b
  let cy = my + dx / len * b
  ((1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * cx + t * t * p1.at(0), (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * cy + t * t * p1.at(1))
}
// 单向弯曲箭头
#let carrow(p0, p1, b, col, w: 1.3, head: 7) = {
  let pts = ()
  for k in range(0, 11) { pts.push(P(..qpt(p0, p1, b, k / 10))) }
  draw.line(..pts, stroke: stroke(paint: col, thickness: lw(w)))
  let e = qpt(p0, p1, b, 1)
  let q = qpt(p0, p1, b, 0.88)
  let dx = e.at(0) - q.at(0)
  let dy = e.at(1) - q.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let ca = calc.cos(0.5)
  let sa = calc.sin(0.5)
  let w1 = (e.at(0) - (ux * ca - uy * sa) * head, e.at(1) - (ux * sa + uy * ca) * head)
  let w2 = (e.at(0) - (ux * ca + uy * sa) * head, e.at(1) - (-ux * sa + uy * ca) * head)
  draw.line(P(..w1), P(..e), P(..w2), stroke: stroke(paint: col, thickness: lw(w)))
}
// 可逆双箭头
#let harp(p0, p1, b, col, w: 1.2) = {
  carrow(p0, p1, b, col, w: w)
  carrow(p1, p0, -b * 0.85, col, w: w)
}

// =====================================================================
// 微缩配合物：按缩放比 s 绘制（s=1 约对应底部大循环）
//   Rh/P∩P/H/CO 等无机部分仍用 CeTZ 标签与卡通螯合弧线；
//   有机配体（烯烃、烷基、酰基链）全部由 typed-smiles 用 SMILES 绘制：
//     kind 1/2   η²-烯烃        {R}C=C
//     kind 3/4   烷基           CCC{R}（iso: C(C)C{R}，支链烷基）
//     kind 5/6   酰基           O=CC{R}（iso: O=CC(C)C{R}）
//     kind 7     烷基           CCC{R}（iso: C(C)C{R}）
// =====================================================================
#let species(cx, cy, kind, s: 1.0, iso: false) = {
  let X(dx) = cx + dx * s
  let Y(dy) = cy + dy * s
  let fs = 7.2pt * s
  let put(x, y, body, fill: ink) = draw.content(P(x, y), text(size: fs, fill: fill, body), anchor: "center")
  let seg(x1, y1, x2, y2, w: 0.9) = draw.line(P(x1, y1), P(x2, y2), stroke: stroke(paint: ink, thickness: lw(w * s)))
  // 中心 Rh
  put(cx, cy, [Rh])
  // P∩P 螯合（左侧）
  put(X(-27), Y(-11), [P])
  put(X(-27), Y(16), [P])
  seg(X(-21), Y(-8), X(-9), Y(-2), w: 0.8)
  seg(X(-23), Y(12), X(-9), Y(3), w: 0.8)
  // 顺次画 P–P 连接弧（贝塞尔近似旧折线）
  {
    let pts = ()
    for k in range(0, 9) {
      let t = k / 8
      let px = -24 + (-30 + 24) * calc.sin(180deg * t)
      let py = -7 + 22 * t
      pts.push(P(X(px), Y(py)))
    }
    draw.line(..pts, stroke: stroke(paint: ink, thickness: lw(0.9 * s)))
  }
  // CO（下方）；species 1 的 H 位于 CO 之下
  if kind == "1" {
    seg(X(0), Y(4), X(0), Y(12))
    put(X(0), Y(19), [CO])
    seg(X(0), Y(25), X(0), Y(33))
    put(X(0), Y(40), [H])
  } else {
    seg(X(0), Y(4), X(0), Y(15))
    put(X(0), Y(24), [CO])
  }
  // 有机配体（SMILES）
  if kind == "1" or kind == "2" {
    // η²-烯烃 R–CH=CH2
    mol("{R}C=C", X(42), Y(-16), 0.30 * s, fs: 5pt, bw: 1.3pt)
    seg(X(4), Y(-2), X(30), Y(-10), w: 0.7)
  } else if kind == "3" or kind == "4" {
    // 烷基链：Rh–CH2–CH2–R（iso 为支链烷基）
    if iso {
      mol("C(C)C{R}", X(38), Y(-38), 0.34 * s, fs: 5pt, bw: 1.3pt)
    } else {
      mol("CCC{R}", X(38), Y(-40), 0.34 * s, fs: 5pt, bw: 1.3pt)
    }
    seg(X(4), Y(-4), X(12), Y(-14), w: 0.8)
    if kind == "4" {
      seg(X(4), Y(0), X(15), Y(0))
      put(X(24), Y(0), [CO])
      // 4n/4i 有两个 CO（右、下各一）
      seg(X(0), Y(4), X(0), Y(14))
      put(X(0), Y(21), [CO])
    }
  } else if kind == "5" or kind == "6" or kind == "7" {
    // 酰基（kind 5/6）或烷基（kind 7）
    if kind == "5" or kind == "6" {
      if iso {
        mol("O=CC(C)C{R}", X(36), Y(-40), 0.34 * s, fs: 5pt, bw: 1.3pt)
      } else {
        mol("O=CC{R}", X(36), Y(-40), 0.34 * s, fs: 5pt, bw: 1.3pt)
      }
    } else {
      if iso {
        mol("C(C)C{R}", X(38), Y(-38), 0.34 * s, fs: 5pt, bw: 1.3pt)
      } else {
        mol("CCC{R}", X(38), Y(-40), 0.34 * s, fs: 5pt, bw: 1.3pt)
      }
    }
    seg(X(4), Y(-4), X(12), Y(-14), w: 0.8)
    if kind == "6" or kind == "7" {
      // Rh 上两个 H
      seg(X(4), Y(-4), X(14), Y(-6), w: 0.7)
      put(X(21), Y(-7), [H])
      seg(X(4), Y(4), X(14), Y(3), w: 0.7)
      put(X(21), Y(3), [H])
    }
  }
}

// 小分子框（框内画结构 + 名称）：结构全部用 SMILES
#let small-box(x0, y0, x1, y1, name, col, kind) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 6 * u, fill: none,
    stroke: stroke(paint: col, thickness: lw(1.4)))
  let cx = (x0 + x1) / 2
  let cy = y0 + 11
  if kind == "alkane" {
    mol("CCC{R}", cx - 4, cy, 0.24, fs: 5pt, bw: 1.3pt)
  } else if kind == "iso-alkene" {
    mol("C/C=C\\{R}", cx - 4, cy, 0.24, fs: 5pt, bw: 1.3pt)
  } else if kind == "2-alkene" {
    mol("C/C=C/{R}", cx - 4, cy, 0.24, fs: 5pt, bw: 1.3pt)
  } else if kind == "aldehyde" {
    mol("{H}C(=O)CCC{R}", cx, cy + 1, 0.18, fs: 5pt, bw: 1.3pt)
  } else if kind == "isoaldehyde" {
    mol("{H}C(=O)C(C)C{R}", cx, cy + 1, 0.18, fs: 5pt, bw: 1.3pt)
  }
  T((x0 + x1) / 2, y1 - 8, name, size: 7.5pt)
}

// 圆圈字母
#let circ(x, y, letter) = {
  draw.circle(P(x, y), radius: 15 * u, fill: none, stroke: stroke(paint: ink, thickness: lw(1.4)))
  draw.content(P(x, y), text(size: 12pt, style: "italic", weight: "bold", letter), anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  draw.rect(P(0, 0), P(984, 1508), fill: white, stroke: none)

  // ===================================================================
  // (a) 顶部反应总览
  // ===================================================================
  circ(28, 27, "a")
  T(246, 38, [Isomerization], size: 12pt)
  T(545, 38, [Hydroformylation], size: 12pt)

  // 灰色矩形（烯烃底物，位于红/绿块之间）
  draw.rect(P(289, 56), P(432, 145), fill: rgb("#DCDCDA"), stroke: stroke(paint: rgb("#808080"), thickness: lw(1.2)))
  // 红色块（异构化：矩形 + 右侧半圆凸块；先画圆再盖矩形，只露出外侧半圆）
  draw.circle(P(289, 100), radius: 29 * u, fill: rgb("#EC2227"), stroke: stroke(paint: rgb("#7A2A28"), thickness: lw(1.2)))
  draw.rect(P(133, 56), P(289, 145), fill: rgb("#EC2227"), stroke: stroke(paint: rgb("#7A2A28"), thickness: lw(1.2)))
  draw.line(P(289, 56), P(289, 71), stroke: stroke(paint: rgb("#7A2A28"), thickness: lw(1.2)))
  draw.line(P(289, 129), P(289, 145), stroke: stroke(paint: rgb("#7A2A28"), thickness: lw(1.2)))
  // 绿色块（氢甲酰化：矩形 + 左右半圆凸块）
  draw.circle(P(432, 100), radius: 29 * u, fill: rgb("#89C763"), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))
  draw.circle(P(612, 100), radius: 32 * u, fill: rgb("#89C763"), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))
  draw.rect(P(432, 56), P(612, 145), fill: rgb("#89C763"), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))
  draw.line(P(432, 56), P(432, 71), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))
  draw.line(P(432, 129), P(432, 145), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))
  draw.line(P(612, 56), P(612, 68), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))
  draw.line(P(612, 132), P(612, 145), stroke: stroke(paint: rgb("#4E7A2A"), thickness: lw(1.2)))

  // 红块内：n+m=6 与链烯（~CH=CH~ 骨架，两侧括号标 n/m）
  T(205, 72, [n+m=6], size: 9pt)
  mol("{R}C=C{R}", 220, 101, 0.30, fs: 6pt, bw: 1.1pt)
  T(160, 103, text(size: 14pt)[(], size: 14pt)
  T(258, 103, text(size: 14pt)[)], size: 14pt)
  T(266, 103, text(size: 14pt)[(], size: 14pt)
  T(290, 103, text(size: 14pt)[)], size: 14pt)
  T(262, 118, [n], size: 7pt)
  T(294, 118, [m], size: 7pt)
  // 红块内：[Rh] 与可逆双箭头（上 →、下 ←）
  draw.line(P(277, 86), P(322, 86), stroke: stroke(paint: ink, thickness: lw(1.2)))
  draw.line(P(314, 79), P(323, 86), P(314, 93), stroke: stroke(paint: ink, thickness: lw(1.2)))
  draw.line(P(277, 94), P(322, 94), stroke: stroke(paint: ink, thickness: lw(1.2)))
  draw.line(P(285, 87), P(276, 94), P(285, 101), stroke: stroke(paint: ink, thickness: lw(1.2)))
  T(296, 75, [[Rh]], size: 8pt)

  // 灰块内：1-烯烃 CH2=CH-(CH2)7-CH3（SMILES: C=CCCCCCCC；( )_7 为重复单元记号）
  mol("C=CCCCCCCC", 352, 86, 0.10, fs: 6pt, bw: 1.1pt)
  T(374, 94, text(size: 11pt)[(], size: 11pt)
  T(384, 94, text(size: 11pt)[)], size: 11pt)
  T(388, 102, [7], size: 6.5pt)

  // 绿块内：催化剂与产物醛 O=CH-CH2-CH2-(CH2)7-CH3
  T(443, 76, [[Rh]], size: 8pt)
  T(446, 104, [CO/H#sub[2]], size: 7.5pt)
  draw.line(P(466, 91), P(494, 91), stroke: stroke(paint: ink, thickness: lw(1.1)))
  draw.line(P(486, 84), P(495, 91), P(486, 98), stroke: stroke(paint: ink, thickness: lw(1.1)))
  mol("{H}C(=O)CCCCCCCCCC", 545, 88, 0.125, fs: 6pt, bw: 1.1pt)
  T(580, 94, text(size: 10pt)[(], size: 10pt)
  T(590, 94, text(size: 10pt)[)], size: 10pt)
  T(594, 102, [7], size: 6.5pt)

  // 大括号（自 130 至 612，中间下凹指向两段产物）
  draw.line(
    P(130, 158), P(130, 168), P(140, 172), P(400, 172),
    P(412, 186), P(424, 172), P(600, 172), P(612, 168), P(612, 158),
    stroke: stroke(paint: ink, thickness: lw(1.6)),
  )
  T(305, 217, [Isomerizing], size: 10.5pt)
  T(478, 217, [Hydroformylation], size: 10.5pt)

  // ===================================================================
  // (b) 气相组成
  // ===================================================================
  circ(36, 240, "b")
  T(495, 260, [Gas Composition], size: 14pt, weight: "bold")
  // 彩色点线（黄 → 蓝 → 绿），y=303
  for k in range(0, 56) {
    let x = 36 + k * 16
    let col = if x < 205 { yellow } else if x < 240 { (if calc.even(k) { blue } else { yellow }) } else if x < 445 { blue } else if x < 465 { (if calc.even(k) { green } else { blue }) } else { green }
    draw.circle(P(x, 303), radius: 4.6 * u, fill: col, stroke: none)
  }
  // 绿色箭头头部
  draw.line(P(922, 283), P(960, 303), P(922, 325), stroke: stroke(paint: green, thickness: lw(7)))
  T(105, 343, [CO], size: 15pt, weight: "bold")
  T(357, 343, [H#sub[2]], size: 15pt, weight: "bold")
  T(740, 343, [CO/H#sub[2]], size: 15pt, weight: "bold")

  // ===================================================================
  // 微缩循环 1：Isomerization
  // ===================================================================
  // 2-alkene 红框
  small-box(88, 395, 183, 440, [2-alkene], red, "2-alkene")
  species(52, 458, "1", s: 0.62)
  T(20, 480, [1], size: 9pt, weight: "bold")
  T(88, 497, [1-alkene], size: 7pt)
  species(52, 568, "2", s: 0.62)
  T(20, 586, [2], size: 9pt, weight: "bold")
  species(122, 610, "3", s: 0.62, iso: true)
  T(105, 632, [3i], size: 9pt, weight: "bold")
  species(238, 478, "7", s: 0.62, iso: true)
  T(205, 540, [7i], size: 9pt, weight: "bold")
  T(160, 505, [ISO], size: 10pt, weight: "bold")
  // 黑/红箭头
  harp((66, 505), (66, 535), -6, ink, w: 1.2)
  harp((90, 590), (112, 612), 6, ink, w: 1.2)
  harp((82, 445), (112, 430), 6, red, w: 1.3)
  carrow((158, 432), (200, 460), -10, red, w: 1.4)
  harp((240, 505), (232, 545), -10, red, w: 1.3)
  carrow((236, 500), (168, 440), -8, red, w: 1.3)
  harp((160, 580), (224, 535), 8, red, w: 1.3)

  // ===================================================================
  // 微缩循环 2：Isomerization + Hydrogenation
  // ===================================================================
  T(14, 682, [Isomerization], size: 13pt, weight: "bold", anchor: "west")
  small-box(272, 672, 340, 710, [alkane], orange, "alkane")
  small-box(423, 664, 492, 700, [iso-alkene], red, "iso-alkene")
  species(380, 716, "1", s: 0.72)
  T(362, 758, [1], size: 9pt, weight: "bold")
  T(426, 738, [1-alkene], size: 7pt)
  species(380, 834, "2", s: 0.72)
  T(364, 872, [2], size: 9pt, weight: "bold")
  species(455, 868, "3", s: 0.7, iso: true)
  T(445, 903, [3i], size: 9pt, weight: "bold")
  species(548, 745, "7", s: 0.72, iso: true)
  T(534, 788, [7i], size: 9pt, weight: "bold")
  species(225, 758, "7", s: 0.72)
  T(250, 792, [7n], size: 9pt, weight: "bold")
  species(290, 850, "3", s: 0.72)
  T(292, 880, [3n], size: 9pt, weight: "bold")
  T(285, 758, [HYD], size: 10pt, weight: "bold")
  T(492, 758, [ISO], size: 10pt, weight: "bold")
  T(256, 807, [H#sub[2]], size: 8pt)
  // 箭头
  harp((362, 755), (360, 790), -5, ink, w: 1.2)
  harp((398, 860), (426, 868), 6, ink, w: 1.2)
  harp((330, 858), (412, 862), 5, ink, w: 1.2)
  harp((238, 710), (356, 676), 46, orange)
  harp((228, 800), (262, 834), 9, orange)
  harp((262, 690), (272, 694), -6, orange)
  harp((558, 770), (548, 810), -8, red, w: 1.3)
  harp((540, 715), (496, 690), -8, red, w: 1.3)
  harp((418, 688), (426, 670), 6, red, w: 1.3)
  carrow((468, 680), (540, 704), -10, red, w: 1.3)

  // ===================================================================
  // 微缩循环 3：完整循环
  // ===================================================================
  T(155, 940, [Isomerization], size: 13pt, weight: "bold", anchor: "west")
  T(155, 972, [Hydrogenation], size: 13pt, weight: "bold", anchor: "west")

  small-box(505, 950, 608, 995, [n-aldehyde], dgreen, "aldehyde")
  small-box(645, 950, 752, 995, [iso-aldehyde], gray, "isoaldehyde")
  small-box(500, 1118, 568, 1155, [alkane], orange, "alkane")
  small-box(653, 1118, 737, 1155, [iso-alkene], red, "iso-alkene")

  species(380, 1055, "6", s: 1.0)
  T(345, 1090, [6n], size: 9pt, weight: "bold")
  T(455, 1055, [nHYFO], size: 9pt, fill: dgreen, weight: "bold")
  species(855, 1060, "6", s: 1.0, iso: true)
  T(922, 1078, [6i], size: 9pt, weight: "bold")
  T(795, 1015, [isoHYFO], size: 9pt, fill: gray, weight: "bold")
  species(315, 1198, "5", s: 1.0)
  T(296, 1242, [5n], size: 9pt, weight: "bold")
  species(880, 1200, "5", s: 1.0, iso: true)
  T(916, 1235, [5i], size: 9pt, weight: "bold")
  species(450, 1200, "7", s: 1.0)
  T(482, 1226, [7n], size: 9pt, weight: "bold")
  species(800, 1200, "7", s: 1.0, iso: true)
  T(775, 1226, [7i], size: 9pt, weight: "bold")
  species(370, 1305, "4", s: 1.0)
  T(355, 1332, [4n], size: 9pt, weight: "bold")
  species(850, 1310, "4", s: 1.0, iso: true)
  T(905, 1335, [4i], size: 9pt, weight: "bold")
  species(500, 1315, "3", s: 1.0)
  T(538, 1345, [3n], size: 9pt, weight: "bold")
  species(655, 1315, "3", s: 1.0, iso: true)
  T(678, 1340, [3i], size: 9pt, weight: "bold")
  species(635, 1150, "1", s: 1.0)
  T(615, 1192, [1], size: 9pt, weight: "bold")
  T(690, 1180, [1-alkene], size: 7pt)
  species(635, 1265, "2", s: 1.0)
  T(618, 1325, [2], size: 9pt, weight: "bold")
  T(372, 1202, [HYD], size: 10pt, weight: "bold")
  T(735, 1205, [ISO], size: 10pt, weight: "bold")
  T(310, 1135, [H#sub[2]], size: 8pt)
  T(410, 1248, [H#sub[2]], size: 8pt)
  T(935, 1128, [H#sub[2]], size: 8pt)

  // 箭头：绿色（n）、灰色（iso）、橙色（HYD）、红色（ISO）、黑色（中心）
  harp((392, 1040), (500, 995), 14, green)
  harp((300, 1100), (312, 1160), 10, green)
  harp((300, 1240), (350, 1290), 12, green)
  harp((380, 1320), (470, 1325), 8, green)
  T(420, 1345, [CO], size: 8pt)
  harp((850, 1100), (872, 1160), -10, gray)
  harp((790, 1310), (750, 1260), 8, gray)
  harp((800, 1330), (700, 1335), 8, gray)
  T(800, 1345, [CO], size: 8pt)
  // 橙色 HYD：7n ↔ 1 与 alkane
  harp((450, 1170), (600, 1100), 50, orange)
  harp((450, 1240), (470, 1285), 10, orange)
  T(420, 1260, [H#sub[2]], size: 8pt)
  harp((436, 1130), (484, 1118), 8, orange)
  // 红色 ISO：3i ↔ 7i ↔ iso-alkene
  harp((658, 1280), (650, 1240), -8, red)
  harp((770, 1225), (730, 1160), 12, red)
  harp((780, 1160), (700, 1120), -10, red)
  harp((740, 1120), (740, 1150), 6, red)
  // 黑色中心
  harp((630, 1190), (630, 1230), 5, ink)
  harp((640, 1290), (650, 1300), 6, ink)

  // ===================================================================
  // 底部标题与 Complexity 点线箭头
  // ===================================================================
  T(155, 1334, [Isomerization], size: 13pt, weight: "bold", anchor: "west")
  T(155, 1366, [Hydrogenation], size: 13pt, weight: "bold", anchor: "west")
  T(155, 1398, [Hydroformylation], size: 13pt, weight: "bold", anchor: "west")

  for k in range(0, 58) {
    draw.circle(P(14 + k * 16, 1455), radius: 4.8 * u, fill: ink, stroke: none)
  }
  draw.line(P(925, 1438), P(955, 1455), P(925, 1472), stroke: stroke(paint: ink, thickness: lw(5)))
  T(495, 1484, [Complexity], size: 14pt, weight: "bold")
})
