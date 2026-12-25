// =====================================================================
// 图 6.29 —— 石棺墓平、剖面与随葬品组合（1–15）
// 原图：figures/fig_6.29.jpg（1055×1466）
// 说明：左上为石棺平面（卵石垒砌，附 0–0.5–1 m 比例尺）；
//       中上为墓室平面（石框、人骨、随葬陶器与北向箭头）及下方剖面；
//       右侧与下部依次为陶器 1–5、人形雕像 6、兽形器 7、花形印 8、
//       纺轮 9–11、骨/石器 12–13、印章 14–15（附 0–5 cm 比例尺）。
//       石块与器物均按原图位置以黑白线描重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 1466
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let ink = rgb("#181818")
#let stonec = rgb("#ececec")
#let ln = (paint: ink, thickness: 0.6pt)
#let ln2 = (paint: ink, thickness: 0.4pt)

// 卵石：不规则闭合多边形（灰白填充 + 淡阴影）
#let stone(cx, cy, rx, ry, seed: 1, fill: stonec) = {
  let pts = ()
  for k in range(10) {
    let a = k * 36deg
    let r1 = 1 + 0.16 * calc.sin(k * 2.1 + seed * 1.3)
    let r2 = 1 + 0.13 * calc.cos(k * 1.7 + seed * 2.3)
    pts.push(P(cx + rx * r1 * calc.cos(a), cy + ry * r2 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: ink, thickness: 0.6pt))
  // 内部淡影弧
  draw.line(P(cx - rx * 0.4, cy - ry * 0.2), P(cx - rx * 0.1, cy - ry * 0.5),
    P(cx + rx * 0.2, cy - ry * 0.3), stroke: (paint: rgb("#b8b8b8"), thickness: 0.35pt))
  // 点状阴影
  for i in range(4) {
    let a = i * 90deg + seed * 1deg
    draw.circle(P(cx + rx * 0.35 * calc.cos(a), cy + ry * 0.3 * calc.sin(a)), radius: 0.9 * u,
      fill: rgb("#a8a8a8"), stroke: none)
  }
}

// 编号
#let no(x, y, s) = draw.content(P(x, y), text(size: 9pt)[#s], anchor: "center")
// 比例尺
#let sbar(x0, y0, x1, labels: (), ticks: 4, ticklen: 7) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: (paint: ink, thickness: 1pt))
  for k in range(ticks + 1) {
    let xx = x0 + (x1 - x0) * k / ticks
    draw.line(P(xx, y0 - ticklen), P(xx, y0 + ticklen), stroke: (paint: ink, thickness: 0.8pt))
  }
  for (k, s) in labels {
    let xx = x0 + (x1 - x0) * k / ticks
    draw.content(P(xx, y0 - ticklen - 9), text(size: 7pt)[#s], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：石棺平面（卵石铺满的椭圆坑） =================
  // 外缘散点（土质点状）
  for i in range(40) {
    let a = (i * 37) * 1deg
    let r = 1.02 + 0.06 * calc.sin(i * 1.7)
    draw.circle(P(170 + 142 * r * calc.cos(a), 250 + 195 * r * calc.sin(a)), radius: 1.2 * u,
      fill: rgb("#9a9a9a"), stroke: none)
  }
  // 外圈卵石
  for i in range(22) {
    let a = i * 360deg / 22 + 8deg
    let rx = 132 * (1 + 0.08 * calc.sin(i * 1.9))
    let ry = 190 * (1 + 0.06 * calc.cos(i * 2.3))
    stone(170 + rx * calc.cos(a), 250 + ry * calc.sin(a), 26 + 6 * calc.sin(i * 1.3),
      20 + 5 * calc.cos(i * 1.7), seed: i + 1)
  }
  // 内部充填卵石（自上而下若干块，大石居中）
  for (cx, cy, rx, ry, sd) in (
    (120, 108, 30, 22, 30), (190, 96, 34, 24, 31), (250, 118, 28, 24, 32),
    (86, 160, 30, 26, 33), (164, 156, 46, 30, 34), (236, 176, 34, 26, 35),
    (70, 232, 30, 26, 36), (130, 214, 34, 26, 37), (206, 240, 40, 28, 38),
    (262, 240, 26, 24, 39), (82, 302, 32, 26, 40), (140, 290, 38, 28, 41),
    (210, 310, 34, 26, 42), (252, 322, 24, 22, 43), (64, 366, 28, 26, 44),
    (118, 372, 34, 28, 45), (176, 386, 32, 26, 46), (232, 388, 28, 24, 47),
    (154, 338, 46, 34, 48), (198, 344, 30, 28, 49), (104, 258, 44, 24, 50),
  ) { stone(cx, cy, rx, ry, seed: sd) }
  // 比例尺 0 0.5 1m
  sbar(62, 498, 178, labels: ((0, "0"), (2, "0.5"), (4, "1m")), ticks: 4, ticklen: 8)

  // ================= 中上：墓室平面（石框 + 人骨） =================
  // 北向箭头
  draw.line(P(462, 56), P(462, 16), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(462, 16), P(474, 40), P(462, 32), P(450, 40), close: true, fill: ink, stroke: none)
  draw.content(P(444, 22), text(size: 7pt)[N], anchor: "center")
  // 土色点状（墓外缘）
  for i in range(50) {
    let a = i * 33deg
    draw.circle(P(505 + 198 * calc.cos(a), 292 + 236 * calc.sin(a)), radius: 1.2 * u,
      fill: rgb("#9a9a9a"), stroke: none)
  }
  // 周圈大石（墓框）
  for i in range(24) {
    let a = i * 360deg / 24 + 4deg
    let rx = 184 * (1 + 0.07 * calc.sin(i * 1.7))
    let ry = 222 * (1 + 0.05 * calc.cos(i * 2.1))
    stone(505 + rx * calc.cos(a), 292 + ry * calc.sin(a), 36 + 8 * calc.sin(i * 1.4),
      28 + 6 * calc.cos(i * 1.8), seed: i + 60)
  }
  // 墓室内部轮廓（窄长圆角矩形）
  draw.line(P(424, 132), P(470, 112), P(540, 110), P(590, 126), P(606, 200), P(612, 320),
    P(600, 420), P(560, 470), P(500, 490), P(440, 470), P(408, 410), P(402, 300), P(404, 200),
    close: true, fill: rgb("#f6f6f6"), stroke: ln)
  // 随葬器（深色圆与圆点）
  draw.circle(P(492, 152), radius: 16 * u, fill: rgb("#3e3e3e"), stroke: ln)
  draw.circle(P(506, 160), radius: 9 * u, fill: rgb("#c8c8c8"), stroke: ln)
  draw.circle(P(486, 212), radius: 9 * u, fill: rgb("#4a4a4a"), stroke: ln)
  // 人骨：头骨
  draw.circle(P(512, 256), radius: 22 * u, fill: white, stroke: ln)
  draw.circle(P(504, 250), radius: 4 * u, fill: white, stroke: ln2)
  draw.circle(P(520, 250), radius: 4 * u, fill: white, stroke: ln2)
  draw.line(P(508, 270), P(522, 270), stroke: ln2)
  // 肋骨（成对弧线）
  for k in range(6) {
    let y = 286 + k * 12
    draw.line(P(494, y), P(482 - k * 1.5, y + 8), P(486, y + 16), stroke: ln2)
    draw.line(P(518, y), P(534 + k * 1.5, y + 8), P(528, y + 16), stroke: ln2)
  }
  // 脊柱
  draw.line(P(506, 276), P(506, 380), stroke: (paint: ink, thickness: 1.4pt))
  // 上肢（屈于胸前）
  draw.line(P(470, 282), P(446, 310), P(470, 340), P(494, 330), stroke: ln)
  draw.line(P(546, 286), P(566, 316), P(548, 352), P(524, 342), stroke: ln)
  // 骨盆
  draw.line(P(484, 372), P(506, 366), P(530, 374), P(526, 396), P(506, 402), P(486, 394), close: true,
    fill: white, stroke: ln)
  // 下肢（伸展、交叠于底）
  draw.line(P(494, 402), P(478, 450), P(466, 480), stroke: ln)
  draw.line(P(518, 402), P(530, 452), P(526, 486), stroke: ln)
  draw.line(P(470, 484), P(466, 492), stroke: ln)
  draw.line(P(528, 488), P(528, 496), stroke: ln)
  // 剖面线标记（左右括号）
  draw.line(P(388, 208), P(404, 208), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(388, 204), P(388, 212), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(400, 204), P(400, 212), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(672, 210), P(690, 210), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(672, 206), P(672, 214), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(684, 206), P(684, 214), stroke: (paint: ink, thickness: 1.2pt))

  // ================= 墓室剖面（盖石与侧石） =================
  for i in range(60) {
    draw.circle(P(384 + calc.rem(i * 53, 340), 636 + calc.rem(i * 17, 22)), radius: 1 * u, fill: rgb("#8a8a8a"), stroke: none)
  }
  // 盖石（扁平石块，水平排列）
  for (cx, cy, rx, ry, sd) in (
    (412, 566, 34, 14, 80), (474, 560, 34, 14, 81), (540, 558, 30, 14, 82), (600, 560, 34, 14, 83),
    (660, 566, 32, 14, 84),
  ) { stone(cx, cy, rx, ry, seed: sd, fill: rgb("#e4e4e4")) }
  // 侧石（左右竖立大石，带斜线阴影）
  for (cx, cy, rx, ry, sd) in (
    (432, 616, 22, 34, 90), (470, 622, 16, 30, 91), (540, 620, 30, 36, 92),
    (600, 620, 18, 30, 93), (652, 616, 22, 34, 94),
  ) { stone(cx, cy, rx, ry, seed: sd, fill: rgb("#e8e8e8")) }
  // 剖面石块内部斜线
  for (cx, cy, r) in ((432, 618, 16), (470, 622, 12), (540, 620, 22), (652, 618, 16)) {
    for k in range(4) { draw.line(P(cx - r + k * 8, cy + 20), P(cx - r + 12 + k * 8, cy - 20), stroke: ln2) }
  }
  // 地面横线
  draw.line(P(396, 628), P(440, 632), P(530, 626), P(620, 632), P(690, 628), stroke: ln)

  // ================= 右侧陶器 1、2、3 =================
  // 1：彩绘高足杯（黑口沿 + 螺旋/三角纹带）
  let p1 = ((878, 42), (980, 42), (976, 70), (950, 90), (940, 130), (934, 210), (940, 240),
    (920, 252), (884, 250), (880, 238), (900, 222), (904, 140), (894, 96), (880, 70))
  draw.line(..p1.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.rect(P(878, 42), P(980, 64), fill: ink, stroke: none)
  // 纹带：四格（螺旋-三角-螺旋）
  draw.line(P(882, 78), P(978, 78), stroke: ln)
  draw.line(P(882, 96), P(976, 96), stroke: ln)
  for (cx, cy, r) in ((902, 86, 12), (960, 86, 12)) {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: ln)
    draw.circle(P(cx, cy), radius: 5 * u, fill: white, stroke: ln2)
  }
  draw.line(P(928, 74), P(936, 98), P(942, 82), P(926, 96), close: true, fill: ink, stroke: none)
  draw.rect(P(880, 100), P(978, 124), fill: ink, stroke: none)
  draw.line(P(880, 126), P(976, 126), stroke: ln)
  no(858, 244, "1")

  // 2：高杯（黑带 + 山羊与波浪线）
  let p2 = ((862, 300), (956, 300), (952, 326), (930, 344), (924, 390), (920, 446),
    (924, 470), (900, 484), (872, 482), (870, 470), (888, 456), (892, 390), (878, 342), (864, 322))
  draw.line(..p2.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.rect(P(862, 300), P(956, 318), fill: ink, stroke: none)
  draw.line(P(866, 334), P(954, 334), stroke: ln)
  draw.line(P(866, 364), P(950, 364), stroke: ln)
  // 山羊（简笔）与弧线
  draw.line(P(886, 348), P(898, 340), P(912, 348), P(906, 360), P(890, 358), close: true, stroke: ln)
  draw.line(P(892, 358), P(890, 368), stroke: ln); draw.line(P(904, 358), P(906, 368), stroke: ln)
  draw.line(P(934, 350), P(944, 342), P(952, 348), P(946, 358), stroke: ln)
  draw.line(P(930, 342), P(938, 330), stroke: ln); draw.line(P(934, 330), P(942, 342), stroke: ln)
  draw.rect(P(866, 366), P(952, 392), fill: ink, stroke: none)
  no(858, 450, "2")

  // 3：扁圆罐（折线/竖条/点带）
  let p3 = ((844, 520), (928, 520), (992, 540), (1014, 580), (1010, 626), (984, 664),
    (930, 688), (862, 690), (824, 664), (834, 620), (860, 574), (836, 548))
  draw.line(..p3.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  draw.line(P(844, 524), P(928, 524), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(866, 566), P(992, 566), stroke: ln)
  // 折线纹
  for k in range(4) { draw.line(P(880 + k * 26, 548), P(894 + k * 26, 530), P(908 + k * 26, 552), stroke: ln2) }
  // 竖条带
  for k in range(3) { draw.rect(P(934 + k * 14, 534), P(942 + k * 14, 560), fill: ink, stroke: none) }
  // 下部黑带与虚线
  draw.rect(P(830, 676), P(1004, 692), fill: ink, stroke: none)
  draw.line(P(944, 620), P(944, 676), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 3pt)))
  no(852, 640, "3")

  // ================= 4：折腹彩陶碗（眼纹） =================
  let p4 = ((28, 628), (78, 624), (140, 640), (206, 668), (262, 700), (286, 706),
    (280, 736), (250, 772), (190, 804), (120, 818), (70, 806), (44, 760), (28, 690))
  draw.line(..p4.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 两枚大眼纹（圆形 + 内部三角/斜线）
  for (cx, cy, r) in ((96, 716, 44), (232, 724, 40)) {
    draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: ink, thickness: 4pt))
    draw.circle(P(cx, cy), radius: (r - 12) * u, fill: white, stroke: ln)
    // 眼内三角形
    draw.line(P(cx - 16, cy - 12), P(cx, cy - 18), P(cx + 16, cy - 12), P(cx + 12, cy + 14),
      P(cx, cy + 20), P(cx - 12, cy + 14), close: true, fill: white, stroke: ln)
    draw.line(P(cx - 8, cy - 4), P(cx + 8, cy - 4), P(cx + 6, cy + 8), P(cx - 6, cy + 8), close: true,
      fill: ink, stroke: none)
  }
  // 中部三角与折线
  draw.line(P(152, 666), P(176, 650), P(196, 670), stroke: ln)
  draw.line(P(146, 770), P(176, 752), P(200, 772), stroke: ln)
  draw.line(P(150, 744), P(190, 740), stroke: ln2)
  draw.rect(P(60, 786), P(200, 800), fill: ink, stroke: none)
  draw.line(P(240, 764), P(272, 736), stroke: (paint: ink, thickness: 3pt))
  no(246, 828, "4")

  // ================= 6：人形雕像 =================
  let f6 = ((352, 704), (382, 696), (406, 704), (416, 728), (408, 756), (396, 772),
    (398, 804), (392, 842), (370, 848), (352, 840), (344, 800), (348, 764), (338, 740), (340, 716))
  draw.line(..f6.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  // 头面部（大鼻、眼、卷发纹）
  draw.line(P(372, 720), P(378, 742), P(366, 742), stroke: ln)
  draw.circle(P(356, 722), radius: 4 * u, fill: white, stroke: ln)
  draw.circle(P(394, 722), radius: 4 * u, fill: white, stroke: ln)
  for k in range(4) { draw.line(P(350 + k * 6, 706), P(354 + k * 6, 716), stroke: ln2) }
  for k in range(4) { draw.line(P(392 + k * 6, 706), P(396 + k * 6, 716), stroke: ln2) }
  // 躯干黑色三角与竖纹
  draw.line(P(364, 770), P(378, 786), P(392, 768), close: true, fill: ink, stroke: none)
  for k in range(3) { draw.line(P(354 + k * 14, 790), P(356 + k * 14, 830), stroke: ln2) }
  no(426, 846, "6")

  // 比例尺 0 5 10 cm
  sbar(512, 700, 690, labels: ((0, "0"), (2, "5"), (4, "10 cm")), ticks: 4, ticklen: 6)

  // ================= 8：花形印 & 9：纺轮（上/下视图） =================
  // 8 花形印
  let ro = 36
  let rose = ()
  for k in range(10) {
    let a = (k * 36 - 90) * 1deg
    let r = if calc.even(k) { ro } else { ro * 0.55 }
    rose.push(P(248 + r * calc.cos(a), 968 + r * calc.sin(a)))
  }
  draw.line(..rose, close: true, fill: rgb("#f2f2f2"), stroke: ln)
  draw.circle(P(248, 968), radius: 10 * u, fill: white, stroke: ln)
  no(256, 1028, "8")
  // 8 上方：侧视图（起伏的石化物）
  draw.line(P(206, 912), P(220, 900), P(240, 910), P(256, 898), P(272, 910), P(288, 902),
    P(296, 922), P(280, 940), P(240, 944), P(210, 936), P(200, 924), close: true, fill: rgb("#e8e8e8"), stroke: ln)
  // 9：纺轮（黑环 + 下视图圆盘）
  draw.circle(P(76, 962), radius: 34 * u, fill: rgb("#2a2a2a"), stroke: ln)
  draw.circle(P(76, 962), radius: 18 * u, fill: white, stroke: ln)
  draw.line(P(40, 962), P(112, 962), stroke: (paint: rgb("#ffffff"), thickness: 2pt))
  draw.circle(P(76, 1024), radius: 36 * u, fill: white, stroke: ln)
  draw.circle(P(76, 1024), radius: 10 * u, fill: white, stroke: ln)
  draw.line(P(76, 990), P(76, 1012), stroke: (paint: ink, thickness: 0.3pt, dash: (2pt, 2pt)))
  no(116, 1044, "9")

  // ================= 7：兽形陶器（三视图） =================
  // 侧视图（角/耳 + 四足躯体）
  let a7 = ((416, 914), (438, 902), (470, 906), (492, 924), (506, 916), (524, 896),
    (548, 886), (572, 892), (580, 912), (566, 932), (548, 944), (540, 964), (536, 976),
    (516, 976), (512, 948), (482, 944), (460, 960), (454, 974), (436, 970), (432, 944), (414, 932))
  draw.line(..a7.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  for k in range(5) { draw.line(P(462 + k * 9, 912), P(468 + k * 9, 942), stroke: ln2) }
  draw.circle(P(560, 908), radius: 3.5 * u, fill: ink, stroke: none)
  // 俯视图（管状开口）
  draw.line(P(586, 900), P(628, 890), P(650, 908), P(652, 1000), P(628, 1016), P(590, 1006),
    P(580, 946), close: true, fill: white, stroke: ln)
  draw.line(P(594, 900), P(636, 892), stroke: ln)
  draw.line(P(606, 930), P(608, 990), stroke: ln2)
  // 底面/端视图（流口张开）
  draw.line(P(434, 1026), P(470, 1010), P(520, 1012), P(556, 1030), P(580, 1046), P(540, 1050),
    P(516, 1034), P(490, 1048), P(462, 1052), P(446, 1040), close: true, fill: white, stroke: ln)
  draw.line(P(462, 1030), P(500, 1022), P(536, 1036), stroke: ln2)
  no(512, 1028, "7")

  // ================= 5：大足彩陶罐 =================
  let p5 = ((748, 772), (808, 756), (880, 752), (956, 760), (1004, 780), (1018, 768),
    (1034, 792), (1032, 816), (1010, 840), (1014, 888), (1006, 940), (980, 990), (940, 1022),
    (890, 1034), (842, 1020), (896, 1020), (920, 1010), (880, 1034), (826, 1022), (796, 980),
    (780, 930), (776, 880), (784, 840), (760, 812), (748, 788))
  // 用简化的球腹 + 高足轮廓重绘
  draw.line(P(752, 782), P(800, 764), P(880, 756), P(960, 766), P(1010, 788), P(1016, 800),
    P(1006, 826), P(1010, 880), P(1000, 940), P(970, 990), P(920, 1020), P(880, 1028),
    P(840, 1020), P(796, 988), P(774, 940), P(766, 880), P(770, 826), P(752, 800),
    close: true, fill: white, stroke: ln)
  // 颈部黑带与折线/斜线/齿纹带
  draw.rect(P(752, 782), P(1012, 806), fill: ink, stroke: none)
  // 上部三角齿与网纹
  for k in range(9) {
    let x = 780 + k * 22
    draw.line(P(x, 826), P(x + 10, 812), P(x + 20, 826), stroke: ln2)
  }
  for k in range(12) {
    let x = 770 + k * 20
    draw.line(P(x, 830), P(x + 8, 856), stroke: ln2)
  }
  // 中部斜线带（中央白色三角留白 + 两侧斜纹）
  draw.line(P(768, 862), P(1010, 862), stroke: ln)
  draw.line(P(768, 884), P(1010, 884), stroke: ln)
  for k in range(8) {
    draw.line(P(790 + k * 28, 862), P(804 + k * 28, 884), stroke: ln2)
    draw.line(P(804 + k * 28, 862), P(790 + k * 28, 884), stroke: ln2)
  }
  draw.line(P(876, 858), P(906, 858), P(910, 888), P(872, 888), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(880 + k * 10, 864), P(880 + k * 10, 882), stroke: ink, thickness: 1.4pt) }
  // 横向黑带
  draw.rect(P(770, 890), P(1008, 920), fill: ink, stroke: none)
  // 下腹留白
  // 高足（黑底 + 白色竖槽）
  draw.line(P(820, 1022), P(810, 1082), P(850, 1092), P(930, 1092), P(950, 1080), P(940, 1022),
    close: true, fill: ink, stroke: none)
  // 白色竖槽
  for (x0, x1) in ((830, 848), (852, 876), (880, 898), (904, 926)) {
    draw.line(P(x0, 1030), P(x0 + 2, 1090), P(x1, 1090), P(x1 - 2, 1030), close: true, fill: white, stroke: none)
  }
  draw.line(P(812, 1082), P(850, 1094), P(930, 1094), P(952, 1082), stroke: ln)
  no(742, 1092, "5")

  // ================= 10、11：纺轮/石片（正、背视图） =================
  // 10：两瓣黑色斑块 + 下部长条
  draw.line(P(344, 1120), P(372, 1098), P(414, 1100), P(430, 1124), P(456, 1104), P(494, 1108),
    P(504, 1132), P(486, 1160), P(448, 1164), P(424, 1144), P(392, 1152), P(356, 1148), close: true,
    fill: rgb("#202020"), stroke: ln)
  draw.line(P(414, 1100), P(430, 1124), P(424, 1144), P(432, 1120), close: true, fill: white, stroke: none)
  draw.line(P(410, 1104), P(420, 1136), stroke: (paint: rgb("#e0e0e0"), thickness: 1.6pt))
  // 下视图（长椭圆 + 孔）
  draw.line(P(320, 1190), P(352, 1168), P(420, 1162), P(480, 1176), P(502, 1200), P(484, 1224),
    P(410, 1240), P(350, 1232), close: true, fill: white, stroke: ln)
  draw.circle(P(418, 1200), radius: 20 * u, fill: white, stroke: ln)
  draw.circle(P(418, 1200), radius: 20 * u, fill: none, stroke: (paint: ink, thickness: 0.5pt))
  no(528, 1246, "10")
  // 11：梯形黑色 + 圆环
  draw.line(P(556, 1112), P(644, 1088), P(652, 1100), P(624, 1186), P(596, 1192), P(568, 1184),
    P(552, 1124), close: true, fill: rgb("#202020"), stroke: ln)
  draw.circle(P(594, 1230), radius: 46 * u, fill: white, stroke: ln)
  draw.circle(P(594, 1230), radius: 22 * u, fill: white, stroke: ln)
  draw.line(P(594, 1186), P(594, 1208), stroke: (paint: ink, thickness: 0.3pt, dash: (2pt, 2pt)))
  no(672, 1266, "11")

  // ================= 12：骨/石尖状器（两侧视图） =================
  for (dx, flip) in ((0, 1), (56, -1)) {
    let x0 = 762 + dx
    draw.line(P(x0, 1108), P(x0 + 18, 1086), P(x0 + 34, 1100), P(x0 + 38, 1140),
      P(x0 + 34, 1192), P(x0 + 14, 1210), P(x0 + 4, 1192), P(x0 - 2, 1150), close: true,
      fill: white, stroke: ln)
    // 刃部斜线
    for k in range(5) { draw.line(P(x0 + 6 + k * 5, 1112), P(x0 + 5 + k * 5, 1138), stroke: ln2) }
    draw.line(P(x0 + 10, 1112), P(x0 + 12, 1200), stroke: ln2)
    draw.line(P(x0 + 20, 1110), P(x0 + 24, 1204), stroke: ln2)
  }
  no(808, 1228, "12")

  // ================= 13：石斧/凿（三视图） =================
  // 正视：长条带刃
  draw.line(P(902, 1090), P(924, 1060), P(944, 1074), P(956, 1130), P(966, 1190), P(958, 1240),
    P(932, 1262), P(908, 1240), P(898, 1180), close: true, fill: white, stroke: ln)
  for k in range(8) { draw.line(P(910 + k, 1120 + k * 14), P(930 + k, 1116 + k * 14), stroke: ln2) }
  // 侧视：窄长条
  draw.line(P(980, 1088), P(1002, 1062), P(1020, 1074), P(1030, 1130), P(1036, 1220),
    P(1024, 1262), P(1000, 1240), P(988, 1170), close: true, fill: white, stroke: ln)
  draw.line(P(1002, 1090), P(1008, 1230), stroke: ln2)
  draw.line(P(1014, 1080), P(1020, 1224), stroke: ln2)
  // 顶部绑缚虚线
  draw.line(P(902, 1096), P(940, 1080), P(986, 1092), stroke: (paint: ink, thickness: 0.4pt, dash: (2pt, 2pt)))
  no(942, 1264, "13")

  // ================= 底部左侧框：印章 14、15 + 0–5 cm 比例尺 =================
  draw.rect(P(4, 1272), P(232, 1460), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  // 14：顶面半球黑 + 印面（放射状星纹）
  draw.line(P(30, 1316), P(46, 1296), P(76, 1294), P(88, 1310), P(78, 1326), P(42, 1328), close: true,
    fill: rgb("#202020"), stroke: ln)
  draw.circle(P(60, 1380), radius: 40 * u, fill: white, stroke: ln)
  draw.circle(P(60, 1380), radius: 32 * u, fill: none, stroke: ln2)
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(60, 1380), P(60 + 30 * calc.cos(a), 1380 + 30 * calc.sin(a)), stroke: ln2)
  }
  draw.circle(P(60, 1380), radius: 10 * u, fill: white, stroke: ln)
  no(112, 1408, "14")
  // 15：顶面半球黑 + 印面（两只对称动物）
  draw.line(P(128, 1316), P(146, 1294), P(180, 1294), P(194, 1312), P(184, 1328), P(140, 1328), close: true,
    fill: rgb("#202020"), stroke: ln)
  draw.circle(P(158, 1380), radius: 42 * u, fill: white, stroke: ln)
  draw.circle(P(158, 1398), radius: 16 * u, fill: white, stroke: ln2)
  for sgn in (-1, 1) {
    let bx = 158 + sgn * 22
    draw.line(P(bx, 1370), P(bx + sgn * 10, 1362), P(bx + sgn * 14, 1376), P(bx + sgn * 6, 1390),
      P(bx - sgn * 8, 1388), close: true, fill: white, stroke: ln)
  }
  no(206, 1408, "15")
  // 比例尺 0 5 cm.
  let sx0 = 26
  let sy = 1436
  for k in range(5) {
    draw.rect(P(sx0 + k * 17, sy), P(sx0 + (k + 1) * 17, sy + 8),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx0 - 8, sy + 4), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * 17 + 22, sy + 4), text(size: 8pt)[5 cm.], anchor: "center")
})
