// =====================================================================
// 图 3.62 —— Rh 催化烯胺氢甲酰化机理与动力学曲线
// 有机骨架（acac 螯合、COD、烯胺/胺及配合物 1–3）按原图逐键重绘。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_62.png（1061×845 px）
//
// 画面分三部分：
//   (a) 左侧催化循环：Rh(acac) 前体经 CO/H₂ 活化为双羰基/单羰基配合物，
//       再与烯胺配位（1）、插入（2）、H₂ 氧化加成（3）、还原消除（4）
//       得到胺产品并再生单羰基活性物种。
//   (b) 右上：不同温度（100/125/140 °C）下 1-decene 与 n-amine 的
//       实验点（Exp）与模型曲线（Mod）随时间的浓度变化。
//   (c) 右下：不同 CO:H₂（1:2 与 1:1）条件下的同样对比。
//
// 绘制约定：坐标直接沿用原图像素值（左上角为原点，y 向下），
// 由 P(x, y) 统一换算到画布（单位 cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let u = W / 1061
#set page(width: W * 1cm, height: 845 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink  = rgb("#000000")
#let c-cyan = rgb("#0EAEE5") // 动力学曲线：n-amine 的青蓝色
#let c-gray = rgb("#6D6E70") // 动力学曲线：1-decene 的深灰色

#let ln-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let thin-stroke = stroke(paint: c-ink, thickness: 0.65pt)

// 直线段
#let ln(x1, y1, x2, y2, st: ln-stroke) = draw.line(P(x1, y1), P(x2, y2), stroke: st)

// 原子/文字标签
#let at(x, y, body, size: 8.5pt, weight: "regular") = draw.content(
  P(x, y),
  text(size: size, weight: weight, body),
  anchor: "center",
)

// 箭头头部
#let head(tip, ctrl, size: 7.5, st: ln-stroke) = {
  let dx = tip.at(0) - ctrl.at(0)
  let dy = tip.at(1) - ctrl.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let bx = tip.at(0) - ux * size
  let by = tip.at(1) - uy * size
  let px = -uy * size * 0.42
  let py = ux * size * 0.42
  draw.line(P(bx + px, by + py), P(tip.at(0), tip.at(1)), P(bx - px, by - py), stroke: st)
}

// 直线箭头
#let sarr(p0, p3, st: ln-stroke, size: 7.5) = {
  draw.line(P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), stroke: st)
  head(p3, p0, size: size, st: st)
}

// 二次贝塞尔曲线箭头
#let barr(p0, c, p3, st: ln-stroke, size: 7.5) = {
  draw.bezier(P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), P(c.at(0), c.at(1)), stroke: st)
  head(p3, c, size: size, st: st)
}

// 双向竖直平衡箭头（两条平行线，两端分别带箭头）
#let eq-arrow(x, y0, y1, gap: 5, size: 7) = {
  ln(x - gap, y0, x - gap, y1)
  head((x - gap, y0), (x - gap, y0 + 4), size: size)
  ln(x + gap, y0, x + gap, y1)
  head((x + gap, y1), (x + gap, y1 - 4), size: size)
}

// 双键（两条平行线）
#let dbl(x1, y1, x2, y2, gap: 2.0) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / l * gap
  let ny = dx / l * gap
  ln(x1 + nx, y1 + ny, x2 + nx, y2 + ny, st: thin-stroke)
  ln(x1 - nx, y1 - ny, x2 - nx, y2 - ny, st: thin-stroke)
}

// 双齿膦配体 P∩P（位于 Rh 左侧）
#let pnp(cx, cy, r: 16) = {
  draw.bezier(
    P(cx - 12, cy - 10),
    P(cx - 12, cy + 10),
    P(cx - r - 10, cy),
    stroke: ln-stroke,
  )
  ln(cx - 17, cy - 12, cx - 5, cy - 4, st: thin-stroke)
  ln(cx - 17, cy + 12, cx - 5, cy + 4, st: thin-stroke)
  at(cx - 21, cy - 12, [P], size: 8pt)
  at(cx - 21, cy + 12, [P], size: 8pt)
}

// 苯环（正六边形 + 三条内双键）
#let benzene(cx, cy, r: 15) = {
  let pts = range(6).map(i => {
    let a = 90deg + i * 60deg
    P(cx + r * calc.cos(a), cy - r * calc.sin(a))
  })
  draw.line(..pts, close: true, stroke: ln-stroke)
  // 三条交替内双键
  for i in (0, 2, 4) {
    let a1 = 90deg + (i + 0.18) * 60deg
    let a2 = 90deg + (i + 0.82) * 60deg
    draw.line(
      P(cx + r * 0.72 * calc.cos(a1), cy - r * 0.72 * calc.sin(a1)),
      P(cx + r * 0.72 * calc.cos(a2), cy - r * 0.72 * calc.sin(a2)),
      stroke: thin-stroke,
    )
  }
}

// 烯胺骨架 R₂N(R₃)–CH=CH–R₁（用于底物与配合物 1、2）
//   以 N 为中心 (nx, ny)，链向右下/右上延伸
#let enamine-skel(nx, ny, r1x: 70, r1y: 12) = {
  // N 上的两个取代基 R2（左上）与 R3（右上）
  ln(nx - 4, ny - 4, nx - 17, ny - 12, st: thin-stroke)
  at(nx - 25, ny - 15, [R#sub[2]], size: 7.5pt)
  ln(nx + 4, ny - 4, nx + 16, ny - 13, st: thin-stroke)
  at(nx + 25, ny - 16, [R#sub[3]], size: 7.5pt)
  at(nx, ny, [N], size: 8pt)
  // N–CH（向下）
  ln(nx - 2, ny + 5, nx - 8, ny + 20, st: thin-stroke)
  // CH=CH 双键
  dbl(nx - 8, ny + 20, nx + 10, ny + 14)
  // 烯烃 H（左）与末端 R1（右）
  ln(nx - 8, ny + 20, nx - 18, ny + 29, st: thin-stroke)
  at(nx - 22, ny + 32, [H], size: 7.5pt)
  ln(nx + 10, ny + 14, nx + 22, ny + 24, st: thin-stroke)
  at(nx + 28, ny + 28, [R#sub[1]], size: 7.5pt)
}

// ---------------------------------------------------------------------
// 动力学散点与曲线辅助
// ---------------------------------------------------------------------
// 圆形数据点：filled=true 实心；half=true 线圈 + 水平直径线
#let pt-circle(x, y, col, filled: true, half: false) = {
  draw.circle(P(x, y), radius: 3.2 * u, fill: if filled { col } else { white }, stroke: stroke(paint: col, thickness: 0.8pt))
  if half {
    draw.line(
      P(x - 3.2, y),
      P(x + 3.2, y),
      stroke: stroke(paint: col, thickness: 0.8pt),
    )
  }
}

// 五角星数据点：filled=true 实心青蓝星，否则空心青蓝星
#let pt-star(x, y, col, filled: true, r: 4.4) = {
  let pts = range(10).map(i => {
    let ang = -90deg + i * 36deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    P(x + rr * calc.cos(ang), y + rr * calc.sin(ang))
  })
  draw.line(
    ..pts,
    close: true,
    fill: if filled { col } else { white },
    stroke: stroke(paint: col, thickness: 0.75pt),
  )
}

// 依据函数 f(t) 取样并绘制平滑折线（用于模型曲线）
//   `style` 为 stroke 对象
#let model-curve(f, xp, yp, st, tmax: 180, steps: 90) = {
  let pts = range(steps + 1).map(i => {
    let t = tmax * i / steps
    P(xp(t), yp(f(t)))
  })
  draw.line(..pts, stroke: st)
}

// 散点：在 t 列表处，按 f(t)+delta 绘制该组的实验点
#let scatter(ts, deltas, f, xp, yp, marker) = {
  for i in range(ts.len()) {
    let t = ts.at(i)
    marker(xp(t), yp(f(t) + deltas.at(i)))
  }
}

// =====================================================================
// 绘图主体
// =====================================================================
#context canvas({
  // 白色背景，固定画布范围
  draw.rect(P(0, 0), P(1061, 845), fill: white, stroke: none)

  // ===================================================================
  // (a) 催化循环（按原图结构逐键重绘：乙酰丙酮 O,O-螯合、COD η⁴-配位、
  //     烯胺/胺骨架 R²(R³)N–CH=CH–CH₂–R¹ / R²(R³)N–CH₂–CH₂–CH₂–R¹）
  // ===================================================================
  draw.circle(P(18, 25), radius: 14 * u, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  at(18, 26, text(size: 11pt, style: "italic", weight: "bold", [a]))

  // 双键（两条平行短线，沿法向偏移 gap px）
  let db(x1, y1, x2, y2, gap: 2.2) = {
    let dx = x2 - x1
    let dy = y2 - y1
    let l = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / l * gap
    let ny = dx / l * gap
    ln(x1 + nx, y1 + ny, x2 + nx, y2 + ny, st: thin-stroke)
    ln(x1 - nx, y1 - ny, x2 - nx, y2 - ny, st: thin-stroke)
  }
  // P–P 螯合弧线（两 P 之间向右/左鼓出的弧）
  let p-arc(px, p1y, p2y, cx, cy) = {
    draw.bezier(P(px, p1y), P(px, p2y), P(cx, cy), stroke: ln-stroke)
  }
  // 乙酰丙酮螯合骨架：Rh 位于 (rx, ry)；labels=true 时标出两个 H₃C
  let acac(rx, ry, labels: false) = {
    // 骨架相对 Rh 的坐标
    let q(dx, dy) = (rx + dx, ry + dy)
    let (c1x, c1y) = q(-50, -15)
    let (c2x, c2y) = q(-64, 0)
    let (c3x, c3y) = q(-50, 15)
    let (o1x, o1y) = q(-24, -14)
    let (o2x, o2y) = q(-24, 16)
    ln(..q(-60, -34), c1x, c1y)
    ln(..q(-60, 34), c3x, c3y)
    db(c1x, c1y, c2x, c2y)
    ln(c2x, c2y, c3x, c3y)
    db(..q(-43, -15), ..q(-28, -14))
    db(..q(-43, 15), ..q(-28, 16))
    at(o1x, o1y, [O], size: 9pt)
    at(o2x, o2y, [O], size: 9pt)
    ln(..q(-17, -9), ..q(-7, -4), st: thin-stroke)
    ln(..q(-17, 10), ..q(-7, 4), st: thin-stroke)
    if labels {
      at(..q(-63, -42), [H#sub[3]C], size: 9pt)
      at(..q(-65, 36), [H#sub[3]C], size: 9pt)
    }
  }

  // ---------------- 顶左：Rh(acac)(COD) 前体 ----------------
  acac(141, 68, labels: true)
  at(141, 68, [Rh], size: 9.5pt)
  // COD（η⁴-1,5-环辛二烯，两个错位的平行四边形，左侧双键）
  // 上半
  ln(168, 44, 183, 50)
  ln(183, 50, 183, 72)
  ln(183, 72, 168, 64)
  ln(168, 64, 168, 44)
  ln(172, 50, 172, 60, st: thin-stroke)
  // 连接两个烯烃片段的 C–C 单键
  ln(183, 72, 168, 78)
  // 下半
  ln(168, 78, 183, 82)
  ln(183, 82, 183, 94)
  ln(183, 94, 168, 100)
  ln(168, 100, 168, 78)
  ln(172, 84, 172, 94, st: thin-stroke)
  // Rh–COD 配位键
  ln(150, 65, 166, 57, st: thin-stroke)
  ln(150, 76, 166, 85, st: thin-stroke)
  // 配体交换箭头与试剂文字
  barr((188, 54), (232, 48), (268, 52))
  barr((212, 70), (243, 64), (252, 43), size: 6.5)
  at(232, 36, [COD], size: 8.5pt)
  at(200, 96, [Sulfo-], size: 8.5pt)
  at(207, 110, [Xantphos], size: 8.5pt)

  // ---------------- 顶中：Rh(P∩P)(acac) 配合物 ----------------
  acac(360, 68)
  at(360, 68, [Rh], size: 9.5pt)
  at(377, 48, [P], size: 8pt)
  at(377, 82, [P], size: 8pt)
  ln(371, 61, 374, 55, st: thin-stroke)
  ln(371, 74, 374, 77, st: thin-stroke)
  p-arc(387, 51, 79, 402, 65)

  // ---------------- 活化：CO/H₂ 加入、acac-H 脱除 ----------------
  at(281, 124, [CO/H#sub[2]], size: 8pt)
  at(275, 150, [acac-H], size: 8pt)
  ln(335, 102, 335, 184)
  head((335, 191), (335, 176), size: 7.5)
  draw.bezier(P(322, 128), P(322, 160), P(340, 142), stroke: ln-stroke)
  head((321, 162), (334, 156), size: 6.5)

  // ---------------- 双羰基配合物 (P∩P)Rh(H)(CO)₂ ----------------
  at(331, 236, [Rh], size: 9.5pt)
  at(335, 208, [H], size: 8pt)
  at(312, 223, [P], size: 8pt)
  at(312, 251, [P], size: 8pt)
  ln(335, 217, 335, 226, st: thin-stroke)
  ln(317, 230, 324, 233, st: thin-stroke)
  ln(317, 244, 324, 240, st: thin-stroke)
  p-arc(305, 227, 252, 291, 239)
  at(372, 238, [CO], size: 8pt)
  ln(341, 236, 361, 238, st: thin-stroke)
  at(334, 266, [CO], size: 8pt)
  ln(332, 245, 333, 257, st: thin-stroke)
  at(484, 232, [dicarbonyl complex], size: 9pt)

  // 双羰基 ⇄ 单羰基平衡（可逆 CO 解离）
  ln(333, 357, 333, 290)
  head((333, 281), (333, 297), size: 7)
  ln(338, 285, 338, 356)
  head((338, 363), (338, 348), size: 7)
  draw.bezier(P(326, 300), P(297, 323), P(300, 298), stroke: ln-stroke)
  head((292, 326), (308, 314), size: 6.5)
  at(280, 326, [CO], size: 8pt)

  // ---------------- 单羰基配合物 (P∩P)Rh(H)(CO)（0） ----------------
  at(340, 407, [Rh], size: 9.5pt)
  at(340, 375, [H], size: 8pt)
  at(317, 391, [P], size: 8pt)
  at(318, 418, [P], size: 8pt)
  ln(340, 384, 340, 397, st: thin-stroke)
  ln(322, 397, 331, 402, st: thin-stroke)
  ln(322, 412, 331, 409, st: thin-stroke)
  p-arc(310, 396, 421, 297, 408)
  at(340, 434, [CO], size: 8pt)
  ln(340, 415, 340, 425, st: thin-stroke)
  at(239, 361, [monocarbonyl], size: 9pt)
  at(239, 379, [complex], size: 9pt)
  at(302, 463, text(size: 9pt, weight: "bold", [0]))

  // ---------------- 烯胺底物 R²(R³)N–CH=CH–CH₂–R¹ ----------------
  at(474, 341, [enamine], size: 9pt)
  at(469, 379, [N], size: 8.5pt)
  at(447, 365, [R#sub[2]], size: 7.5pt)
  at(490, 364, [R#sub[3]], size: 7.5pt)
  ln(462, 372, 452, 368, st: thin-stroke)
  ln(476, 372, 484, 367, st: thin-stroke)
  ln(468, 386, 468, 394, st: thin-stroke)
  at(461, 403, [H], size: 7.5pt)
  ln(465, 400, 467, 397, st: thin-stroke)
  db(468, 396, 485, 400)
  ln(485, 400, 502, 393, st: thin-stroke)
  ln(502, 393, 508, 396, st: thin-stroke)
  at(514, 397, [R#sub[1]], size: 7.5pt)

  // ---------------- 胺产品 R²(R³)N–CH₂–CH₂–CH₂–R¹ ----------------
  at(78, 407, [amine], size: 9pt)
  at(95, 430, [N], size: 8.5pt)
  at(68, 418, [R#sub[2]], size: 7.5pt)
  at(116, 418, [R#sub[3]], size: 7.5pt)
  ln(88, 424, 80, 421, st: thin-stroke)
  ln(102, 424, 110, 421, st: thin-stroke)
  ln(94, 437, 94, 443, st: thin-stroke)
  at(79, 454, [H], size: 7.5pt)
  ln(84, 452, 91, 448, st: thin-stroke)
  ln(95, 446, 104, 452, st: thin-stroke)
  ln(104, 452, 116, 446, st: thin-stroke)
  ln(116, 446, 123, 449, st: thin-stroke)
  at(130, 450, [R#sub[1]], size: 7.5pt)

  // ---------------- 配合物 1：(P∩P)Rh(H)(CO)(η²-烯胺) ----------------
  at(461, 567, text(size: 9pt, weight: "bold", [1]))
  at(536, 550, [N], size: 8.5pt)
  at(511, 534, [R#sub[2]], size: 7.5pt)
  at(560, 534, [R#sub[3]], size: 7.5pt)
  ln(529, 543, 519, 539, st: thin-stroke)
  ln(543, 543, 552, 538, st: thin-stroke)
  ln(535, 559, 534, 564, st: thin-stroke)
  db(535, 566, 546, 571)
  ln(546, 571, 556, 570, st: thin-stroke)
  ln(556, 570, 564, 577, st: thin-stroke)
  at(571, 580, [R#sub[1]], size: 7.5pt)
  at(519, 581, [Rh], size: 9.5pt)
  at(495, 572, [H], size: 8pt)
  ln(501, 575, 511, 579, st: thin-stroke)
  at(552, 591, [CO], size: 8pt)
  ln(530, 585, 542, 588, st: thin-stroke)
  ln(533, 571, 526, 577, st: thin-stroke)
  at(492, 596, [P], size: 8pt)
  at(526, 610, [P], size: 8pt)
  ln(506, 591, 499, 594, st: thin-stroke)
  ln(525, 590, 526, 598, st: thin-stroke)
  draw.bezier(P(491, 609), P(519, 615), P(494, 625), stroke: ln-stroke)

  // ---------------- 配合物 2：(P∩P)Rh(CO)(烷基-胺) ----------------
  at(334, 706, text(size: 9pt, weight: "bold", [2]))
  at(319, 741, [N], size: 8.5pt)
  at(294, 723, [R#sub[2]], size: 7.5pt)
  at(346, 723, [R#sub[3]], size: 7.5pt)
  ln(313, 734, 303, 729, st: thin-stroke)
  ln(326, 734, 336, 729, st: thin-stroke)
  ln(322, 752, 325, 758, st: thin-stroke)
  ln(325, 759, 337, 756, st: thin-stroke)
  ln(337, 756, 349, 751, st: thin-stroke)
  ln(349, 751, 356, 754, st: thin-stroke)
  at(360, 755, [R#sub[1]], size: 7.5pt)
  at(338, 780, [Rh], size: 9.5pt)
  ln(337, 763, 337, 771, st: thin-stroke)
  at(363, 787, [CO], size: 8pt)
  ln(347, 783, 355, 785, st: thin-stroke)
  at(321, 797, [P], size: 8pt)
  at(343, 805, [P], size: 8pt)
  ln(331, 790, 327, 794, st: thin-stroke)
  ln(340, 790, 341, 798, st: thin-stroke)
  draw.bezier(P(314, 805), P(340, 815), P(316, 824), stroke: ln-stroke)

  // ---------------- 配合物 3：(P∩P)Rh(H)₂(CO)(N-烷基) ----------------
  at(237, 574, text(size: 9pt, weight: "bold", [3]))
  at(99, 579, [N], size: 8.5pt)
  at(83, 551, [R#sub[3]], size: 7.5pt)
  at(82, 597, [R#sub[2]], size: 7.5pt)
  ln(95, 565, 89, 556, st: thin-stroke)
  ln(92, 586, 87, 592, st: thin-stroke)
  ln(108, 577, 121, 577, st: thin-stroke)
  ln(121, 577, 135, 558, st: thin-stroke)
  ln(135, 558, 133, 549, st: thin-stroke)
  at(129, 543, [R#sub[1]], size: 7.5pt)
  ln(141, 560, 149, 570, st: thin-stroke)
  at(155, 578, [Rh], size: 9.5pt)
  at(156, 538, [H], size: 8pt)
  ln(156, 562, 156, 546, st: thin-stroke)
  at(172, 545, [H], size: 8pt)
  ln(163, 567, 169, 552, st: thin-stroke)
  at(191, 588, [CO], size: 8pt)
  ln(168, 581, 181, 585, st: thin-stroke)
  at(137, 598, [P], size: 8pt)
  at(156, 608, [P], size: 8pt)
  ln(147, 586, 141, 593, st: thin-stroke)
  ln(157, 588, 156, 599, st: thin-stroke)
  draw.bezier(P(134, 603), P(158, 620), P(134, 625), stroke: ln-stroke)

  // ---------------- 催化循环主箭头 ----------------
  // (1) 配位（可逆双弧线）＋烯胺进出小弧
  draw.bezier(P(530, 512), P(396, 399), P(480, 442), stroke: ln-stroke)
  head((393, 398), (420, 414), size: 7.5)
  draw.bezier(P(396, 405), P(533, 517), P(482, 450), stroke: ln-stroke)
  head((536, 519), (512, 500), size: 7.5)
  draw.bezier(P(492, 456), P(481, 406), P(507, 432), stroke: ln-stroke)
  head((480, 402), (488, 416), size: 6.5)
  at(430, 492, [(1) coordination], size: 9pt)
  // (2) 插入
  draw.bezier(P(525, 632), P(406, 782), P(512, 750), stroke: ln-stroke)
  head((402, 784), (430, 774), size: 7.5)
  at(440, 660, [(2) insertion], size: 9pt)
  // (3) 氧化加成（H₂ 并入主弧）
  draw.bezier(P(275, 775), P(166, 641), P(205, 715), stroke: ln-stroke)
  head((163, 636), (184, 660), size: 7.5)
  draw.bezier(P(185, 750), P(192, 705), P(179, 728), stroke: ln-stroke)
  head((194, 699), (186, 714), size: 6.5)
  at(180, 768, [H#sub[2]], size: 8pt)
  at(248, 658, [(3) oxidative], size: 9pt)
  at(238, 680, [addition of H#sub[2]], size: 9pt)
  // (4) 还原消除：指向单羰基配合物 0 与胺产品
  draw.bezier(P(140, 545), P(273, 399), P(162, 455), stroke: ln-stroke)
  head((277, 398), (250, 413), size: 7.5)
  draw.bezier(P(158, 515), P(148, 465), P(149, 498), stroke: ln-stroke)
  head((147, 459), (149, 478), size: 6.5)
  at(240, 492, [(4) reductive], size: 9pt)
  at(241, 511, [elimination], size: 9pt)

  // ===================================================================
  // (b) 上方动力学曲线图（不同温度）
  // ===================================================================
  // 子图编号 (b)
  draw.circle(P(650, 110), radius: 14 * u, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  at(650, 111, text(size: 11pt, style: "italic", weight: "bold", [b]))

  // 坐标框：x: 708–960（0–180 min），y: 178–389（0.0–0.6 mol L⁻¹）
  let bx0 = 708
  let bx1 = 960
  let by0 = 178
  let by1 = 389
  let xpb(t) = bx0 + t / 180 * (bx1 - bx0)
  let ypb(v) = by1 - v / 0.6 * (by1 - by0)

  draw.rect(P(bx0, by0), P(bx1, by1), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  // 纵轴刻度 0.0–0.6（间隔 0.1）
  for i in range(0, 7) {
    let v = i / 10
    let yy = ypb(v)
    ln(bx0, yy, bx0 + 5, yy, st: thin-stroke)
    ln(bx1, yy, bx1 - 5, yy, st: thin-stroke)
    if i == 0 {
      at(bx0 - 20, yy, [0.0], size: 8pt)
    } else {
      at(bx0 - 20, yy, [#v], size: 8pt)
    }
  }
  // 横轴刻度 0、60、120、180
  for tv in (0, 60, 120, 180) {
    let xx = xpb(tv)
    ln(xx, by1, xx, by1 - 5, st: thin-stroke)
    ln(xx, by0, xx, by0 + 5, st: thin-stroke)
    at(xx, by1 + 15, [#tv], size: 8pt)
  }
  // 坐标轴标题
  draw.content(
    P(660, (by0 + by1) / 2),
    text(size: 9.5pt, rotate(-90deg, reflow: true, [Concentration / mol L#super[−1]])),
    anchor: "center",
  )
  at((bx0 + bx1) / 2, by1 + 38, [Time / min], size: 9.5pt)

  // 模型曲线函数（单调衰减 / 单调上升）
  let dec1(t) = 0.50 * calc.exp(-0.050 * t)   // 125 °C 1-decene
  let inc1(t) = 0.445 * (1 - calc.exp(-0.045 * t)) // 125 °C n-amine
  let dec2(t) = 0.50 * calc.exp(-0.0072 * t)  // 100 °C 1-decene
  let inc2(t) = 0.32 * (1 - calc.exp(-0.009 * t))  // 100 °C n-amine
  let dec3(t) = 0.50 * calc.exp(-0.055 * t)   // 140 °C 1-decene
  let inc3(t) = 0.462 * (1 - calc.exp(-0.090 * t)) // 140 °C n-amine

  let dotted(col) = stroke(paint: col, thickness: 0.9pt, dash: (1.6pt, 2.8pt))
  let dashed(col) = stroke(paint: col, thickness: 0.9pt, dash: (5pt, 3.5pt))
  let solid(col) = stroke(paint: col, thickness: 1.0pt)

  // 先画模型曲线（底部层）
  model-curve(dec2, xpb, ypb, dotted(c-gray), tmax: 180)
  model-curve(inc2, xpb, ypb, dotted(c-cyan), tmax: 180)
  model-curve(dec3, xpb, ypb, dashed(c-gray), tmax: 90)
  model-curve(inc3, xpb, ypb, dashed(c-cyan), tmax: 180)
  model-curve(dec1, xpb, ypb, solid(c-gray), tmax: 120)
  model-curve(inc1, xpb, ypb, solid(c-cyan), tmax: 180)

  // 实验点（按系列绘制；数值在原曲线基础上加小幅抖动以还原实验散点）
  // 100 °C：灰半边圆（1-decene）与青蓝空心星（n-amine）
  scatter((0, 3, 6, 12, 18, 24, 30, 35, 45, 60, 90, 120, 180), (0.0, 0.01, -0.01, 0.0, 0.01, -0.01, 0.005, -0.01, 0.005, 0.01, -0.005, 0.0, -0.01), dec2, xpb, ypb, ((x, y) => pt-circle(x, y, c-gray, filled: false, half: true)))
  scatter((0, 8, 15, 24, 35, 45, 60, 75, 90, 120, 180), (0.0, 0.015, 0.0, -0.01, 0.01, 0.0, 0.01, -0.01, 0.005, 0.0, 0.005), inc2, xpb, ypb, ((x, y) => pt-star(x, y, c-cyan, filled: false)))
  // 125 °C：灰实心圆与青蓝实心星
  scatter((0, 2, 5, 9, 14, 20, 28, 38, 50, 65, 90, 120, 180), (0.0, -0.02, 0.01, -0.02, -0.01, 0.01, 0.01, 0.005, -0.01, 0.01, 0.0, 0.0, 0.0), dec1, xpb, ypb, ((x, y) => pt-circle(x, y, c-gray, filled: true)))
  scatter((0, 5, 9, 14, 20, 28, 40, 55, 70, 90, 120, 180), (0.0, -0.01, -0.02, 0.0, 0.0, 0.01, -0.01, 0.0, 0.005, 0.0, 0.005, 0.0), inc1, xpb, ypb, ((x, y) => pt-star(x, y, c-cyan, filled: true)))
  // 140 °C：灰半边圆（虚线）与青蓝空心星（虚线）
  scatter((0, 2, 4, 8, 12, 18, 25, 35, 45, 60, 90, 120, 180), (0.0, 0.0, 0.01, -0.02, -0.01, 0.0, -0.01, 0.005, 0.0, 0.005, 0.0, 0.005, 0.0), dec3, xpb, ypb, ((x, y) => pt-circle(x, y, c-gray, filled: false, half: true)))
  scatter((0, 3, 6, 10, 15, 22, 30, 45, 60, 90, 120, 180), (0.0, -0.01, 0.01, -0.01, -0.01, 0.005, 0.0, 0.005, 0.0, 0.005, 0.0, -0.005), inc3, xpb, ypb, ((x, y) => pt-star(x, y, c-cyan, filled: false)))

  // ---------------- (b) 图例（右上角圆角框） ----------------
  draw.rect(P(838, 30), P(1040, 140), radius: 7 * u, stroke: stroke(paint: c-ink, thickness: 0.9pt), fill: white)
  at(882, 45, text(size: 8pt, weight: "bold", [Exp]))
  at(922, 45, text(size: 8pt, weight: "bold", [Mod]))
  let rows = (
    (60, "100 °C", "100"),
    (74, "", "100n"),
    (88, "125 °C", "125"),
    (102, "", "125n"),
    (116, "140 °C", "140"),
    (130, "", "140n"),
  )
  for (yy, temp, kind) in rows {
    if temp != "" {
      draw.content(P(832, yy), text(size: 7.8pt, weight: "bold", temp), anchor: "east")
    }
    let is-n = kind.ends-with("n")
    let col = if is-n { c-cyan } else { c-gray }
    // 实验点标记
    if is-n {
      // 100 °C 与 140 °C 为空心星，125 °C 为实心星
      pt-star(872, yy, c-cyan, filled: kind == "125n", r: 4.2)
    } else {
      // 100 °C 与 140 °C 为半边圆，125 °C 为实心圆
      pt-circle(872, yy, c-gray, filled: kind == "125", half: kind != "125")
    }
    // 模型线型
    let st = if kind == "100" or kind == "100n" { dotted(col) } else if kind == "140" or kind == "140n" { dashed(col) } else { solid(col) }
    let x0 = 888
    let x1 = 912
    if kind == "100n" {
      // 点线：短虚线
      draw.line(P(x0, yy), P(x1, yy), stroke: st)
    } else {
      draw.line(P(x0, yy), P(x1, yy), stroke: st)
    }
    draw.content(P(918, yy), text(size: 7.8pt, if is-n { [n-amine] } else { [1-decene] }), anchor: "west")
  }

  // ===================================================================
  // (c) 下方动力学曲线图（不同 CO:H₂ 比例）
  // ===================================================================
  draw.circle(P(650, 475), radius: 14 * u, stroke: stroke(paint: c-ink, thickness: 1.0pt))
  at(650, 476, text(size: 11pt, style: "italic", weight: "bold", [c]))

  // 坐标框：x: 708–960（0–180 min），y: 523–738（0.0–0.6 mol L⁻¹）
  let cx0 = 708
  let cx1 = 960
  let cy0 = 523
  let cy1 = 738
  let xpc(t) = cx0 + t / 180 * (cx1 - cx0)
  let ypc(v) = cy1 - v / 0.6 * (cy1 - cy0)

  draw.rect(P(cx0, cy0), P(cx1, cy1), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  for i in range(0, 7) {
    let v = i / 10
    let yy = ypc(v)
    ln(cx0, yy, cx0 + 5, yy, st: thin-stroke)
    ln(cx1, yy, cx1 - 5, yy, st: thin-stroke)
    if i == 0 {
      at(cx0 - 20, yy, [0.0], size: 8pt)
    } else {
      at(cx0 - 20, yy, [#v], size: 8pt)
    }
  }
  for tv in (0, 60, 120, 180) {
    let xx = xpc(tv)
    ln(xx, cy1, xx, cy1 - 5, st: thin-stroke)
    ln(xx, cy0, xx, cy0 + 5, st: thin-stroke)
    at(xx, cy1 + 15, [#tv], size: 8pt)
  }
  draw.content(
    P(660, (cy0 + cy1) / 2),
    text(size: 9.5pt, rotate(-90deg, reflow: true, [Concentration / mol L#super[−1]])),
    anchor: "center",
  )
  at((cx0 + cx1) / 2, cy1 + 38, [Time / min], size: 9.5pt)

  // 模型函数
  let cdec1(t) = 0.51 * calc.exp(-0.065 * t)    // 1:1 1-decene（实线）
  let cinc1(t) = 0.45 * (1 - calc.exp(-0.045 * t)) // 1:1 n-amine（实线）
  let cdec2(t) = 0.50 * calc.exp(-0.025 * t)    // 1:2 1-decene（点线）
  let cinc2(t) = 0.44 * (1 - calc.exp(-0.050 * t)) // 1:2 n-amine（点线）

  model-curve(cdec2, xpc, ypc, dotted(c-gray), tmax: 180)
  model-curve(cinc2, xpc, ypc, dotted(c-cyan), tmax: 180)
  model-curve(cdec1, xpc, ypc, solid(c-gray), tmax: 120)
  model-curve(cinc1, xpc, ypc, solid(c-cyan), tmax: 180)

  // 实验点
  scatter((0, 2, 5, 8, 12, 16, 22, 30, 40, 50, 60, 90, 120, 180), (0.0, -0.01, 0.0, -0.01, 0.0, 0.01, 0.0, -0.01, 0.01, -0.01, 0.01, 0.0, 0.0, 0.0), cdec1, xpc, ypc, ((x, y) => pt-circle(x, y, c-gray, filled: true)))
  scatter((0, 5, 9, 14, 20, 28, 40, 55, 70, 90, 120, 180), (0.0, -0.01, -0.02, 0.0, 0.0, 0.01, -0.01, 0.0, 0.005, 0.0, 0.005, 0.0), cinc1, xpc, ypc, ((x, y) => pt-star(x, y, c-cyan, filled: true)))
  scatter((0, 3, 7, 12, 18, 26, 35, 45, 60, 90, 120, 180), (0.0, 0.01, -0.01, 0.0, 0.01, -0.01, 0.005, -0.01, 0.005, 0.0, -0.005, 0.0), cdec2, xpc, ypc, ((x, y) => pt-circle(x, y, c-gray, filled: false, half: true)))
  scatter((0, 8, 15, 24, 35, 45, 60, 75, 90, 120, 180), (0.0, 0.015, 0.0, -0.01, 0.01, 0.0, 0.01, -0.01, 0.005, 0.0, 0.005), cinc2, xpc, ypc, ((x, y) => pt-star(x, y, c-cyan, filled: false)))

  // ---------------- (c) 图例（图内右下角圆角框） ----------------
  draw.rect(P(820, 606), P(994, 694), radius: 7 * u, stroke: stroke(paint: c-ink, thickness: 0.9pt), fill: white)
  at(862, 620, text(size: 8pt, weight: "bold", [CO:H#sub[2]]))
  at(922, 620, text(size: 8pt, weight: "bold", [Exp]))
  at(954, 620, text(size: 8pt, weight: "bold", [Mod]))
  // 1:2 两行（点线，灰半边圆 / 青蓝空心星）
  at(836, 638, text(size: 8pt, weight: "bold", [1:2]))
  pt-circle(878, 638, c-gray, filled: false, half: true)
  draw.line(P(892, 638), P(914, 638), stroke: dotted(c-gray))
  draw.content(P(920, 638), text(size: 7.8pt, [1-decene]), anchor: "west")
  pt-star(878, 652, c-cyan, filled: false, r: 4.2)
  draw.line(P(892, 652), P(914, 652), stroke: dotted(c-cyan))
  draw.content(P(920, 652), text(size: 7.8pt, [n-amine]), anchor: "west")
  // 1:1 两行（实线，灰实心圆 / 青蓝实心星）
  at(836, 670, text(size: 8pt, weight: "bold", [1:1]))
  pt-circle(878, 670, c-gray, filled: true)
  draw.line(P(892, 670), P(914, 670), stroke: solid(c-gray))
  draw.content(P(920, 670), text(size: 7.8pt, [1-decene]), anchor: "west")
  pt-star(878, 684, c-cyan, filled: true, r: 4.2)
  draw.line(P(892, 684), P(914, 684), stroke: solid(c-cyan))
  draw.content(P(920, 684), text(size: 7.8pt, [n-amine]), anchor: "west")
})

