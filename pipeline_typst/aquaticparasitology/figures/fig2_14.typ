// =====================================================================
// 图 2.14  鱼血簇虫（Haemogregarina 类）生活史示意图
// 原图 1245 x 1683 px；坐标沿用原图像素（左上原点，y 向下）。
// 中央：鱼宿主、寄生甲壳类（等足类幼体）、蛭类；周围 1–12 期虫体。
// =====================================================================
#set page(width: 16cm, height: 21.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1245
#let H = 1683
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, bold: false, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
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
#let blob(pts, fill: none, stroke: 1pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 开口箭头
#let open-arrow(pts, size: 15, stroke: 1.5pt + rgb("#111111")) = {
  let sm = smooth(pts, closed: false, n: 8)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  let e = sm.last()
  let b = sm.at(sm.len() - 3)
  let ang = calc.atan2(e.at(1) - b.at(1), e.at(0) - b.at(0))
  for da in (-0.46rad, 0.46rad) {
    let a = ang + da
    draw.line(P(e.at(0), e.at(1)), P(e.at(0) - calc.cos(a) * size, e.at(1) - calc.sin(a) * size), stroke: stroke)
  }
}

// 红细胞（粉红双凹盘状，中央暗红核区）
#let rbc(cx, cy, rx, ry, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#d98080"), stroke: rgb("#9a4c4c"), sw: 1pt, angle: ang)
  ell(cx, cy, rx * 0.74, ry * 0.72, fill: rgb("#e8a4a4"), stroke: none, angle: ang)
  ell(cx, cy, rx * 0.34, ry * 0.42, fill: rgb("#a85050"), stroke: none, angle: ang)
}
// 紫色虫体细胞（淡紫质 + 深紫核）
#let pcell(cx, cy, rx, ry, ang: 0deg, fill: rgb("#c9bce4"), nuc: none) = {
  ell(cx, cy, rx, ry, fill: fill, stroke: rgb("#6a5590"), sw: 0.9pt, angle: ang)
  if nuc != none {
    let r = ang / 1deg * calc.pi / 180
    let nx = cx + nuc.at(0) * calc.cos(r) - nuc.at(1) * calc.sin(r)
    let ny = cy + nuc.at(0) * calc.sin(r) + nuc.at(1) * calc.cos(r)
    ell(nx, ny, nuc.at(2), nuc.at(3), fill: rgb("#5a3a96"), stroke: none, angle: ang)
  }
}
// 颗粒（淡紫小点）
#let specks(cx, cy, rx, ry, n: 22, col: rgb("#e4dcf2")) = {
  for i in range(n) {
    let a = i * 2.39996
    let rr = 0.1 + 0.82 * calc.fract(i * 0.618)
    circ(cx + calc.cos(a) * rx * rr, cy + calc.sin(a) * ry * rr, 1.6, fill: col)
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -21.63cm), fill: white, stroke: none)

  // ===================== 中央：鱼（岩鳚/隆头鱼） =====================
  // 背鳍（前段硬棘 + 后段软条，橙黄鳍条）
  let dors = ((300, 466), (360, 436), (450, 412), (560, 400), (660, 404), (740, 420), (800, 446), (846, 478), (864, 494), (846, 500), (800, 484), (740, 468), (660, 456), (560, 454), (450, 462), (360, 478), (310, 488))
  blob(dors, fill: rgb("#f2d9b8"), stroke: 1pt + rgb("#8a6a3c"))
  for k in range(18) {
    let x = 356 + k * 27
    let ytop = 428 + calc.abs(k - 9) * 3.4
    draw.line(P(x, 480 - calc.abs(k - 9) * 1.6), P(x + 10, ytop), stroke: 1.5pt + rgb("#e08a3c"))
  }
  // 臀鳍（腹部下方）
  let anal = ((336, 648), (420, 672), (520, 684), (620, 678), (690, 660), (676, 692), (600, 712), (510, 718), (420, 708), (360, 686))
  blob(anal, fill: rgb("#f2d9b8"), stroke: 1pt + rgb("#8a6a3c"))
  for k in range(13) {
    let x = 372 + k * 25
    draw.line(P(x, 664), P(x - 8, 700 - calc.abs(k - 6) * 2), stroke: 1.4pt + rgb("#e08a3c"))
  }
  // 尾鳍（左侧扇形，橙褐鳍条）
  let tail = ((228, 510), (188, 492), (150, 480), (160, 540), (150, 600), (188, 588), (232, 570), (236, 540))
  blob(tail, fill: rgb("#e8c49c"), stroke: 1pt + rgb("#8a6a3c"))
  for k in range(9) {
    draw.line(P(232, 520 + k * 6), P(156, 484 + k * 13), stroke: 1.4pt + rgb("#c9762e"))
  }
  // 胸鳍（体侧橙色鳍）
  blob(((640, 520), (728, 548), (776, 592), (768, 608), (700, 586), (646, 552)),
    fill: rgb("#f0c48c"), stroke: 1pt + rgb("#a06a2c"))
  for k in range(7) {
    draw.line(P(650, 530 + k * 4), P(768, 560 + k * 7), stroke: 1.3pt + rgb("#d07a2c"))
  }
  // 腹鳍（细长橙色，垂向下方）
  blob(((800, 590), (824, 640), (812, 700), (800, 660), (790, 616)), fill: rgb("#f0c48c"), stroke: 1pt + rgb("#a06a2c"))
  for k in range(4) { draw.line(P(800 + k * 4, 600 + k * 8), P(806 + k * 3, 680), stroke: 1.2pt + rgb("#d07a2c")) }

  // 鱼体（长梭形，右侧为头）
  let fish = (
    (216, 542), (240, 512), (300, 492), (380, 480), (470, 472), (560, 470), (650, 476),
    (730, 492), (800, 516), (860, 546), (906, 576), (930, 606), (920, 634), (890, 652),
    (850, 664), (800, 672), (730, 678), (650, 684), (560, 688), (470, 686), (380, 678),
    (310, 662), (252, 632), (224, 594),
  )
  blob(fish, fill: rgb("#dcc4b8"), stroke: 1.4pt + rgb("#6e5444"))
  // 背部淡橙与腹部淡白
  blob(((300, 500), (420, 482), (560, 476), (700, 492), (800, 520), (730, 512), (600, 500), (450, 502), (340, 520)),
    fill: rgb("#e8c8a8"), stroke: none)
  blob(((250, 620), (340, 660), (470, 678), (600, 680), (730, 670), (830, 656), (760, 664), (600, 670), (450, 668), (340, 650)),
    fill: rgb("#f2e6dc"), stroke: none)
  // 体侧深褐色大斑块
  let spots = ((420, 530, 26, 16, -8), (500, 520, 30, 20, 4), (580, 540, 24, 22, 10), (660, 528, 28, 18, -6),
    (740, 552, 26, 16, 8), (440, 586, 22, 14, 0), (544, 592, 30, 18, 4), (634, 600, 24, 16, -4), (716, 606, 22, 14, 6),
    (790, 580, 18, 12, 0), (380, 560, 18, 10, 0))
  for s in spots {
    blob(((s.at(0) - s.at(2), s.at(1)), (s.at(0) - s.at(2) * 0.5, s.at(1) - s.at(3)), (s.at(0) + s.at(2) * 0.5, s.at(1) - s.at(3) * 0.8), (s.at(0) + s.at(2), s.at(1) + s.at(3) * 0.2), (s.at(0) + s.at(2) * 0.3, s.at(1) + s.at(3)), (s.at(0) - s.at(2) * 0.6, s.at(1) + s.at(3) * 0.8)),
      fill: rgb("#6e4632"), stroke: none)
  }
  // 体侧橙黄色小斑点
  for i in range(40) {
    let a = i * 2.39996
    let rr = 0.2 + 0.75 * calc.fract(i * 0.618)
    circ(560 + calc.cos(a) * 280 * rr, 580 + calc.sin(a) * 64 * rr, 3.2, fill: rgb("#e8913c"))
  }
  // 鳃盖与头部
  curve(((880, 560), (850, 590), (846, 636), (872, 660)), stroke: 1.4pt + rgb("#6e5444"))
  curve(((838, 548), (808, 584), (804, 636), (830, 666)), stroke: 1.2pt + rgb("#7e6454"))
  // 眼
  circ(936, 574, 17, fill: rgb("#f4e8d8"), stroke: rgb("#5a4334"), sw: 1.3pt)
  circ(936, 574, 11, fill: rgb("#c9a25c"), stroke: rgb("#6e5330"), sw: 0.8pt)
  circ(936, 574, 6, fill: rgb("#1e1a16"))
  circ(933, 570, 2.2, fill: rgb("#ffffff"))
  // 口（端位）
  curve(((906, 616), (928, 620), (946, 614)), stroke: 1.6pt + rgb("#5a4334"))
  curve(((908, 630), (930, 632), (944, 626)), stroke: 1pt + rgb("#7e6454"))

  // ===================== 中下：寄生甲壳类（等足类幼体） =====================
  // 尾部（左，分节 + 尾扇）
  let crust = ((256, 900), (290, 874), (340, 862), (390, 864), (430, 880), (440, 930), (430, 976), (390, 994), (340, 996), (290, 984), (258, 958))
  blob(crust, fill: rgb("#cfc6bc"), stroke: 1.2pt + rgb("#6a6058"))
  for x in (280, 310, 340, 372, 404) {
    draw.line(P(x, 868), P(x, 992), stroke: 0.9pt + rgb("#7a7068"))
  }
  // 尾扇刚毛（左侧 6 根细线）
  for k in range(6) {
    draw.line(P(258, 902 + k * 10), P(220, 892 + k * 14), stroke: 1pt + rgb("#5a524a"))
  }
  // 躯体主干（灰白分节）
  let body = ((424, 884), (470, 856), (560, 850), (660, 852), (760, 856), (820, 872), (850, 906), (854, 956), (834, 992), (770, 1010), (660, 1016), (560, 1012), (470, 1006), (430, 980))
  blob(body, fill: rgb("#dcd4ca"), stroke: 1.2pt + rgb("#6a6058"))
  // 巨大的褐红色消化道/体腔
  blob(((430, 900), (490, 870), (590, 862), (700, 866), (760, 884), (790, 920), (788, 962), (744, 992), (660, 1002), (560, 998), (476, 990), (436, 962)),
    fill: rgb("#8a4a3e"), stroke: 1.2pt + rgb("#4e241e"))
  blob(((470, 904), (540, 882), (640, 880), (720, 892), (752, 922), (740, 954), (690, 974), (600, 974), (510, 966), (474, 940)),
    fill: rgb("#a05a4a"), stroke: none)
  // 体节分界线（前部几节）
  for x in (790, 824, 850) { draw.line(P(x, 876), P(x + 6, 1002), stroke: 1pt + rgb("#7a7068")) }
  // 头部附属肢：右侧（眼、触角、足）
  ell(836, 908, 12, 16, fill: rgb("#2a2622"))
  ell(842, 980, 12, 16, fill: rgb("#2a2622"))
  for k in range(3) {
    let y = 886 + k * 44
    curve(((850, y), (884, y - 10), (910, y + 6), (922, y + 30)), stroke: 1.8pt + rgb("#b8aea2"))
    draw.line(P(896, y + 4), P(918, y + 22), stroke: 1.2pt + rgb("#8a8076"))
  }
  curve(((852, 880), (884, 852), (900, 818), (896, 792)), stroke: 1.4pt + rgb("#9a9086"))
  curve(((856, 874), (882, 862), (912, 846), (932, 838)), stroke: 1.4pt + rgb("#9a9086"))

  // ===================== 下方：蛭类 =====================
  let leech = ((268, 1148), (282, 1128), (340, 1120), (450, 1112), (580, 1104), (700, 1100), (810, 1104), (900, 1114), (966, 1134), (1004, 1158), (1010, 1180), (986, 1202), (930, 1218), (840, 1226), (720, 1232), (600, 1238), (480, 1238), (370, 1232), (296, 1214), (270, 1186))
  blob(leech, fill: rgb("#a8744c"), stroke: 1.3pt + rgb("#5e3c22"))
  blob(((300, 1150), (420, 1128), (560, 1118), (700, 1114), (820, 1120), (890, 1134), (800, 1140), (680, 1136), (560, 1140), (430, 1152), (340, 1168)), fill: rgb("#c08e62"), stroke: none)
  // 纵行锯齿状肠管
  let zz = ()
  for k in range(16) {
    let x = 360 + k * 36
    zz.push((x, 1186 + (if calc.rem(k, 2) == 0 { -14 } else { 12 })))
  }
  curve(zz, stroke: 3.2pt + rgb("#6e4024"))
  // 右侧头吸盘（淡黄圆盘 + 黑点）
  ell(996, 1168, 26, 30, fill: rgb("#e6cc8c"), stroke: rgb("#8a6a2c"), sw: 1.2pt)
  for k in range(7) { circ(986 + calc.rem(k * 11, 22), 1158 + calc.rem(k * 7, 20), 2.4, fill: rgb("#3a2c14")) }
  // 左侧尾吸盘小钮
  ell(272, 1168, 12, 20, fill: rgb("#c9a25c"), stroke: rgb("#6e4e22"), sw: 1pt)

  // ===================== 红细胞与各期虫体 =====================
  // 1（左中上）
  rbc(50, 486, 48, 68, ang: -4deg)
  pcell(38, 508, 20, 16, ang: -50deg, nuc: (2, 2, 7, 8))
  T(10, 414, [1], size: 11pt, bold: true)

  // 2（左上）
  rbc(258, 190, 68, 56, ang: -26deg)
  // 弯曲蠕虫状滋养体
  blob(((202, 214), (204, 178), (228, 160), (262, 158), (294, 172), (310, 198), (302, 222), (282, 206), (258, 190), (234, 190), (216, 212), (206, 232)),
    fill: rgb("#b9a8e0"), stroke: 1pt + rgb("#5a4478"))
  for k in range(5) { circ(230 + k * 14, 176 + calc.rem(k, 2) * 10, 4, fill: rgb("#6a42a0")) }
  T(156, 196, [2], size: 11pt, bold: true)

  // 3（顶部中央）
  rbc(566, 104, 78, 58, ang: -10deg)
  blob(((524, 118), (520, 86), (546, 70), (580, 74), (592, 96), (588, 126), (566, 140), (544, 134)),
    fill: rgb("#b9a8e0"), stroke: 1pt + rgb("#5a4478"))
  ell(552, 96, 12, 15, fill: rgb("#5a3a96"))
  ell(574, 108, 10, 13, fill: rgb("#5a3a96"))
  T(444, 20, [3], size: 11pt, bold: true)

  // 4（右上：三个红细胞，两个含虫）
  rbc(812, 158, 62, 82, ang: 4deg)
  rbc(900, 178, 62, 82, ang: 14deg)
  rbc(1010, 276, 68, 52, ang: 28deg)
  // 虫体（长条紫色，斜跨于两细胞间）
  blob(((848, 240), (846, 196), (862, 160), (890, 144), (912, 154), (904, 180), (886, 212), (870, 246), (856, 256)),
    fill: rgb("#bfb0e4"), stroke: 1pt + rgb("#5a4478"))
  specks(878, 198, 18, 36, n: 14, col: rgb("#8a6ac0"))
  ell(882, 196, 9, 22, fill: rgb("#6a48a8"), stroke: none, angle: 24deg)
  // 下方红细胞内的虫体
  blob(((978, 292), (996, 268), (1028, 260), (1052, 272), (1050, 292), (1026, 304), (996, 308), (978, 306)),
    fill: rgb("#bfb0e4"), stroke: 1pt + rgb("#5a4478"))
  specks(1014, 284, 30, 14, n: 12, col: rgb("#8a6ac0"))
  T(1048, 100, [4], size: 11pt, bold: true)

  // 5（右侧上）
  rbc(1112, 474, 56, 80, ang: 8deg)
  pcell(1084, 486, 16, 40, ang: 16deg, nuc: (0, -14, 9, 14))
  pcell(1150, 498, 16, 38, ang: 12deg, nuc: (0, 4, 9, 15))
  T(1180, 384, [5], size: 11pt, bold: true)

  // 6（右侧中：两个长条配子）
  for g in ((1072, 866, -16deg), (1114, 944, -14deg)) {
    let cx = g.at(0)
    let cy = g.at(1)
    ell(cx, cy, 62, 20, fill: rgb("#cfc4ea"), stroke: rgb("#6a5590"), sw: 1pt, angle: g.at(2))
    ell(cx + 18, cy - 4, 26, 13, fill: rgb("#6a48a8"), stroke: none, angle: g.at(2))
    ell(cx - 36, cy + 8, 14, 9, fill: rgb("#b9a8e0"), stroke: none, angle: g.at(2))
  }
  T(1216, 924, [6], size: 11pt, bold: true)

  // 7（右下：圆形合子）
  ell(1060, 1206, 92, 96, fill: rgb("#cabbe8"), stroke: rgb("#7a66a0"), sw: 1.2pt)
  ell(1054, 1196, 74, 40, fill: rgb("#dcd2f0"), stroke: none, angle: -20deg)
  circ(1062, 1210, 28, fill: rgb("#6a48a8"), stroke: rgb("#4a2c80"), sw: 1pt)
  specks(1060, 1206, 80, 82, n: 26, col: rgb("#e9e2f6"))
  T(1216, 1352, [7], size: 11pt, bold: true)

  // 8（底部右：多核孢子体）
  ell(856, 1472, 102, 104, fill: rgb("#cabbe8"), stroke: rgb("#7a66a0"), sw: 1.2pt)
  specks(856, 1472, 88, 90, n: 26, col: rgb("#e9e2f6"))
  let nucs = ((806, 1414, 20), (856, 1424, 22), (904, 1428, 20), (836, 1482, 24), (892, 1488, 22), (934, 1502, 16), (808, 1528, 18), (878, 1544, 16))
  for n in nucs { circ(n.at(0), n.at(1), n.at(2), fill: rgb("#6a48a8"), stroke: rgb("#4a2c80"), sw: 0.8pt) }
  T(1012, 1542, [8], size: 11pt, bold: true)

  // 9（底部中央：两个新月形子孢子）
  let cres1 = ((512, 1604), (520, 1548), (546, 1500), (582, 1470), (606, 1478), (592, 1512), (566, 1560), (542, 1602), (522, 1620))
  let cres2 = ((444, 1452), (486, 1420), (540, 1404), (590, 1408), (576, 1432), (532, 1446), (486, 1468), (458, 1470))
  for c in (cres1, cres2) {
    blob(c, fill: rgb("#cabbe8"), stroke: 1pt + rgb("#6a5590"))
  }
  specks(552, 1548, 26, 58, n: 18, col: rgb("#7a5ab0"))
  specks(520, 1438, 52, 16, n: 18, col: rgb("#7a5ab0"))
  T(624, 1610, [9], size: 11pt, bold: true)

  // 10（左下：双核大细胞）
  ell(200, 1396, 104, 98, fill: rgb("#cabbe8"), stroke: rgb("#7a66a0"), sw: 1.2pt)
  ell(196, 1384, 82, 78, fill: rgb("#d6cbec"), stroke: none)
  ell(176, 1382, 24, 32, fill: rgb("#6a48a8"), stroke: rgb("#4a2c80"), sw: 0.8pt, angle: -18deg)
  ell(216, 1402, 22, 30, fill: rgb("#6a48a8"), stroke: rgb("#4a2c80"), sw: 0.8pt, angle: 24deg)
  specks(200, 1396, 86, 82, n: 24, col: rgb("#ece6f8"))
  T(176, 1532, [10], size: 11pt, bold: true)

  // 11（左侧下：两个长条子孢子）
  for g in ((48, 1166, -62deg), (136, 1150, -36deg)) {
    let cx = g.at(0)
    let cy = g.at(1)
    ell(cx, cy, 70, 20, fill: rgb("#cfc4ea"), stroke: rgb("#6a5590"), sw: 1pt, angle: g.at(2))
    ell(cx - 12, cy + 6, 20, 12, fill: rgb("#6a48a8"), stroke: none, angle: g.at(2))
  }
  T(36, 1252, [11], size: 11pt, bold: true)

  // 12（左侧中：长条多核裂殖体）
  blob(((30, 872), (48, 846), (96, 840), (152, 848), (188, 864), (180, 884), (142, 898), (92, 906), (46, 900)),
    fill: rgb("#b9a8e0"), stroke: 1pt + rgb("#5a4478"))
  for k in range(4) { circ(66 + k * 28, 870 + calc.rem(k, 2) * 12, 6, fill: rgb("#5a3a96")) }
  circ(160, 880, 9, fill: rgb("#6a48a8"))
  specks(108, 874, 66, 20, n: 16, col: rgb("#ece6f8"))
  T(20, 972, [12], size: 11pt, bold: true)

  // ===================== 粗红箭头（宿主间传递） =====================
  let red = rgb("#e8686a")
  // 左侧向上粗箭头
  draw.line(P(88, 806), P(88, 698), stroke: 14pt + red)
  draw.line(P(56, 724), P(88, 678), P(120, 724), stroke: 14pt + red, close: false, join: "miter")
  // 右侧向下粗箭头
  draw.line(P(1112, 640), P(1112, 762), stroke: 14pt + red)
  draw.line(P(1080, 736), P(1112, 782), P(1144, 736), stroke: 14pt + red, close: false, join: "miter")

  // ===================== 细黑箭头（1→2→…→12→1） =====================
  open-arrow(((130, 398), (156, 360), (178, 326), (200, 294)), size: 16)
  open-arrow(((368, 168), (392, 150), (418, 136), (442, 126)), size: 16)
  open-arrow(((706, 114), (724, 120), (742, 130), (758, 142)), size: 16)
  open-arrow(((1052, 286), (1074, 316), (1088, 344), (1094, 370)), size: 16)
  open-arrow(((1112, 574), (1112, 608), (1112, 642), (1112, 676)), size: 16)
  open-arrow(((1088, 1056), (1078, 1092), (1060, 1128), (1040, 1158)), size: 16)
  open-arrow(((980, 1352), (944, 1392), (906, 1418), (870, 1426)), size: 16)
  open-arrow(((742, 1516), (712, 1510), (684, 1500), (660, 1488)), size: 16)
  open-arrow(((452, 1466), (428, 1436), (410, 1402), (398, 1368)), size: 16)
  open-arrow(((176, 1270), (152, 1252), (126, 1236), (102, 1224)), size: 16)
  open-arrow(((100, 1108), (96, 1074), (92, 1040), (90, 1006)), size: 16)
})
