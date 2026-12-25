// =====================================================================
// 图 10.3 —— 苏萨（Suse）城址自原史时代至新埃兰时期的考古地图
// 原图：figures/fig_10.3.jpg（1041×1489）；法文原图，选自《Atlas historique
//       du Proche-Orient ancien》，© Clélia Paladre, François Bridey et Martin Sauvage。
// 说明：底图为土丘等高线（浅赭色），左上为 Chaour 河（蓝色）；
//       Apadana、Acropole、Ville Royale、Donjon 等发掘区与各 chantier、
//       Maison、Temple、Château、Musée 等标注；彩色方块/三角表示不同时期
//       遗存与墓葬；左下为出土地点 A–K 清单与图例；右下指北针与 0–100 m 比例尺。
//       地形等高线、城墙与建筑平面以简化矢量示意重绘，文字、符号、颜色与布局照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 1489
#let u = 17.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 17.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

// ---------------- 颜色 ----------------
#let sand = rgb("#ece3c4")
#let contour = rgb("#d9d0a5")
#let river = rgb("#bfe8f7")
#let riverln = rgb("#7fc3dd")
#let brown = rgb("#8f2a2a")
#let orange = rgb("#f39a1e")
#let red = rgb("#e51b23")
#let violet = rgb("#c07fc8")
#let cyan = rgb("#27b7e8")
#let green = rgb("#109e4b")
#let lilac = rgb("#9a9ad8")
#let greyb = rgb("#b3afa0")
#let purple = rgb("#6a3f8a")

// ---------------- 文字 helper ----------------
#let T(x, y, s, anchor: "center", sz: 8.6pt, col: black, style: "normal", weight: "regular") = {
  draw.content(P(x, y), text(size: sz, fill: col, style: style, weight: weight)[#s], anchor: anchor)
}
// 彩色的方形/三角形符号（legacy: "sq" | "tri"）
#let sym(x, y, col, kind: "sq", r: 5) = {
  if kind == "sq" {
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: col, stroke: none)
  } else {
    draw.line(close: true, P(x - r, y + r), P(x + r, y + r), P(x, y - r), fill: col, stroke: none)
  }
}
// 一组按行排列的「方块 + 三角」符号簇
#let cluster(x, y0, rows, cols, dy: 14) = {
  for i in range(rows) {
    sym(x, y0 + i * dy, cols.at(i), kind: "sq")
    sym(x + 20, y0 + i * dy, cols.at(i), kind: "tri")
  }
}
// 等高线（平滑折线闭合）
#let loop(pts, col: contour, th: 0.55pt) = {
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th))
}
// 多段线（等高线/水系）
#let poly(pts, col: contour, th: 0.55pt, close: false, fill: none) = {
  draw.line(close: close, ..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: (paint: col, thickness: th))
}
// 细小的建筑墙线/平面块
#let planrect(x0, y0, x1, y1, col, th, fill: none) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: (paint: col, thickness: th))
}

#context canvas({
  // 满幅底色（沙黄色地图底）
  draw.rect(P(0, 0), P(W, H), fill: sand, stroke: none)
  // 地图外框
  draw.rect(P(5, 4), P(1037, 1485), fill: none, stroke: (paint: black, thickness: 0.9pt))

  // ==================== 地形等高线（简化） ====================
  // 土丘外圈
  loop(((175, 160), (215, 95), (300, 55), (430, 40), (560, 45), (660, 80), (760, 70),
    (840, 110), (920, 120), (985, 180), (1005, 280), (990, 400), (1010, 520),
    (1005, 650), (960, 780), (975, 900), (940, 1010), (900, 1120), (880, 1230),
    (840, 1330), (790, 1420), (720, 1460), (650, 1440), (600, 1380), (520, 1330),
    (430, 1260), (350, 1200), (260, 1130), (180, 1050), (120, 950), (90, 830),
    (75, 700), (110, 570), (95, 440), (130, 320), (140, 230)))
  // 内圈等高线（数道）
  loop(((240, 250), (280, 180), (360, 140), (460, 110), (560, 120), (650, 150), (740, 140),
    (820, 175), (890, 190), (945, 260), (950, 380), (930, 500), (950, 640), (910, 760),
    (900, 900), (860, 1020), (840, 1150), (770, 1290), (700, 1370), (640, 1380),
    (600, 1310), (520, 1250), (440, 1190), (360, 1110), (280, 1040), (220, 950),
    (170, 830), (150, 700), (190, 560), (165, 430), (200, 320)))
  loop(((300, 300), (340, 250), (430, 220), (540, 235), (650, 230), (760, 220),
    (840, 260), (880, 340), (860, 450), (880, 580), (840, 700), (830, 830), (800, 960),
    (760, 1090), (700, 1250), (650, 1310), (600, 1260), (540, 1200), (460, 1150),
    (380, 1060), (310, 990), (250, 880), (210, 760), (230, 620), (210, 470), (240, 370)))
  // 局部小丘/台地曲线
  loop(((330, 330), (370, 290), (440, 285), (500, 300), (520, 350), (500, 410), (440, 440), (370, 430), (335, 385)))
  loop(((115, 640), (160, 610), (240, 605), (310, 625), (335, 680), (325, 750), (280, 800),
    (210, 820), (140, 810), (105, 760), (100, 700)))
  loop(((360, 640), (420, 600), (540, 585), (680, 590), (800, 610), (860, 660), (875, 750),
    (860, 840), (820, 930), (740, 990), (650, 1020), (540, 1020), (430, 990), (370, 920), (350, 820), (350, 720)))
  loop(((420, 700), (480, 650), (600, 630), (720, 650), (780, 710), (790, 800), (760, 880),
    (680, 930), (560, 940), (470, 910), (420, 850), (410, 770)))
  loop(((490, 150), (540, 120), (610, 125), (650, 160), (640, 210), (590, 235), (530, 225), (495, 195)))
  loop(((650, 380), (710, 360), (790, 375), (830, 420), (815, 480), (760, 505), (690, 490), (655, 445)))
  loop(((690, 1330), (740, 1300), (810, 1310), (840, 1360), (820, 1420), (760, 1440), (700, 1410), (680, 1365)))
  // 若干随形等高线（左侧及下方）
  loop(((30, 300), (70, 280), (100, 300), (95, 360), (60, 380), (30, 360)))
  loop(((20, 900), (70, 880), (120, 910), (125, 990), (80, 1020), (30, 1000)))
  loop(((130, 1100), (180, 1070), (240, 1100), (250, 1180), (200, 1220), (140, 1200)))
  loop(((300, 1250), (360, 1220), (440, 1250), (460, 1340), (400, 1400), (320, 1380)))
  loop(((450, 1330), (520, 1300), (600, 1330), (620, 1420), (560, 1470), (480, 1470)))
  loop(((880, 1050), (930, 1030), (980, 1070), (985, 1150), (940, 1200), (890, 1180)))
  loop(((850, 750), (900, 730), (950, 770), (955, 850), (910, 900), (855, 880)))
  // 零散小斑块
  loop(((870, 190), (900, 175), (925, 195), (915, 225), (885, 230)))
  loop(((30, 500), (60, 480), (85, 505), (75, 540), (40, 540)))
  loop(((500, 1080), (540, 1065), (570, 1090), (560, 1130), (520, 1140)))

  // ==================== Chaour 河 ====================
  poly(((60, 0), (105, 0), (150, 22), (200, 34), (196, 54), (146, 74), (124, 110),
    (98, 150), (72, 194), (38, 230), (14, 264), (4, 252), (28, 200), (58, 160), (84, 112),
    (100, 72), (90, 32), (62, 18)), col: riverln, th: 0.7pt, close: true, fill: river)
  // 河道中的箭号（指向下游/左下）
  draw.line(P(46, 152), P(30, 176), stroke: (paint: rgb("#1d6fa5"), thickness: 1.0pt))
  draw.line(P(30, 176), P(35, 165), stroke: (paint: rgb("#1d6fa5"), thickness: 1.0pt))
  draw.line(P(30, 176), P(42, 170), stroke: (paint: rgb("#1d6fa5"), thickness: 1.0pt))
  draw.content(P(72, 118), text(size: 8.5pt, fill: rgb("#1d6fa5"), rotate(-58deg, reflow: true)[沙乌尔]), anchor: "center")
  // 河名（沿河竖排）
  draw.line(P(52, 62), P(44, 48), stroke: (paint: rgb("#1d6fa5"), thickness: 0.8pt))

  // ==================== 标题框 ====================
  draw.line(close: true, P(498, 4), P(1037, 4), P(1037, 83), P(498, 83),
    fill: rgb("#f3ecd8"), stroke: (paint: black, thickness: 0.9pt))
  T(1026, 19, "古代近东历史地图集", anchor: "east", sz: 8.6pt)
  T(1026, 46, "苏萨城 的 早王朝 à  période 新埃兰", anchor: "east", sz: 8.8pt, weight: "bold")
  T(1026, 69, "© Clélia Paladre、François Bridey 与 Martin Sauvage", anchor: "east", sz: 8.6pt)

  // ==================== 北部：Chantier Ghirshman 24 ====================
  // 弧形分布的褐色短墙段（简化示意）
  let arcs = ((352, 168, 366, 160), (374, 146, 388, 140), (398, 132, 412, 128),
    (422, 126, 438, 124), (446, 124, 462, 126), (470, 128, 484, 132),
    (492, 136, 506, 142), (512, 150, 524, 158), (530, 165, 542, 172))
  for (x0, y0, x1, y1) in arcs {
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: brown, thickness: 3.2pt))
  }
  // 中央浅色墙基与蓝/紫方块
  planrect(480, 122, 498, 155, rgb("#c8a67a"), 1.0pt)
  draw.line(P(486, 124), P(486, 152), stroke: (paint: rgb("#b08a58"), thickness: 1.0pt))
  draw.line(P(492, 124), P(492, 152), stroke: (paint: rgb("#b08a58"), thickness: 1.0pt))
  sym(471, 123, lilac)
  sym(500, 142, rgb("#3d7fd6"))
  T(545, 187, "发掘区 Ghirshman 24 (Gasche)")

  // ==================== Apadana 台地 ====================
  // 稀疏字母间距的 "A P A D A N A"
  for (i, ch) in ("A", "P", "A", "D", "A", "N", "A").enumerate() {
    T(320 + i * 31, 318, ch, sz: 10pt)
  }
  // 台地台阶线（简化的方框群）
  planrect(370, 305, 470, 360, rgb("#d2c79a"), 0.6pt)
  planrect(395, 330, 450, 395, rgb("#d2c79a"), 0.6pt)
  // 符号簇 + 问号
  cluster(463, 340, 4, (red, orange, rgb("#3d7fd6"), green), dy: 16)
  T(492, 355, "?", sz: 10pt)
  sym(507, 424, lilac); sym(507, 438, rgb("#3d7fd6")); sym(507, 452, cyan); sym(507, 466, cyan)
  // 文字块（五行居中）
  T(533, 352, "宫殿")
  T(533, 371, "王室")
  T(533, 388, "与 sanctuaire")
  T(527, 406, "extérieur")
  T(533, 423, "因舒希纳克 ?")

  // ==================== 中左：Musée 与 Château ====================
  T(75, 469, "博物馆")
  // 倾斜的灰色现代博物馆矩形
  draw.line(close: true, P(126, 470), P(140, 456), P(160, 490), P(146, 504),
    fill: greyb, stroke: (paint: rgb("#8a8778"), thickness: 0.6pt))
  T(155, 568, "城堡")
  // 城堡（灰色不规则块，带等高/坡线）
  draw.line(close: true, P(232, 520), P(244, 500), P(280, 496), P(298, 530), P(300, 570),
    P(288, 590), P(260, 594), P(244, 565), fill: rgb("#8f8c80"), stroke: (paint: rgb("#5e5b52"), thickness: 0.7pt))
  for i in range(4) {
    draw.line(P(244 + i * 12, 508), P(242 + i * 12, 586), stroke: (paint: rgb("#6f6c62"), thickness: 0.45pt))
  }
  sym(256, 540, cyan, r: 5)

  // ==================== 右中：Ville Royale A 与 Maison ====================
  T(690, 478, "拉比比房屋")
  // 紫色建筑平面群（小型平面块与墙线）
  planrect(692, 492, 742, 530, purple, 0.9pt, fill: rgb("#efe7d8"))
  planrect(702, 500, 722, 522, purple, 0.7pt)
  planrect(728, 498, 742, 512, purple, 0.7pt)
  planrect(744, 486, 792, 528, purple, 0.9pt, fill: rgb("#efe7d8"))
  planrect(754, 496, 772, 508, purple, 0.7pt)
  planrect(776, 502, 790, 524, purple, 0.7pt)
  planrect(796, 492, 838, 536, purple, 0.9pt, fill: rgb("#efe7d8"))
  planrect(808, 502, 828, 520, purple, 0.7pt)
  planrect(818, 522, 836, 538, purple, 0.7pt)
  // 平面内的细密隔墙
  for i in range(8) {
    draw.line(P(696 + i * 5, 494), P(696 + i * 5, 528), stroke: (paint: rgb("#b9b3c8"), thickness: 0.4pt))
    draw.line(P(748 + i * 6, 488), P(748 + i * 6, 526), stroke: (paint: rgb("#b9b3c8"), thickness: 0.4pt))
    draw.line(P(800 + i * 5, 494), P(800 + i * 5, 534), stroke: (paint: rgb("#b9b3c8"), thickness: 0.4pt))
  }
  // 建筑群左列彩色方块
  sym(690, 506, violet); sym(690, 520, rgb("#3d7fd6")); sym(690, 534, cyan); sym(690, 548, green)
  // 上方斜向褐色墙带
  draw.line(close: true, P(762, 468), P(850, 476), P(849, 487), P(761, 479),
    fill: brown, stroke: (paint: brown, thickness: 0.8pt))
  for i in range(6) {
    draw.line(P(778 + i * 12, 470), P(778 + i * 12, 480), stroke: (paint: rgb("#d9b9b0"), thickness: 0.5pt))
  }
  T(848, 542, "阿塔鲁-乌克图房屋", anchor: "west", sz: 7.6pt)
  T(700, 566, "王室城发掘区 A (Ghirshman)", sz: 8pt)

  // ==================== 左中：Acropole 与各神庙 ====================
  for (i, ch) in ("A", "C", "R", "O", "P", "O", "L", "E").enumerate() {
    T(92 + i * 28, 650, ch, sz: 10pt)
  }
  // Acropole 建筑平面（橙色/红色细墙线）
  for i in range(7) {
    draw.line(P(100 + i * 10, 686), P(120 + i * 10, 712 - i * 2), stroke: (paint: orange, thickness: 1.0pt))
  }
  for i in range(5) {
    draw.line(P(120, 700 + i * 8), P(175 + i * 4, 700 + i * 8), stroke: (paint: orange, thickness: 0.9pt))
  }
  planrect(150, 676, 190, 712, red, 0.8pt)
  planrect(196, 690, 224, 730, brown, 1.4pt)
  // 神庙（品红/绿色）
  planrect(40, 742, 78, 768, violet, 1.0pt, fill: rgb("#f0e4dc"))
  planrect(160, 724, 196, 748, violet, 1.0pt, fill: rgb("#f0e4dc"))
  planrect(238, 726, 300, 752, violet, 1.0pt, fill: rgb("#f0e4dc"))
  planrect(280, 756, 360, 774, green, 1.0pt, fill: rgb("#e4eed9"))
  // 蓝色/绿色平面块（Acropole 下部）
  for i in range(4) {
    draw.line(P(128 + i * 16, 748), P(128 + i * 16, 780), stroke: (paint: rgb("#2d8fd0"), thickness: 1.0pt))
  }
  for i in range(3) {
    draw.line(P(150, 764 + i * 6), P(230, 764 + i * 6), stroke: (paint: rgb("#2d8fd0"), thickness: 0.9pt))
  }
  // 文字标注
  T(232, 688, "B.", sz: 8.8pt)
  T(330, 713, "发掘区 31 (Ghirshman)")
  T(178, 733, "K.", sz: 8.8pt)
  T(34, 740, "因舒希纳克神庙", anchor: "west", sz: 7.4pt, col: violet)
  T(285, 741, "宁胡尔萨格神庙", sz: 7.4pt, col: violet)
  T(245, 772, "舒特鲁克-纳胡特 II 神庙", anchor: "west", sz: 7.4pt, col: green)
  // 地点字母与三角
  T(130, 770, "A", sz: 8.8pt)
  sym(141, 768, green, kind: "tri", r: 4)
  T(153, 770, "C", sz: 8.8pt)
  T(143, 789, "摩根探沟", sz: 7.6pt)
  T(130, 808, "D", sz: 8.8pt)
  T(152, 819, "E", sz: 8.8pt)
  T(186, 810, "F", sz: 8.8pt)
  T(240, 788, "G", sz: 8.8pt)
  T(230, 813, "H", sz: 8.8pt)
  sym(236, 798, green, kind: "tri", r: 4)
  sym(250, 806, rgb("#3f7fd6"), kind: "tri", r: 4)

  // ==================== Ville Royale 大字 ====================
  for (i, ch) in ("V", "I", "L", "L", "E").enumerate() {
    T(552 + i * 24, 781, ch, sz: 10pt)
  }
  for (i, ch) in ("R", "O", "Y", "A", "L", "E").enumerate() {
    T(572 + i * 24, 808, ch, sz: 10pt)
  }
  // 中部绿色/蓝色小符号簇
  sym(442, 660, green); sym(456, 660, green)
  sym(462, 670, green, kind: "tri", r: 4)
  sym(455, 755, green, kind: "tri", r: 4); sym(455, 767, green, kind: "tri", r: 4)
  sym(500, 790, rgb("#3f7fd6")); sym(512, 790, cyan); sym(524, 790, cyan)
  sym(500, 800, rgb("#3f7fd6"), kind: "tri", r: 4); sym(512, 800, cyan, kind: "tri", r: 4)

  // ==================== 中下部各 chantier ====================
  T(500, 1002, "王室城发掘区 1 (Carter)")
  // 附近符号簇
  cluster(298, 985, 5, (orange, red, lilac, cyan, green), dy: 15)
  cluster(374, 1012, 4, (orange, red, violet, red), dy: 15)
  T(690, 1045, "王室城发掘区 2 (Miroschedji)")
  // Ville Royale 2 附近：绿色圆圈、紫/蓝/绿符号
  draw.circle(P(566, 1092), radius: 6 * L, fill: none, stroke: (paint: green, thickness: 2pt))
  sym(592, 1082, green)
  sym(592, 1094, green)
  sym(510, 1082, green); sym(510, 1094, rgb("#3f7fd6")); sym(510, 1106, cyan)
  T(680, 1120, "王室城发掘区 B (Ghirshman)")
  // 蓝色小平面 + 符号
  planrect(505, 1128, 540, 1160, rgb("#2d8fd0"), 0.8pt)
  for i in range(3) {
    draw.line(P(512 + i * 8, 1130), P(512 + i * 8, 1158), stroke: (paint: rgb("#2d8fd0"), thickness: 0.7pt))
  }
  cluster(528, 1195, 5, (orange, red, lilac, cyan, green), dy: 15)
  sym(500, 1140, rgb("#3f7fd6")); sym(500, 1154, lilac)

  // ==================== Donjon ====================
  for (i, ch) in ("D", "O", "N", "J", "O", "N").enumerate() {
    T(662 + i * 27, 1372, ch, sz: 10pt)
  }
  cluster(686, 1404, 4, (orange, red, lilac, cyan), dy: 14)
  sym(686, 1462, green); sym(686, 1474, green)
  draw.circle(P(700, 1440), radius: 5 * L, fill: none, stroke: (paint: green, thickness: 1.6pt))

  // ==================== 左下：出土地点清单 ====================
  T(34, 934, "Lieux 的 trouvaille 的 :", anchor: "west", sz: 9pt)
  let finds = (
    [A : colonne de Šutruk-Nahhunte I#super[er]],
    [B : colonne 的 briques],
    [C : « trouvaille 的  statuette d’或 »],
    [D : code 的 Hammurabi],
    [E : stè 纳拉姆辛的],
    [F : #emph[界碑] de Melišiḫu],
    [G : table 的 青铜 au serpent (中埃兰)],
    [H : « vase à  cachette » (苏萨 IVA)],
    [I : 雕像 纳伦迪的 (苏萨 IVB)],
    [J : 雕像 纳皮尔-阿苏的 (中埃兰)],
    [K : maquette du #emph[Sit Šamši] (médio-élamite)],
  )
  for (i, ln) in finds.enumerate() {
    T(34, 954 + i * 19.4, ln, anchor: "west", sz: 8.8pt)
  }

  // ==================== 左下：图例 ====================
  // 符号：Habitat / Tombes
  sym(64, 1228, black, kind: "sq", r: 6)
  T(90, 1228, "居住区", anchor: "west", sz: 9pt)
  sym(64, 1250, black, kind: "tri", r: 6)
  T(90, 1250, "墓", anchor: "west", sz: 9pt)
  // 条带符号 helper
  let bar(y, col, light: false) = {
    draw.rect(P(52, y - 7), P(77, y + 7), fill: col, stroke: none)
    if light {
      draw.line(close: true, P(64, y - 7), P(77, y - 7), P(77, y + 7),
        fill: rgb("#e8d5c8"), stroke: none)
    }
  }
  bar(1273, brown, light: true)
  T(90, 1273, "防御工事", anchor: "west", sz: 9pt)
  bar(1297, orange)
  T(90, 1297, "苏萨 IVA（早王朝）", anchor: "west", sz: 9pt)
  bar(1323, red)
  T(90, 1323, "苏萨 IVB（阿卡德与阿万）", anchor: "west", sz: 9pt)
  bar(1349, rgb("#c41e8a"))
  T(90, 1349, "苏萨 V（乌尔第三王朝）", anchor: "west", sz: 9pt)
  bar(1372, lilac)
  T(90, 1372, "古埃兰 (西马什基与苏卡尔马赫)", anchor: "west", sz: 9pt)
  bar(1395, cyan)
  T(90, 1395, "中埃兰 (基迪努伊德, 伊吉哈尔基德 与 舒特鲁克德)", anchor: "west", sz: 9pt)
  bar(1419, green)
  T(90, 1419, "新埃兰", anchor: "west", sz: 9pt)
  bar(1443, greyb, light: true)
  T(90, 1443, "现代建筑", anchor: "west", sz: 9pt)

  // ==================== 右下：指北针与比例尺 ====================
  T(940, 1387, "N", sz: 9.5pt)
  // 指北针（右半黑、左半白）
  draw.line(close: true, P(940, 1400), P(948, 1432), P(940, 1422), fill: black, stroke: none)
  draw.line(close: true, P(940, 1400), P(932, 1432), P(940, 1422), fill: white,
    stroke: (paint: black, thickness: 0.6pt))
  // 比例尺
  draw.rect(P(890, 1452), P(992, 1460), fill: black, stroke: none)
  T(891, 1442, "0", sz: 8.6pt)
  T(995, 1442, "100 m", sz: 8.6pt)
})
