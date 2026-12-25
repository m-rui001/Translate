// =====================================================================
// 图 10.2 —— 离散时间 ADRC/ESO 的控制律实现与 C 代码对应关系
// 原图：figures/fig10.2.png（1397×630）
// 结构：r → k1 → 求和 → 1/b0 → 饱和 → u_lim → ESO（b_ESO、z⁻¹、L、A_ESO）
//       右侧代码给出 u_lim 与 ESO 状态更新；橙色虚线把符号对应到代码。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1397
#let kit = kit(1397, 630, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 630 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let light = rgb("#ece4c9")
#let dark = rgb("#c9c0ac")
#let frame = rgb("#3d3a30")
#let orange = rgb("#e67e22")
#let fn = 0.8pt

// 数学标签（大号）
#let mt(x, y, body, size: 7pt) = txt(x, y, body, size: size)

#context canvas({
  draw.rect(P(0, 0), P(W, 630), fill: white, stroke: none)

  // ---------------- 背景分区 ----------------
  rect(64, 120, 492, 598, fill: light, stroke: st(frame, 0.6pt), radius: 6pt)
  rect(496, 290, 1125, 598, fill: dark, stroke: st(frame, 0.6pt), radius: 6pt)
  txt(82, 580, [ADRC], size: 7.2pt, anchor: "west", weight: "bold")
  txt(1035, 580, [ESO], size: 7.2pt, anchor: "west", weight: "bold")

  // ---------------- 控制律主链路 ----------------
  txt(32, 166, [$r$], size: 7pt)
  arr((14, 190), (104, 190), scale: 0.45)
  // k1 增益块
  rect(104, 148, 212, 230, fill: white, stroke: st(ink, fn))
  mt(158, 190, [$k_1$], size: 7pt)
  arr((212, 190), (267, 190), scale: 0.45)
  // 求和点
  circle(283, 190, 16, fill: white, stroke: st(ink, fn))
  txt(276, 185, [+], size: 6pt)
  txt(298, 214, [$-$], size: 8pt)
  // 1/b0 增益块
  arr((299, 190), (347, 190), scale: 0.45)
  rect(347, 147, 451, 230, fill: white, stroke: st(ink, fn))
  draw.line(P(371, 190), P(427, 190), stroke: st(ink, 0.7pt))
  mt(399, 170, [$1$], size: 7pt)
  mt(399, 211, [$b_0$], size: 7pt)
  // u
  arr((451, 190), (560, 190), scale: 0.45)
  txt(520, 166, [$u$], size: 7pt, fill: rgb("#555555"))
  // 饱和块（含 S 曲线）
  rect(560, 145, 640, 232, fill: white, stroke: st(ink, fn))
  draw.line(P(573, 158), P(573, 220), stroke: st(ink, 0.5pt))
  draw.line(P(568, 190), P(632, 190), stroke: st(ink, 0.5pt))
  draw.catmull(
    P(570, 214), P(588, 214), P(600, 166), P(612, 166),
    P(624, 166), P(630, 166), P(630, 166),
    stroke: st(ink, 1.1pt),
  )
  draw.catmull(
    P(596, 214), P(608, 214), P(606, 166), P(620, 166),
    stroke: st(ink, 1.1pt),
  )
  txt(600, 113, [$u_max$], size: 6pt, fill: rgb("#666666"))
  txt(600, 130, [$u_min$], size: 6pt, fill: rgb("#666666"))
  // u_lim 与分支
  arr((640, 190), (688, 190), scale: 0.45)
  draw.circle(P(660, 190), radius: 3.5 * u, fill: ink, stroke: none)
  txt(682, 166, [$u_lim$], size: 7pt)
  draw.line(P(660, 190), P(660, 262), P(578, 262), P(578, 304), stroke: st(ink, fn))
  arr((578, 304), (578, 322), scale: 0.4)

  // ---------------- ESO 内部 ----------------
  // b_ESO 向量块
  rect(518, 318, 618, 410, fill: white, stroke: st(ink, fn))
  draw.line(P(530, 364), P(606, 364), stroke: st(ink, 0.6pt))
  txt(567, 342, [$b_("ESO,1")$], size: 5.6pt)
  txt(567, 388, [$b_("ESO,2")$], size: 5.6pt)
  // 求和点 2
  arr((618, 366), (680, 366), scale: 0.45)
  circle(696, 366, 16, fill: white, stroke: st(ink, fn))
  txt(689, 360, [+], size: 6pt)
  txt(711, 392, [$-$], size: 8pt)
  // 单位延迟 z^-1
  arr((712, 366), (765, 366), scale: 0.45)
  rect(765, 336, 864, 402, fill: white, stroke: st(ink, fn))
  mt(814, 370, [$z^(-1)$], size: 7pt)
  // 求和点 3
  arr((864, 366), (914, 366), scale: 0.45)
  circle(930, 366, 16, fill: white, stroke: st(ink, fn))
  txt(923, 360, [+], size: 6pt)
  txt(943, 392, [$-$], size: 8pt)
  // 输出增益 L = (l1 l2)^T
  rect(1000, 320, 1110, 412, fill: white, stroke: st(ink, fn))
  draw.line(P(1004, 366), P(1106, 366), stroke: st(ink, 0.6pt))
  txt(1055, 345, [$l_1$], size: 6.4pt)
  txt(1055, 390, [$l_2$], size: 6.4pt)
  arr((1000, 366), (946, 366), scale: 0.45)
  // 测量 y 输入到 L
  txt(1068, 254, [$y$], size: 7pt)
  arr((1050, 260), (1050, 320), scale: 0.45)
  // A_ESO 矩阵块
  rect(722, 432, 922, 522, fill: white, stroke: st(ink, fn))
  txt(737, 452, [$A_("ESO,11")$], size: 5.4pt, anchor: "west")
  txt(826, 452, [$A_("ESO,12")$], size: 5.4pt, anchor: "west")
  txt(737, 502, [$A_("ESO,21")$], size: 5.4pt, anchor: "west")
  txt(826, 502, [$A_("ESO,22")$], size: 5.4pt, anchor: "west")
  // 求和点 3 输出 → A_ESO 右端（箭头向左）
  draw.line(P(930, 382), P(930, 476), P(922, 476), stroke: st(ink, fn))
  arr((932, 476), (922, 476), scale: 0.4)
  // A_ESO 左端 → 求和点 2 下方（箭头向上）
  draw.line(P(722, 476), P(696, 476), P(696, 382), stroke: st(ink, fn))
  arr((696, 396), (696, 382), scale: 0.4)
  // (k1 1) 行向量块，来自 x_hat 反馈
  rect(345, 500, 452, 580, fill: white, stroke: st(ink, fn))
  txt(383, 540, [$k_1$], size: 7pt)
  txt(420, 540, [$1$], size: 7pt)
  // 从 ESO 输出到 (k1 1)
  draw.line(P(930, 476), P(930, 560), P(452, 560), stroke: st(ink, fn))
  arr((468, 560), (452, 560), scale: 0.45)
  // (k1 1) → 求和点（向上，负反馈）
  draw.line(P(345, 540), P(283, 540), P(283, 206), stroke: st(ink, fn))
  arr((283, 222), (283, 206), scale: 0.45)
  txt(400, 545, [], size: 5pt)

  // ---------------- 右侧 C 代码 ----------------
  let code = (
    [u_lim = max(min(u, u_max), u_min);],
    [x1 = A_ESO11*f1 + A_ESO12*f2 + b_ESO1*u_lim;],
    [x2 = A_ESO21*f2 + A_ESO22*f2 + b_ESO2*u_lim;],
  )
  for (i, line) in code.enumerate() {
    draw.content(P(730, 30 + i * 44), text(font: ("DejaVu Sans Mono",), size: 4.6pt, line), anchor: "west")
  }

  // ---------------- 橙色符号标签与虚线对应 ----------------
  txt(694, 322, [$x_1$], size: 6.4pt, fill: orange)
  txt(694, 350, [$x_2$], size: 6.4pt, fill: orange)
  txt(978, 488, [$f_1$], size: 6.4pt, fill: orange)
  txt(978, 516, [$f_2$], size: 6.4pt, fill: orange)
  // 饱和上下限 → 代码 max/min 的示意虚线
  draw.catmull(P(662, 148), P(680, 80), P(700, 20), P(718, 20), stroke: st(orange, 1.3pt, dash: "dashed"))
  draw.catmull(P(718, 20), P(740, 20), P(720, 80), P(676, 142), stroke: st(orange, 1.3pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange))
  // x1/x2 → 第二行代码
  draw.catmull(P(700, 316), P(710, 250), P(726, 170), P(742, 128), stroke: st(orange, 1.3pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange))
  // f1/f2 → 第三行代码（右侧大回环）
  draw.catmull(
    P(1002, 482), P(1200, 500), P(1350, 420), P(1362, 250),
    P(1372, 90), P(1300, 12), P(1120, 10),
    stroke: st(orange, 1.3pt, dash: "dashed"),
  )
  draw.catmull(
    P(1120, 10), P(960, 8), P(830, 60), P(744, 112),
    stroke: st(orange, 1.3pt, dash: "dashed"), mark: (end: "stealth", scale: 0.45, fill: orange),
  )
})
