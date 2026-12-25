// =====================================================================
// 图 4.5  海龟螺体吸虫（Spirorchiidae）生活史示意图
// 原图 1250 x 949 px；坐标沿用原图像素（左上原点，y 向下）。
// 中央：海龟与护士鲨；圆图：1 海草上的卵囊；2–3 组织内虫卵（肉芽肿）；
// 4 退化的虫卵（长丝）；上方：海龟卵与幼龟；5、6 水生幼虫/孢子。
// =====================================================================
#set page(width: 16cm, height: 12.147cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 949
#let u = 16cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center") = draw.content(P(x, y), text(size: size, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 组织圆盘（灰褐纤维状背景 + 纵横菌丝/纤维细线）
#let tissue(cx, cy, r, rim: rgb("#c4b8a8"), sw: 2pt) = {
  circ(cx, cy, r, fill: rgb("#bcb0a0"), stroke: rim, sw: sw)
  for k in range(14) {
    let y0 = cy - r + 20 + k * (2 * r - 40) / 13
    let dy = 14 * calc.sin(k * 1.7)
    curve(((cx - r + 24, y0), (cx - r * 0.3, y0 + dy), (cx + r * 0.3, y0 - dy), (cx + r - 24, y0 + dy * 0.4)), stroke: 1.4pt + rgb("#8a8074").transparentize(25%))
  }
  for k in range(9) {
    let x0 = cx - r + 20 + k * (2 * r - 40) / 8
    let dx = 12 * calc.sin(k * 2.3)
    curve(((x0, cy - r + 24), (x0 + dx, cy - r * 0.3), (x0 - dx, cy + r * 0.3), (x0 + dx * 0.4, cy + r - 24)), stroke: 1.2pt + rgb("#8a8074").transparentize(35%))
  }
  circ(cx, cy, r, fill: none, stroke: rim, sw: sw)
}
// 螺体吸虫卵：盘绕的细丝（涡卷）
#let spiral(cx, cy, r, col: rgb("#6e6a62"), sw: 1.8pt, turns: 5) = {
  let pts = ()
  for k in range(turns * 24) {
    let t = k / (turns * 24)
    let a = t * turns * 2 * calc.pi
    pts.push((cx + calc.cos(a) * r * (0.15 + 0.85 * t), cy + calc.sin(a) * r * (0.15 + 0.85 * t)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: sw + col)
}
// 小黑色三角箭头
#let arrowhead(x, y, ang, s: 13) = {
  let r = ang / 1deg * calc.pi / 180
  let p1 = (x + calc.cos(r) * s * 1.4, y + calc.sin(r) * s * 1.4)
  let p2 = (x + calc.cos(r + 2.4) * s, y + calc.sin(r + 2.4) * s)
  let p3 = (x + calc.cos(r - 2.4) * s, y + calc.sin(r - 2.4) * s)
  draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), close: true, fill: rgb("#1e1e1e"), stroke: none)
}
// 蚊帐/海草叶片（带白色网状叶脉）
#let grassleaf(pts, veins: 8, col: rgb("#7e8a4e")) = {
  blob(pts, fill: col, stroke: 1.4pt + rgb("#4a5226"))
  let x0 = pts.at(0)
  let x1 = pts.at(pts.len() - 1)
  for k in range(veins) {
    let t = (k + 0.5) / veins
    let xa = x0.at(0) + (x1.at(0) - x0.at(0)) * t
    let ya = x0.at(1) + (x1.at(1) - x0.at(1)) * t
    draw.line(P(xa - 12, ya - 18), P(xa + 12, ya + 18), stroke: 1.2pt + rgb("#e4e8d0").transparentize(20%))
    draw.line(P(xa + 12, ya - 18), P(xa - 12, ya + 18), stroke: 1.2pt + rgb("#e4e8d0").transparentize(20%))
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -12.147cm), fill: white, stroke: none)

  // ===================== 中央大圆：海水 + 海龟 + 护士鲨 =====================
  circ(680, 524, 246, fill: rgb("#8aa2ac"), stroke: rgb("#c8c8c0"), sw: 6pt)
  for k in range(7) {
    let a = (14 + k * 52) * 1deg
    curve(((680 + calc.cos(a) * 150, 524 + calc.sin(a) * 150), (680 + calc.cos(a) * 190 + 12, 524 + calc.sin(a) * 190 - 8), (680 + calc.cos(a) * 228, 524 + calc.sin(a) * 228 + 4)), stroke: 3pt + rgb("#b8ccd2").transparentize(40%))
  }
  // --- 护士鲨（底部，黄褐色）---
  // 尾鳍
  blob(((972, 622), (1000, 588), (1016, 562), (1020, 592), (1008, 622), (1014, 648), (996, 652), (974, 638)), fill: rgb("#c89a3a"), stroke: 1.8pt + rgb("#6e521e"))
  // 第二背鳍
  blob(((880, 604), (900, 580), (916, 588), (918, 606)), fill: rgb("#c89a3a"), stroke: 1.8pt + rgb("#6e521e"))
  // 第一背鳍
  blob(((660, 592), (676, 562), (700, 560), (716, 586), (700, 596)), fill: rgb("#c89a3a"), stroke: 1.8pt + rgb("#6e521e"))
  // 胸鳍
  blob(((560, 678), (588, 704), (628, 710), (606, 688), (582, 674)), fill: rgb("#c89a3a"), stroke: 1.8pt + rgb("#6e521e"))
  // 腹鳍
  blob(((760, 684), (784, 700), (806, 702), (792, 684)), fill: rgb("#c89a3a"), stroke: 1.8pt + rgb("#6e521e"))
  // 躯干
  blob(((436, 658), (470, 640), (540, 626), (640, 620), (760, 622), (880, 630), (980, 632), (984, 650), (900, 660), (800, 676), (700, 686), (600, 688), (520, 678), (468, 670)), fill: rgb("#c89a3a"), stroke: 1.8pt + rgb("#6e521e"))
  // 背侧深色带 + 斑点
  blob(((470, 644), (560, 630), (680, 626), (800, 630), (900, 634), (820, 644), (680, 642), (560, 650), (490, 652)), fill: rgb("#a87e2c"), stroke: none)
  for k in range(16) {
    circ(500 + k * 29, 640 + calc.rem(k * 7, 12), 3, fill: rgb("#8a6620"))
  }
  circ(456, 652, 5, fill: rgb("#2e2a1e"))
  for k in range(4) {
    curve(((506 + k * 9, 642), (508 + k * 9, 660), (504 + k * 9, 672)), stroke: 1.4pt + rgb("#6e521e"))
  }
  curve(((446, 668), (462, 670), (482, 674)), stroke: 1.6pt + rgb("#6e521e"))
  // --- 海龟（上方）---
  // 后鳍
  blob(((872, 430), (910, 446), (928, 462), (906, 462), (876, 448)), fill: rgb("#8a8a6e"), stroke: 1.8pt + rgb("#3e3a2e"))
  blob(((918, 446), (950, 462), (962, 482), (938, 474), (916, 456)), fill: rgb("#8a8a6e"), stroke: 1.8pt + rgb("#3e3a2e"))
  // 右前鳍（小，左侧）
  blob(((592, 390), (566, 420), (552, 470), (574, 474), (592, 436), (610, 404)), fill: rgb("#7e8468"), stroke: 1.8pt + rgb("#3e3a2e"))
  // 左前鳍（大，斜向下）
  blob(((680, 416), (720, 450), (778, 508), (822, 548), (846, 562), (850, 534), (850, 506), (812, 474), (762, 444), (712, 414)), fill: rgb("#7e8468"), stroke: 1.8pt + rgb("#3e3a2e"))
  // 鳍上的花纹斑块
  for p in ((700, 440, 18, 12, -30deg), (742, 474, 16, 10, -30deg), (786, 510, 15, 10, -34deg), (826, 534, 12, 9, -30deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#5e6448"), stroke: rgb("#3e3a2e"), sw: 1pt, angle: p.at(4))
  }
  // 头
  blob(((532, 330), (560, 316), (596, 322), (622, 344), (630, 370), (610, 384), (576, 382), (548, 368), (532, 350)), fill: rgb("#8a9472"), stroke: 1.8pt + rgb("#3e3a2e"))
  blob(((556, 322), (600, 326), (618, 346), (592, 348), (562, 342)), fill: rgb("#6e7a58"), stroke: none)
  circ(566, 344, 6, fill: rgb("#1e1e18"))
  circ(566, 344, 2.6, fill: white)
  curve(((546, 360), (562, 366), (584, 368)), stroke: 1.6pt + rgb("#3e3a2e"))
  // 颈
  blob(((608, 344), (650, 340), (662, 372), (640, 396), (612, 392)), fill: rgb("#7e8468"), stroke: 1.8pt + rgb("#3e3a2e"))
  // 背甲（橄榄褐，多边形盾片）
  blob(((628, 368), (668, 352), (720, 354), (772, 372), (822, 398), (872, 420), (892, 448), (872, 466), (828, 468), (762, 466), (698, 448), (650, 420)), fill: rgb("#8a8a62"), stroke: 2pt + rgb("#3e3a2e"))
  // 盾片分格线
  for p in ((660, 360, 664, 414), (706, 360, 700, 444), (752, 368, 748, 462), (800, 386, 796, 468), (846, 410, 842, 468), (640, 390, 880, 446), (660, 420, 860, 424)) {
    draw.line(P(p.at(0), p.at(1)), P(p.at(2), p.at(3)), stroke: 1.6pt + rgb("#3e3a2e"))
  }
  // 背甲浅色斑块
  for p in ((700, 382, 22, 14, 20deg), (760, 398, 22, 14, 24deg), (818, 424, 18, 12, 26deg), (700, 424, 20, 12, 10deg), (762, 440, 20, 12, 12deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#a8a878"), stroke: rgb("#3e3a2e"), sw: 0.9pt, angle: p.at(4))
  }
  // 腹甲/颈盾小格
  for p in ((640, 400, 890, 440)) {
    draw.line(P(640, 404), P(886, 448), stroke: 1.6pt + rgb("#3e3a2e"))
  }
  for p in ((690, 436, 694, 452), (736, 452, 738, 468), (784, 464, 786, 470)) {
    draw.line(P(p.at(0), p.at(1)), P(p.at(2), p.at(3)), stroke: 1.2pt + rgb("#3e3a2e"))
  }
  // 红色病灶圈（肩部）
  circ(700, 398, 24, fill: none, stroke: rgb("#e24a4a"), sw: 4pt)
  draw.line(P(678, 384), P(310, 344), stroke: 3.4pt + rgb("#e24a4a"))

  // ===================== 顶部中央：海龟卵 + 幼龟 =====================
  for p in ((580, 62, 34, 40, -20deg, rgb("#f0ead8")), (626, 44, 32, 36, 0deg, rgb("#ece4cc")), (674, 56, 34, 36, 20deg, rgb("#f0ead8")), (588, 112, 32, 38, -20deg, rgb("#f0ead8")), (638, 100, 32, 36, 0deg, rgb("#e8e0c4")), (694, 110, 32, 36, 10deg, rgb("#e4d8a8")), (598, 166, 32, 38, 0deg, rgb("#ece4cc")), (650, 164, 34, 38, 0deg, rgb("#e8dcae")), (706, 166, 34, 38, 10deg, rgb("#f0ead8"))) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: p.at(5), stroke: rgb("#b8b098"), sw: 1.4pt, angle: p.at(4))
  }
  // 破壳的卵（右上，缺口）+ 幼龟
  ell(742, 104, 32, 36, fill: rgb("#f0ead8"), stroke: rgb("#b8b098"), sw: 1.4pt)
  blob(((730, 78), (742, 66), (752, 72), (760, 64), (768, 78), (760, 86), (744, 88), (734, 88)), fill: rgb("#d8d0b8"), stroke: 1.2pt + rgb("#a8a088"))
  // 幼龟
  blob(((756, 92), (780, 84), (800, 92), (804, 108), (786, 114), (762, 110)), fill: rgb("#6e6a3e"), stroke: 1.6pt + rgb("#2e2c1e"))
  blob(((800, 100), (814, 102), (816, 112), (804, 112)), fill: rgb("#6e6a3e"), stroke: 1.6pt + rgb("#2e2c1e"))
  blob(((764, 108), (776, 122), (772, 128), (760, 116)), fill: rgb("#6e6a3e"), stroke: 1.4pt + rgb("#2e2c1e"))
  blob(((786, 110), (796, 124), (790, 128), (780, 114)), fill: rgb("#6e6a3e"), stroke: 1.4pt + rgb("#2e2c1e"))

  // ===================== 圆图 2–3（左上，红圈，组织内虫卵） =====================
  T(18, 42, [2–3], size: 13pt)
  tissue(188, 190, 172, rim: rgb("#e24a4a"), sw: 5.4pt)
  spiral(245, 112, 32, turns: 5)
  spiral(72, 250, 34, turns: 5)
  spiral(272, 222, 30, turns: 5)
  arrowhead(214, 118, 20deg)
  arrowhead(48, 214, 10deg)
  arrowhead(256, 240, 20deg)

  // ===================== 圆图 4（右上，退化虫卵） =====================
  T(940, 100, [4], size: 13pt)
  circ(1072, 218, 190, fill: rgb("#c4b8a8"), stroke: rgb("#a89c8c"), sw: 2pt)
  // 内部纤维底
  for k in range(8) {
    let x0 = 1072 - 180 + k * 46
    curve(((x0, 40), (x0 + 18, 160), (x0 - 14, 300), (x0 + 10, 400)), stroke: 1.4pt + rgb("#9a8e80").transparentize(20%))
  }
  for k in range(5) {
    let y0 = 80 + k * 64
    curve(((890, y0), (1000, y0 + 20), (1140, y0 - 14), (1256, y0 + 16)), stroke: 1.4pt + rgb("#9a8e80").transparentize(20%))
  }
  circ(1072, 218, 190, fill: none, stroke: rgb("#a89c8c"), sw: 2pt)
  // 退化虫卵：一端为盘绕细丝、另一端为长管
  // 卵 a（左上，长丝向左上延伸）
  spiral(1058, 150, 24, turns: 4, sw: 1.6pt)
  curve(((1058, 126), (1010, 60), (960, 74), (912, 116)), stroke: 1.3pt + rgb("#5e5a54"))
  spiral(960, 118, 20, turns: 4, sw: 1.6pt)
  draw.line(P(960, 118), P(926, 176), stroke: 1.3pt + rgb("#5e5a54"))
  // 卵 b（左中）
  spiral(964, 244, 28, turns: 5)
  curve(((964, 272), (980, 330), (1040, 380), (1090, 392)), stroke: 1.3pt + rgb("#5e5a54"))
  // 卵 c（右中）
  spiral(1190, 252, 28, turns: 5)
  curve(((1190, 224), (1176, 160), (1120, 110), (1060, 84)), stroke: 1.3pt + rgb("#5e5a54"))
  // 长的管状卵壳（伸向各处的管）
  for p in ((1000, 300, 1150, 120), (1000, 120, 1150, 340), (930, 190, 1210, 280), (1080, 60, 1160, 380)) {
    draw.line(P(p.at(0), p.at(1)), P(p.at(2), p.at(3)), stroke: 1.1pt + rgb("#7a7268").transparentize(15%))
  }
  // 圆外下方的盘绕丝
  spiral(1090, 396, 26, turns: 5)
  curve(((1090, 422), (1082, 444), (1094, 462)), stroke: 1.3pt + rgb("#5e5a54"))
  arrowhead(1004, 108, 10deg)
  arrowhead(1154, 190, 160deg)
  arrowhead(1066, 436, 20deg)

  // ===================== 圆图 1（左下，海草上的卵囊） =====================
  T(48, 662, [1], size: 13pt)
  circ(180, 762, 180, fill: rgb("#a8bec4"), stroke: rgb("#c8d4d8"), sw: 2pt)
  for k in range(5) {
    let a = (20 + k * 70) * 1deg
    curve(((180 + calc.cos(a) * 90, 762 + calc.sin(a) * 90), (180 + calc.cos(a) * 130 + 10, 762 + calc.sin(a) * 130 - 8), (180 + calc.cos(a) * 160, 762 + calc.sin(a) * 160 + 4)), stroke: 3pt + rgb("#c4d6da").transparentize(40%))
  }
  // 海草叶片（3 片，带白色网状叶脉）
  grassleaf(((30, 668), (90, 660), (150, 700), (176, 764), (150, 810), (92, 772), (50, 720)))
  grassleaf(((210, 690), (270, 672), (316, 700), (330, 762), (360, 788), (308, 800), (262, 762), (228, 730)))
  grassleaf(((168, 790), (230, 778), (286, 800), (308, 862), (274, 898), (222, 880), (180, 840)))
  // 卵囊（圆形，带短柄附着于叶缘）
  for p in ((82, 722, 22), (140, 760, 20), (262, 722, 22), (286, 800, 20), (222, 862, 22)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#b8c4b0"), stroke: rgb("#3e4a3a"), sw: 1.6pt)
    circ(p.at(0), p.at(1), p.at(2) * 0.62, fill: rgb("#d4dcd0"), stroke: rgb("#3e4a3a"), sw: 1pt)
    circ(p.at(0) - 3, p.at(1) - 3, p.at(2) * 0.24, fill: rgb("#8a9a84"))
  }
  // 从卵中释出的钩球蚴/毛蚴（带弯钩丝的小体）
  for p in ((122, 690, 80deg), (176, 716, 70deg), (168, 786, 80deg), (226, 800, 84deg), (272, 856, 70deg)) {
    let r = p.at(2) / 1deg * calc.pi / 180
    let dx = calc.cos(r)
    let dy = calc.sin(r)
    ell(p.at(0) + dx * 22, p.at(1) + dy * 22, 18, 9, fill: rgb("#a8b4a0"), stroke: rgb("#3e4a3a"), sw: 1.4pt, angle: p.at(2))
    curve(((p.at(0) + dx * 38, p.at(1) + dy * 38), (p.at(0) + dx * 58, p.at(1) + dy * 58 - 8), (p.at(0) + dx * 66, p.at(1) + dy * 66 + 8)), stroke: 2pt + rgb("#3e4a3a"))
  }
  arrowhead(132, 664, 0deg)

  // ===================== 右下游离幼虫 5、6 =====================
  T(1088, 668, [5], size: 13pt)
  T(874, 796, [6], size: 13pt)
  // 5：细长梭形（灰白，有分节/内含小点）
  for p in ((1148, 700, 1166, 786, 12, -14deg), (1018, 798, 1076, 858, 9, 36deg), (1090, 828, 1124, 860, 7, 40deg)) {
    ell((p.at(0) + p.at(1)) / 2, (p.at(2) + p.at(3)) / 2, 52, 10, fill: rgb("#e4e2dc"), stroke: rgb("#6e6a62"), sw: 1.4pt, angle: if type(p.at(4)) == angle { p.at(4) } else { p.at(4) * 1deg })
    for k in range(5) {
      let t = (k - 2) * 16
      let r = if type(p.at(4)) == angle { p.at(4) / 1deg * calc.pi / 180 } else { p.at(4) * calc.pi / 180 }
      let x = (p.at(0) + p.at(1)) / 2 + calc.cos(r) * t
      let y = (p.at(2) + p.at(3)) / 2 + calc.sin(r) * t
      circ(x, y, 3, fill: rgb("#9a968e"))
    }
  }
  // 6：较短小体（三个）
  for p in ((940, 790, 966, 800, 6), (966, 866, 1004, 876, 6), (1066, 842, 1100, 852, 6)) {
    ell((p.at(0) + p.at(1)) / 2, (p.at(2) + p.at(3)) / 2, 30, 8, fill: rgb("#e4e2dc"), stroke: rgb("#6e6a62"), sw: 1.4pt, angle: 12deg)
    circ((p.at(0) + p.at(1)) / 2 - 6, (p.at(2) + p.at(3)) / 2, 2.6, fill: rgb("#9a968e"))
    circ((p.at(0) + p.at(1)) / 2 + 8, (p.at(2) + p.at(3)) / 2 + 2, 2.6, fill: rgb("#9a968e"))
  }

  // ===================== 蓝绿色循环箭头 =====================
  let teal = rgb("#6ab4ae")
  // 顶左：2–3 → 卵群
  curve(((320, 44), (390, 22), (450, 14), (488, 12)), stroke: 6pt + teal)
  draw.line(P(488, 12), P(452, 2), P(458, 30), close: true, fill: teal, stroke: none)
  // 顶右：卵群 → 4
  curve(((706, 34), (770, 34), (840, 46), (890, 62)), stroke: 6pt + teal)
  draw.line(P(890, 62), P(856, 44), P(858, 74), close: true, fill: teal, stroke: none)
  // 右：4 → 5/6
  curve(((1150, 430), (1162, 500), (1164, 570), (1154, 622)), stroke: 6pt + teal)
  draw.line(P(1154, 622), P(1150, 588), P(1180, 596), close: true, fill: teal, stroke: none)
  // 中左：1 → 龟（向上）
  curve(((352, 650), (410, 600), (470, 560), (508, 536)), stroke: 6pt + teal)
  draw.line(P(508, 536), P(472, 546), P(490, 570), close: true, fill: teal, stroke: none)
  // 左下：海草 → 1 上方
  curve(((196, 690), (176, 620), (176, 560), (196, 510)), stroke: 6pt + teal)
  draw.line(P(196, 510), P(176, 540), P(208, 546), close: true, fill: teal, stroke: none)
  // 2–3 → 1（左侧向下小箭头）
  curve(((232, 560), (260, 540), (300, 540), (332, 560)), stroke: 6pt + teal)
  draw.line(P(332, 560), P(300, 546), P(298, 574), close: true, fill: teal, stroke: none)
})
