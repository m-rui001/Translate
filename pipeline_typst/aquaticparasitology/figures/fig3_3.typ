// =====================================================================
// 图 3.3  微孢子虫孢子生殖期（sporogenic phase）与增殖期示意图
// 原图 2400 x 1300 px；坐标沿用原图像素（左上原点，y 向下）。
// 中央虚线框：增殖期（单核/双核孢原质 a→b→c）；中央虚线圈：孢子萌发；
// 框外两侧：各属孢子发生类型（Endoreticulatus、Glugea、Nosema 等）。
// =====================================================================
#set page(width: 20cm, height: 10.833cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2400
#let H = 1300
#let u = 20cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7pt, fill: black, bold: false, italic: false, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" }, body), anchor: anchor)
#let TL(x, y, body, size: 7pt, fill: black, bold: false, italic: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, style: if italic { "italic" } else { "normal" }, body), anchor: "west")
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#2f5e58"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)

// 小型孢子（黄绿色椭圆 + 中央暗点）
#let spore(cx, cy, rx, ry, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#c9bd5a"), stroke: rgb("#6e6424"), sw: 0.8pt, angle: ang)
  circ(cx, cy, ry * 0.42, fill: rgb("#6e6424"))
}
// 孢子囊/母细胞：蓝绿色外形 + 内部 n 个黄绿孢子
#let ves(cx, cy, rx, ry, n: 8, seed: 1, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#86bcb5"), stroke: rgb("#2f5e58"), sw: 1.4pt, angle: ang)
  ell(cx - rx * 0.08, cy - ry * 0.1, rx * 0.72, ry * 0.7, fill: rgb("#9ccbc4"), stroke: none, angle: ang)
  for i in range(n) {
    let a = (i * 2.39996 + seed)
    let rr = 0.18 + 0.62 * calc.sqrt((i + 0.5) / n)
    let lx = calc.cos(a) * rx * rr * 0.82
    let ly = calc.sin(a) * ry * rr * 0.82
    let r = ang / 1deg * calc.pi / 180
    spore(cx + lx * calc.cos(r) - ly * calc.sin(r), cy + lx * calc.sin(r) + ly * calc.cos(r), rx * 0.17, ry * 0.12, ang: (i * 47) * 1deg)
  }
}
// 单个核 / 成对核的蓝绿细胞
#let nuc-cell(cx, cy, rx, ry, n: 1, paired: false) = {
  ell(cx, cy, rx, ry, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.4pt)
  ell(cx - rx * 0.1, cy - ry * 0.12, rx * 0.66, ry * 0.6, fill: rgb("#8cc4bc"), stroke: none)
  if paired {
    for i in range(n) {
      let x = cx - rx * 0.55 + (i + 0.5) * rx * 1.1 / n
      circ(x - rx * 0.11, cy, rx * 0.11, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
      circ(x + rx * 0.11, cy, rx * 0.11, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
    }
  } else {
    for i in range(n) {
      let x = cx - rx * 0.55 + (i + 0.5) * rx * 1.1 / n
      circ(x, cy, rx * 0.15, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
    }
  }
}
// 红色小箭头
#let rarrow(x1, y1, x2, y2, size: 16) = {
  let a = calc.atan2(y2 - y1, x2 - x1)
  draw.line(P(x1, y1), P(x2, y2), stroke: 5 * px + rgb("#d9605a"))
  let h = size
  draw.line(P(x2, y2), P(x2 - calc.cos(a - 0.5rad) * h, y2 - calc.sin(a - 0.5rad) * h), stroke: 5 * px + rgb("#d9605a"))
  draw.line(P(x2, y2), P(x2 - calc.cos(a + 0.5rad) * h, y2 - calc.sin(a + 0.5rad) * h), stroke: 5 * px + rgb("#d9605a"))
}
#context canvas({
  // 背景：浅青灰
  draw.rect((0pt, 0pt), (20cm, -10.833cm), fill: rgb("#e8eff1"), stroke: none)
  // 中央虚线框（增殖期）：白底 + 橄榄色虚线边
  draw.rect(P(616, 153), P(1836, 1084), fill: rgb("#fdfefe"), stroke: (paint: rgb("#a8aa68"), thickness: 7 * px, dash: (7 * px, 7 * px)))

  // ===================== 顶部文字 =====================
  T(1188, 34, [产孢期], size: 8pt, bold: true)
T(1188, 74, [在宿主细胞质中], size: 5.5pt)
T(1188, 100, [游离发育，或位于], size: 5.5pt)
T(1188, 126, [产孢泡内], size: 5.5pt)
T(1188, 209, [增殖期], size: 7.5pt, bold: true, fill: rgb("#9ea658"))
T(1188, 266, [细胞重复分裂], size: 5.5pt, fill: rgb("#7e8444"))
T(1188, 292, [1 至数次循环], size: 5.5pt, fill: rgb("#7e8444"))

  // ===================== 中央虚线椭圆（胞内/胞外分界） =====================
  draw.circle(P(1200, 648), radius: (470 * u, 388 * u), fill: none, stroke: (paint: rgb("#1c1c1c"), thickness: 8 * px, dash: (8 * px, 7 * px)))
  T(1200, 328, [胞内], size: 6.5pt, bold: true)
T(1200, 372, [胞外], size: 6.5pt, bold: true)

  // ===================== 中央：孢子剖面（小型重绘） =====================
  let sx = 1200
  let sy = 592
  // 孢壁
  ell(sx, sy, 88, 148, fill: rgb("#c9896a"), stroke: rgb("#7e4c30"), sw: 1.2pt)
  ell(sx, sy, 76, 136, fill: rgb("#f0dfa8"), stroke: rgb("#b89a56"), sw: 1pt)
  ell(sx, sy, 66, 124, fill: rgb("#f6e2a0"), stroke: none)
  // 后泡（青绿）
  ell(sx - 10, sy + 68, 52, 48, fill: rgb("#5a9a92"), stroke: rgb("#2f5e58"), sw: 0.9pt)
  // 细胞核（绿灰）
  ell(sx - 12, sy - 10, 30, 20, fill: rgb("#a9b890"), stroke: rgb("#6e7a54"), sw: 0.9pt)
  // 层状极质体（顶部橙红弧）
  for i in range(5) {
    let yy = sy - 118 + i * 14
    draw.line(P(sx - 48 + i * 2, yy + 8), P(sx, yy - 4), P(sx + 48 - i * 2, yy + 10), stroke: 6 * px + rgb("#d97a56"))
  }
  // 极管螺旋（紫粉）
  let tp = ()
  for k in range(70) {
    let th = 0.6 + k / 69 * 22.0
    let yy = sy - 112 + (th - 0.6) * 10.2
    let hw = 62 * calc.sqrt(calc.max(0.05, 1 - ((yy - sy) / 130) * ((yy - sy) / 130)))
    tp.push((sx + hw * 0.85 * calc.cos(th), yy))
  }
  draw.line(..tp.map(p => P(p.at(0), p.at(1))), stroke: 8 * px + rgb("#6e4e5e"))
  draw.line(..tp.map(p => P(p.at(0), p.at(1))), stroke: 5 * px + rgb("#c4a2b4"))

  // ===================== 中央左：单核孢原质途径 =====================
  // 大细胞（5 个单核）
  ell(752, 390, 70, 62, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.6pt)
  for p in ((722, 360), (762, 350), (790, 382), (756, 402), (716, 396), (742, 424)) {
    circ(p.at(0), p.at(1), 11, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.9pt)
  }
  T(748, 334, [a], size: 6.5pt, bold: true)
  T(862, 474, [单核], size: 6pt, bold: true)
T(862, 498, [孢质], size: 6pt, bold: true)
  // 箭头：a → 胞外小细胞
  rarrow(742, 458, 700, 512)
  // b：单核细胞 pair → 单核
  nuc-cell(660, 566, 30, 18, n: 1)
  nuc-cell(716, 566, 30, 18, n: 1)
  rarrow(626, 566, 594, 566)
  nuc-cell(796, 566, 56, 32, n: 1)
  // 与中央椭圆连接的小柄
  draw.line(P(854, 566), P(956, 566), stroke: 12 * px + rgb("#1f4e48"))
  draw.line(P(854, 566), P(956, 566), stroke: 7 * px + rgb("#9ccbc4"))
  nuc-cell(1020, 566, 62, 34, n: 1)
  ell(1020, 566, 22, 14, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 1pt)
  T(702, 512, [b], size: 6.5pt, bold: true)
  rarrow(806, 606, 790, 652)
  // c：长条多核细胞 + 两个竖向卵圆细胞
  nuc-cell(748, 736, 92, 32, n: 6)
  T(700, 664, [c], size: 6.5pt, bold: true)
  ell(792, 666, 26, 44, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.4pt)
  circ(792, 646, 9, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
  circ(792, 682, 9, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
  rarrow(752, 690, 742, 650)
  rarrow(724, 712, 690, 712)
  rarrow(756, 780, 756, 824)
  rarrow(800, 790, 800, 828)
  // 下方细胞群
  ell(782, 858, 44, 38, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.4pt)
  for p in ((766, 846), (790, 844), (802, 864), (776, 870), (764, 862)) {
    circ(p.at(0), p.at(1), 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
  }
  rarrow(756, 900, 738, 940)
  rarrow(806, 900, 822, 940)
  // 从中央/左侧向外的红色箭头
  rarrow(676, 388, 636, 350)
  rarrow(690, 430, 654, 432)
  rarrow(838, 400, 890, 372)

  // ===================== 中央右：双核孢原质途径 =====================
  ell(1690, 392, 62, 56, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.6pt)
  for p in ((1662, 362), (1700, 354), (1724, 384), (1694, 402), (1660, 396), (1678, 426)) {
    circ(p.at(0) - 5, p.at(1), 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
    circ(p.at(0) + 5, p.at(1), 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
  }
  T(1658, 334, [a], size: 6.5pt, bold: true)
  T(1590, 466, [双核], size: 6pt, bold: true)
T(1590, 490, [孢质], size: 6pt, bold: true)
  rarrow(1682, 454, 1676, 510)
  // b：成对核的细胞
  nuc-cell(1650, 566, 56, 32, n: 1, paired: true)
  rarrow(1722, 566, 1760, 566)
  nuc-cell(1726, 566, 30, 18, n: 1, paired: true)
  nuc-cell(1784, 566, 30, 18, n: 1, paired: true)
  rarrow(1820, 566, 1858, 580)
  draw.line(P(1576, 566), P(1466, 566), stroke: 12 * px + rgb("#1f4e48"))
  draw.line(P(1576, 566), P(1466, 566), stroke: 7 * px + rgb("#9ccbc4"))
  nuc-cell(1410, 566, 62, 34, n: 1, paired: true)
  T(1656, 510, [b], size: 6.5pt, bold: true)
  rarrow(1628, 610, 1618, 660)
  // c：长条多核（成对核）细胞
  nuc-cell(1680, 750, 112, 32, n: 6, paired: true)
  T(1620, 672, [c], size: 6.5pt, bold: true)
  rarrow(1666, 710, 1640, 668)
  rarrow(1688, 790, 1700, 830)
  rarrow(1640, 790, 1610, 830)
  // 下方短棒细胞
  nuc-cell(1780, 742, 74, 28, n: 4, paired: true)
  // 向外箭头
  rarrow(1736, 390, 1786, 344)
  rarrow(1748, 420, 1800, 412)
  rarrow(1640, 330, 1600, 300)

  // ===================== 左侧各属分支 =====================
  // 左侧图标位置按原图逐组测量；属名用 Italic 粗体
  let genL(x, y, name) = TL(x, y, name, size: 5.5pt, bold: true, italic: true)
  let spore-oval(cx, cy, rx, ry, ang: 0deg) = {
    ell(cx, cy, rx, ry, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1.1pt, angle: ang)
    ell(cx, cy, rx * 0.5, ry * 0.55, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt, angle: ang)
  }
  // --- Endoreticulatus（左上）---
  genL(18, 82, [Endoreticulatus])
  ell(270, 80, 80, 62, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for p in ((224, 40, -30), (268, 34, 10), (312, 48, 30), (220, 86, -20), (262, 78, 0), (306, 92, 20), (244, 114, -20), (288, 118, 10), (330, 78, 24)) {
    spore-oval(p.at(0), p.at(1), 24, 13, ang: p.at(2) * 1deg)
  }
  ves(540, 88, 76, 74, n: 10, seed: 2)
  rarrow(432, 82, 372, 82)
  rarrow(598, 170, 614, 132)
  // --- Enterocytozoon（左上中）---
  genL(18, 306, [Enterocytozoon])
  for p in ((100, 200, -20), (130, 190, 10), (162, 198, -10), (196, 206, 20), (120, 232, 0), (156, 226, -16), (190, 238, 12), (224, 230, -24), (92, 264, 14), (132, 262, -8), (168, 258, 18)) {
    spore-oval(p.at(0), p.at(1), 24, 13, ang: p.at(2) * 1deg)
  }
  ves(340, 250, 72, 70, n: 10, seed: 4)
  rarrow(296, 246, 250, 238)
  rarrow(432, 246, 392, 250)
  ves(540, 300, 42, 40, n: 3, seed: 7)
  rarrow(628, 348, 592, 328)
  // --- Trachipleistophora（左中上）---
  genL(18, 498, [Trachipleistophora])
  ell(78, 405, 70, 66, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for p in ((58, 372, 0), (92, 362, 20), (112, 394, 40), (55, 428, -20), (94, 426, 8), (76, 446, 0)) {
    spore-oval(p.at(0), p.at(1), 24, 14, ang: p.at(2) * 1deg)
  }
  ell(180, 405, 46, 48, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for p in ((164, 386), (198, 386), (164, 424), (198, 424)) {
    circ(p.at(0), p.at(1), 12, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.9pt)
  }
  ell(385, 410, 72, 42, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  circ(364, 410, 13, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.9pt)
  circ(406, 410, 13, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.9pt)
  rarrow(246, 408, 208, 406)
  rarrow(338, 412, 300, 408)
  rarrow(548, 420, 502, 420)
  // --- Pleistophora（左中）---
  genL(18, 640, [Pleistophora])
  ell(68, 562, 72, 68, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for p in ((40, 532, -20), (74, 518, 10), (104, 540, 30), (34, 572, 0), (68, 566, -10), (98, 580, 20), (50, 600, 0), (84, 606, 10), (112, 594, 30)) {
    spore-oval(p.at(0), p.at(1), 22, 12, ang: p.at(2) * 1deg)
  }
  ell(250, 568, 62, 60, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  draw.line(P(250, 510), P(250, 626), stroke: 1.2pt + rgb("#2f5e58"))
  draw.line(P(190, 568), P(310, 568), stroke: 1.2pt + rgb("#2f5e58"))
  for q in ((218, 534), (282, 534), (218, 598), (282, 598)) {
    for p in ((-12, -10), (10, -10), (-12, 10), (10, 10)) {
      circ(q.at(0) + p.at(0), q.at(1) + p.at(1), 7, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.8pt)
    }
  }
  ell(390, 570, 78, 48, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for row in range(4) {
    for col in range(4) {
      circ(336 + col * 36 + calc.rem(row, 2) * 12, 544 + row * 18, 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
    }
  }
  ell(525, 570, 36, 34, fill: rgb("#6fb0a8"), stroke: rgb("#1f4e48"), sw: 1.4pt)
  circ(525, 570, 14, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 1pt)
  rarrow(168, 560, 140, 562)
  rarrow(302, 566, 276, 566)
  rarrow(430, 568, 402, 568)
  rarrow(560, 570, 560, 570)
  // --- Glugea（左下）---
  genL(18, 1142, [Glugea])
  ell(90, 1050, 82, 78, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.5pt)
  for p in ((50, 1010, -20), (90, 1000, 10), (126, 1020, 30), (44, 1054, 0), (80, 1048, -10), (112, 1058, 16), (56, 1088, 0), (94, 1090, 10), (126, 1078, 24), (74, 1026, -6), (110, 1034, 12), (150, 1048, 30)) {
    spore-oval(p.at(0), p.at(1), 24, 13, ang: p.at(2) * 1deg)
  }
  ell(160, 870, 78, 74, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.5pt)
  for p in ((130, 840), (162, 824), (192, 846), (122, 884), (156, 872), (188, 890), (140, 914), (176, 916)) {
    ell(p.at(0) - 8, p.at(1), 14, 10, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1pt)
    ell(p.at(0) + 8, p.at(1), 14, 10, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1pt)
    circ(p.at(0) - 8, p.at(1), 5, fill: rgb("#b8a84a"))
    circ(p.at(0) + 8, p.at(1), 5, fill: rgb("#b8a84a"))
  }
  rarrow(152, 960, 118, 990)
  // --- Loma（左中下）---
  genL(300, 942, [Loma])
  ell(305, 706, 80, 76, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.5pt)
  for p in ((258, 676, 0), (300, 662, 20), (338, 676, 0), (250, 720, 0), (294, 706, 10), (338, 718, 0), (276, 750, -10), (320, 744, 10)) {
    spore-oval(p.at(0), p.at(1), 26, 15, ang: p.at(2) * 1deg)
  }
  ell(408, 720, 30, 48, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  circ(402, 706, 9, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  circ(414, 736, 9, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  ell(488, 736, 34, 32, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1.3pt)
  circ(478, 728, 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  circ(498, 744, 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  for p in ((328, 822, -30), (344, 866, 20), (386, 876, -20)) {
    ell(p.at(0), p.at(1), 32, 20, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.3pt, angle: p.at(2) * 1deg)
    circ(p.at(0) - 8, p.at(1), 7, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
    circ(p.at(0) + 8, p.at(1), 7, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  ell(460, 910, 42, 42, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1.3pt)
  for a in (45deg, 135deg, 225deg, 315deg) {
    circ(460 + calc.cos(a) * 20, 910 + calc.sin(a) * 20, 10, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  rarrow(300, 790, 258, 826)
  rarrow(430, 760, 402, 800)
  rarrow(456, 770, 446, 806)
  rarrow(350, 908, 318, 928)
  rarrow(480, 890, 466, 862)
  rarrow(510, 790, 506, 770)
  // --- Tetramicra（左下底）---
  genL(370, 1150, [Tetramicra])
  for q in ((408, 1094), (464, 1094), (408, 1130), (464, 1130)) {
    ell(q.at(0), q.at(1), 26, 17, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1.2pt)
    circ(q.at(0) - 7, q.at(1), 6.5, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
    circ(q.at(0) + 7, q.at(1), 6.5, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  // --- Septata / Encephalitozoon（底部中央）---
  ell(648, 1092, 58, 56, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.5pt)
  for p in ((622, 1068), (656, 1060), (686, 1078), (614, 1100), (650, 1096), (682, 1112), (634, 1128), (668, 1130)) {
    spore-oval(p.at(0), p.at(1), 18, 10, ang: (p.at(0) - 648) * 0.5deg)
  }
  genL(600, 1168, [Septata])
  ell(760, 1062, 26, 30, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.3pt)
  for p in ((752, 1050), (768, 1056), (754, 1072), (768, 1076)) {
    circ(p.at(0), p.at(1), 7, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  ell(842, 1082, 44, 42, fill: rgb("#8cc4bc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for p in ((826, 1070), (850, 1066), (860, 1084), (838, 1092), (824, 1088)) {
    spore-oval(p.at(0), p.at(1), 14, 9, ang: (p.at(0) - 842) * 1deg)
  }
  genL(800, 1168, [Encephalitozoon])

  // ===================== 右侧各属分支 =====================
  let genR(x, y, name) = TL(x, y, name, size: 5.5pt, bold: true, italic: true)
  // --- Vairimorpha / Octosporea / Thelohania（右上）---
  // Octosporea：圆囊内含约 14 个椭圆孢子
  ves(2065, 92, 74, 72, n: 14, seed: 5)
  genR(2138, 92, [Octosporea])
  // Vairimorpha：花环状囊，孢子位于边缘
  ell(1918, 236, 78, 76, fill: rgb("#8cc4bc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for k in range(10) {
    let a = k * 36deg
    circ(1918 + calc.cos(a) * 58, 236 + calc.sin(a) * 56, 12, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  genR(2200, 494, [Vairimorpha])
  ell(2035, 444, 80, 78, fill: rgb("#8cc4bc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for k in range(9) {
    let a = (k * 40 + 10) * 1deg
    circ(2035 + calc.cos(a) * 56, 444 + calc.sin(a) * 54, 13, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  // Thelohania：松散囊内 9 个椭圆孢子
  ell(2215, 300, 88, 82, fill: rgb("#b4dad4"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for p in ((2170, 262, -20), (2210, 246, 10), (2256, 252, 20), (2282, 284, 40), (2166, 302, 0), (2210, 298, -10), (2252, 314, 10), (2192, 340, -20), (2236, 344, 8)) {
    ell(p.at(0), p.at(1), 24, 14, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1.1pt, angle: p.at(2) * 1deg)
    circ(p.at(0), p.at(1), 7, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  genR(2218, 390, [Thelohania])
  // 箭头
  rarrow(1780, 230, 1832, 200)
  rarrow(1950, 150, 1990, 124)
  rarrow(2070, 380, 2126, 344)
  rarrow(2060, 500, 2116, 474)
  rarrow(2240, 410, 2236, 452)
  rarrow(1930, 360, 1870, 330)
  rarrow(2140, 640, 2168, 586)
  // --- Nosema / Ichthyosporidium / Anncaliia（右中）---
  nuc-cell(1882, 630, 42, 40, n: 1, paired: true)
  nuc-cell(2006, 632, 98, 28, n: 3, paired: true)
  nuc-cell(2196, 632, 30, 20, n: 1, paired: true)
  nuc-cell(2258, 632, 30, 20, n: 1, paired: true)
  rarrow(1928, 630, 1958, 630)
  rarrow(2110, 632, 2160, 632)
  rarrow(2296, 620, 2324, 590)
  genR(2210, 676, [Nosema])
  genR(2170, 708, [Ichthyosporidium])
  genR(2200, 740, [Anncaliia])
  // --- Vittaforma（右下）---
  ell(2038, 868, 82, 32, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for k in range(4) {
    let x = 2002 + k * 24
    circ(x - 6, 868, 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
    circ(x + 6, 868, 8, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  rarrow(2134, 868, 2176, 868)
  ell(2266, 868, 104, 40, fill: rgb("#a9d4cc"), stroke: rgb("#2f5e58"), sw: 1.4pt)
  for k in range(5) {
    let x = 2196 + k * 35
    ell(x, 868, 15, 26, fill: rgb("#8cc4bc"), stroke: rgb("#1f4e48"), sw: 1.1pt)
    circ(x - 3, 862, 6, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
    circ(x + 4, 874, 6, fill: rgb("#b8a84a"), stroke: rgb("#5e521c"), sw: 0.7pt)
  }
  genR(2210, 936, [Vittaforma])
  rarrow(1900, 690, 1868, 720)
  rarrow(2080, 690, 2040, 726)

  // ===================== 中央萌发文字 =====================
  T(1200, 864, [萌发], size: 8pt, bold: true, fill: rgb("#d95a55"))
T(1200, 948, [极丝射出并穿透], size: 5.5pt, bold: true, fill: rgb("#d95a55"))
T(1200, 976, [宿主细胞], size: 5.5pt, bold: true, fill: rgb("#d95a55"))
T(1200, 1004, [质膜], size: 5.5pt, bold: true, fill: rgb("#d95a55"))
T(1190, 1046, [孢质经外翻的], size: 6pt, bold: true)
T(1190, 1072, [极丝进入宿主细胞], size: 6pt, bold: true)
})
