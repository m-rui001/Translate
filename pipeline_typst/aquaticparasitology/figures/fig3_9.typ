// =====================================================================
// 图 3.9  四类粘孢子/马拉卡孢子结构模式图
// 原图 1250 x 1308 px；坐标沿用原图像素（左上原点，y 向下）。
// 左上 Myxospore；右上 Actinospore；左下 Bryozoan malacospore；
// 右下 Fish malacospore。全部黑白线描 + 灰色填充。
// =====================================================================
#set page(width: 16cm, height: 16.742cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1308
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center") = draw.content(
  P(x, y), text(size: size, fill: fill, body), anchor: anchor)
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
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.4pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)
#let leader(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt + rgb("#1e1e1e"))

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -16.742cm), fill: white, stroke: none)

  // ===================== (1) Myxospore（左上） =====================
  let outer = ((155, 290), (166, 200), (216, 132), (300, 86), (390, 68), (482, 86), (560, 138), (610, 212), (622, 292), (602, 372), (550, 430), (474, 472), (390, 488), (308, 480), (234, 454), (180, 400), (158, 340))
  blob(outer, fill: white, stroke: 3.2pt + rgb("#1a1a1a"))
  let inner = ((172, 290), (182, 210), (226, 150), (304, 106), (390, 90), (476, 106), (548, 154), (594, 222), (604, 294), (586, 364), (538, 414), (468, 454), (390, 468), (314, 460), (246, 436), (196, 388), (176, 334))
  blob(inner, fill: rgb("#fafafa"), stroke: 1.2pt + rgb("#333333"))
  // 中央纵隔（septulum）
  curve(((368, 88), (382, 200), (392, 300), (398, 400), (402, 482)), stroke: 1.3pt + rgb("#222222"))
  // 两个极囊（圆形，内含盘旋的极丝）
  for cap in ((278, 246, -1), (488, 242, 1)) {
    let cx = cap.at(0)
    let cy = cap.at(1)
    let s = cap.at(2)
    circ(cx, cy, 78, fill: rgb("#f2f2f2"), stroke: rgb("#1e1e1e"), sw: 1.6pt)
    circ(cx, cy, 64, fill: white, stroke: rgb("#333333"), sw: 1.1pt)
    // 盘旋极丝（4 条弯月形条带）
    for k in range(4) {
      let y = cy - 44 + k * 24
      let w = 52 - k * 4
      curve(((cx - w, y + 10), (cx - w * 0.4, y - 6), (cx + w * 0.4, y - 6), (cx + w, y + 10)), stroke: 1.5pt + rgb("#333333"))
      curve(((cx - w + 8, y + 14), (cx - w * 0.3, y + 2), (cx + w * 0.3, y + 2), (cx + w - 8, y + 14)), stroke: 1pt + rgb("#555555"))
    }
    // 顶部斜线（极丝起始）
    draw.line(P(cx - s * 30, cy - 62), P(cx + s * 46, cy - 40), stroke: 1.4pt + rgb("#333333"))
  }
  // 孢原质（下半部灰色叶状）
  blob(((232, 350), (296, 302), (372, 326), (392, 332), (430, 324), (470, 296), (532, 334), (548, 392), (520, 442), (462, 470), (390, 482), (310, 470), (248, 436), (226, 396)),
    fill: rgb("#dcdcdc"), stroke: 1.3pt + rgb("#333333"))
  // 引线与标注
  leader(378, 96, 430, 20)
  T(448, 16, [SL], size: 11pt)
  leader(574, 160, 590, 96)
  T(604, 82, [SV], size: 11pt)
  leader(212, 268, 78, 330)
  T(38, 336, [PC], size: 11pt)
  leader(496, 396, 602, 490)
  T(632, 492, [SP], size: 11pt)
  T(392, 560, [黏孢子], size: 12.5pt)

  // ===================== (2) Actinospore（右上） =====================
  // 整体轮廓：顶锥 + 细长柄 + 基球 + 两条长尾突
  let act = (
    (888, 56), (886, 120), (888, 170), (922, 172), (925, 350), (908, 386), (860, 408), (806, 422), (748, 418),
    (700, 388), (668, 330), (658, 264), (676, 272), (706, 336), (762, 388), (814, 402), (854, 390), (878, 366),
    (882, 410), (900, 452), (930, 476), (966, 472), (996, 446), (1034, 438), (1086, 402), (1140, 342), (1188, 276),
    (1198, 254), (1200, 282), (1160, 358), (1104, 424), (1050, 448), (1000, 452), (974, 440), (968, 410), (966, 356),
    (950, 350), (946, 172), (1000, 172), (1002, 56),
  )
  blob(act, fill: white, stroke: 2.6pt + rgb("#1a1a1a"))
  // 顶锥（灰色，内含 9 个小圆体）
  blob(((888, 56), (888, 170), (940, 170), (985, 170), (1002, 56)), fill: rgb("#e4e4e4"), stroke: 1.2pt + rgb("#333333"))
  for row in range(5) {
    let yy = 76 + row * 19
    for col in range(3) {
      let xx = 914 + col * 24 - (if row <= 1 { 12 } else { 0 })
      if row <= 2 or col == 1 {
        circ(xx, yy, 7, fill: rgb("#f6f6f6"), stroke: rgb("#333333"), sw: 1.1pt)
      }
    }
  }
  // 顶部三片盖细胞（CC）
  for p in ((912, 42, 15, 20, -18deg), (944, 38, 16, 22, 0deg), (976, 42, 15, 20, 18deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt, angle: p.at(4))
  }
  // 两侧极囊（PC）
  ell(884, 58, 14, 20, fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt, angle: -12deg)
  ell(1008, 58, 14, 20, fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt, angle: 12deg)
  // 基部两个小核（VCN）
  circ(898, 408, 10, fill: white, stroke: rgb("#1a1a1a"), sw: 1.5pt)
  circ(984, 416, 10, fill: white, stroke: rgb("#1a1a1a"), sw: 1.5pt)
  // 细附肢（FA）
  blob(((1030, 410), (1046, 372), (1066, 330), (1080, 292), (1088, 296), (1076, 340), (1056, 388), (1042, 418)), fill: white, stroke: 2pt + rgb("#1a1a1a"))
  // 引线与标注
  leader(902, 46, 866, 76)
  T(844, 54, [CC], size: 11pt)
  leader(1016, 50, 1064, 62)
  T(1092, 60, [PC], size: 11pt)
  leader(910, 112, 842, 146)
  T(816, 142, [PB], size: 11pt)
  leader(972, 120, 1040, 144)
  T(1066, 144, [SP], size: 11pt)
  leader(946, 222, 1010, 220)
  T(1036, 220, [SV], size: 11pt)
  leader(1078, 320, 1104, 248)
  T(1122, 242, [FA], size: 11pt)
  leader(990, 430, 1036, 476)
  T(1064, 476, [VCN], size: 11pt)
  T(950, 560, [放线孢子], size: 12.5pt)

  // ===================== (3) Bryozoan malacospore（左下） =====================
  let bry = (
    (300, 660), (340, 650), (378, 666), (390, 702), (412, 722), (468, 722), (504, 682), (538, 660), (572, 670),
    (586, 700), (562, 744), (600, 790), (646, 856), (666, 944), (646, 1036), (606, 1088), (574, 1120), (560, 1152),
    (522, 1170), (478, 1154), (456, 1122), (432, 1108), (400, 1128), (362, 1172), (312, 1192), (258, 1178),
    (232, 1144), (212, 1112), (172, 1124), (140, 1108), (130, 1062), (100, 1012), (56, 1000), (26, 960),
    (30, 900), (48, 842), (70, 792), (100, 752), (140, 722), (182, 692), (232, 672),
  )
  blob(bry, fill: white, stroke: 3.2pt + rgb("#1a1a1a"))
  // 内部灰色区
  blob(((176, 716), (300, 692), (468, 714), (538, 764), (596, 862), (624, 952), (592, 1034), (526, 1088), (420, 1118), (312, 1138), (196, 1102), (128, 1028), (102, 950), (112, 858), (146, 766)),
    fill: rgb("#dcdcdc"), stroke: 1.3pt + rgb("#333333"))
  // 四个球形极囊（上 2 大、下 2 小）
  circ(322, 724, 52, fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt)
  circ(486, 724, 52, fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt)
  circ(262, 806, 45, fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt)
  circ(420, 806, 45, fill: white, stroke: rgb("#1a1a1a"), sw: 1.6pt)
  // 两个大的白色孢原质区（下半）
  blob(((152, 884), (200, 842), (260, 862), (300, 922), (300, 1000), (270, 1036), (210, 1032), (162, 982), (142, 922)),
    fill: white, stroke: 1.5pt + rgb("#222222"))
  blob(((420, 902), (470, 852), (540, 852), (580, 902), (570, 980), (520, 1026), (450, 1016), (412, 962)),
    fill: white, stroke: 1.5pt + rgb("#222222"))
  // 引线与标注
  leader(540, 742, 636, 692)
  T(664, 690, [PC], size: 11pt)
  T(392, 1266, [苔藓虫软孢子], size: 12.5pt)

  // ===================== (4) Fish malacospore（右下） =====================
  let fishm = ((870, 760), (930, 742), (1000, 744), (1050, 772), (1080, 830), (1100, 920), (1118, 1020), (1100, 1110), (1050, 1165), (980, 1190), (910, 1190), (850, 1165), (800, 1110), (786, 1030), (800, 940), (820, 850), (845, 790))
  blob(fishm, fill: white, stroke: 3.2pt + rgb("#1a1a1a"))
  // 顶部一对梨形极囊
  blob(((880, 762), (922, 760), (942, 800), (926, 838), (890, 838), (872, 800)), fill: rgb("#e6e6e6"), stroke: 1.5pt + rgb("#222222"))
  blob(((986, 762), (1028, 764), (1046, 802), (1030, 840), (994, 838), (978, 800)), fill: rgb("#e6e6e6"), stroke: 1.5pt + rgb("#222222"))
  // 中央大灰色区（含两枚孢原质体）
  blob(((842, 940), (880, 880), (950, 856), (1030, 864), (1074, 908), (1086, 980), (1050, 1040), (990, 1068), (920, 1068), (864, 1038), (840, 990)),
    fill: rgb("#d0d0d0"), stroke: 1.6pt + rgb("#222222"))
  blob(((860, 950), (900, 922), (940, 932), (960, 982), (958, 1040), (930, 1072), (890, 1072), (860, 1040), (848, 992)),
    fill: white, stroke: 1.5pt + rgb("#222222"))
  blob(((998, 932), (1040, 930), (1060, 970), (1056, 1030), (1030, 1064), (995, 1060), (978, 1010), (982, 966)),
    fill: white, stroke: 1.5pt + rgb("#222222"))
  // 孢原质内的小核圆
  circ(905, 958, 14, fill: white, stroke: rgb("#222222"), sw: 1.4pt)
  circ(914, 1030, 14, fill: white, stroke: rgb("#222222"), sw: 1.4pt)
  circ(1035, 958, 14, fill: white, stroke: rgb("#222222"), sw: 1.4pt)
  circ(1036, 1028, 14, fill: white, stroke: rgb("#222222"), sw: 1.4pt)
  // 引线与标注
  leader(1036, 802, 1104, 716)
  T(1130, 712, [PC], size: 11pt)
  leader(1062, 952, 1178, 906)
  T(1210, 904, [SP], size: 11pt)
  T(995, 1266, [鱼软孢子], size: 12.5pt)
})
