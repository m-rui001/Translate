// =====================================================================
// 图 9.62 —— 马尔利克（Marlik）金器与随葬品线图（1–14）
// 原图：figures/fig_9.62.jpg（930×757）
// 1 金杯 2 件（50 oz. Gold.）；2 金执壶与鸟纹（70 oz. Gold.）；
// 3 圆盒（64 oz. Gold.）；4 锤/权杖头 2 件（34 oz. Gold.）；
// 5 & 6 女性躯干像；7 漏斗形器；8 罐；9 圆柱形座；10 凿（Three in number.）；
// 11 叉形器（Six in number.）；12 勺；13 斧（Two copies.）；14 三叉器。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 930
#let H = 757
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c9c9c9")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.1pt)

#let num(x, y, s) = draw.content(P(x, y), text(size: 8.0pt, weight: "bold")[#s], anchor: "center")
#let note(x, y, s, sz: 6.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 小鸟
#let bird(x, y, s: 1) = {
  draw.line(P(x - 14 * s, y), P(x - 4 * s, y - 10 * s), P(x + 8 * s, y - 8 * s), P(x + 16 * s, y), P(x + 8 * s, y + 10 * s), P(x - 8 * s, y + 8 * s), close: true, stroke: lw, fill: rgb("#f4f4f4"))
  draw.line(P(x + 12 * s, y - 8 * s), P(x + 18 * s, y - 14 * s), stroke: thin)
  draw.circle(P(x + 10 * s, y - 3 * s), radius: 1.5 * u, fill: ink, stroke: none)
  draw.line(P(x - 8 * s, y + 8 * s), P(x - 16 * s, y + 12 * s), stroke: thin)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1 金杯两件 =================
  // 左杯
  draw.line(P(20, 30), P(20, 150), P(110, 150), P(110, 30), close: true, stroke: lw, fill: rgb("#f5f5f5"))
  draw.line(P(20, 30), P(110, 30), stroke: (paint: ink, thickness: 2.5pt))
  for i in range(6) { draw.line(P(28 + i * 14, 34), P(28 + i * 14, 40), stroke: thin) }
  // 杯上人物/植物（左）
  draw.line(P(48, 118), P(44, 96), P(50, 76), P(62, 70), P(72, 80), P(70, 100), P(64, 118), close: true, stroke: lw)
  draw.circle(P(58, 64), radius: 8 * u, stroke: lw)
  draw.line(P(62, 80), P(76, 70), P(84, 78), stroke: lw) // 举臂/器
  draw.line(P(42, 74), P(34, 62), P(38, 56), stroke: lw)
  // 植物/树
  draw.line(P(86, 112), P(86, 70), stroke: lw)
  for i in range(4) { draw.line(P(86, 76 + i * 8), P(78, 70 + i * 8), stroke: thin); draw.line(P(86, 80 + i * 8), P(94, 74 + i * 8), stroke: thin) }
  // 底部动物
  draw.line(P(30, 128), P(46, 120), P(60, 124), P(66, 136), P(50, 142), P(34, 138), close: true, stroke: thin)

  // 右杯
  draw.line(P(170, 30), P(170, 150), P(260, 150), P(260, 30), close: true, stroke: lw, fill: rgb("#f5f5f5"))
  draw.line(P(170, 30), P(260, 30), stroke: (paint: ink, thickness: 2.5pt))
  // 人物（右）
  draw.line(P(208, 118), P(204, 94), P(210, 72), P(222, 66), P(232, 76), P(230, 98), P(226, 118), close: true, stroke: lw)
  draw.circle(P(218, 58), radius: 8 * u, stroke: lw)
  draw.line(P(210, 76), P(196, 84), stroke: lw); draw.line(P(230, 76), P(244, 84), stroke: lw)
  // 裙纹
  for i in range(4) { draw.line(P(210 + i * 4, 88), P(208 + i * 4, 114), stroke: thin) }
  // 两侧动物
  draw.line(P(180, 122), P(194, 112), P(200, 128), P(186, 136), close: true, stroke: thin)
  draw.line(P(238, 126), P(250, 116), P(254, 134), P(242, 140), close: true, stroke: thin)
  // 网格地纹
  for i in range(4) { draw.line(P(180 + i * 16, 140), P(188 + i * 16, 148), stroke: thin); draw.line(P(188 + i * 16, 140), P(180 + i * 16, 148), stroke: thin) }
  num(140, 166, "1")
  note(140, 182, "50 oz. 金.")

  // ================= 2 金执壶与鸟纹 =================
  // 壶身
  draw.line(P(470, 40), P(450, 50), P(440, 72), P(444, 96), P(470, 110), P(520, 112), P(560, 96), P(572, 70), P(560, 48), P(536, 40), close: true, stroke: lw, fill: rgb("#f5f5f5"))
  // 流（右）
  draw.line(P(562, 50), P(600, 44), P(620, 40), P(628, 46), P(620, 54), P(600, 56), P(566, 64), stroke: lw)
  // 把手（左）
  draw.line(P(470, 42), P(452, 30), P(438, 42), P(442, 58), stroke: lw)
  // 壶面花卉（大花）
  for i in range(6) { let a = i * 60deg; draw.line(P(500 + 18 * calc.cos(a), 74 + 18 * calc.sin(a)), P(500 + 34 * calc.cos(a), 74 + 34 * calc.sin(a)), stroke: lw) }
  draw.circle(P(500, 74), radius: 9 * u, stroke: lw)
  // 两只鸟
  bird(470, 42, s: 0.7); bird(525, 98, s: 0.8)
  // 叶子
  for (x, y) in ((448, 66), (548, 80), (470, 98), (558, 52)) { draw.line(P(x, y), P(x + 14, y - 8), P(x + 18, y + 4), close: true, stroke: thin) }
  num(510, 136, "2")
  note(510, 152, "70 oz. 金.")

  // ================= 3 圆盒 =================
  draw.circle(P(690, 170), radius: 52 * u, fill: rgb("#f5f5f5"), stroke: lw)
  draw.circle(P(690, 170), radius: 38 * u, stroke: thin)
  // 四个圆形花纹
  for (dx, dy) in ((0, -24), (24, 0), (0, 24), (-24, 0)) {
    draw.circle(P(690 + dx, 170 + dy), radius: 14 * u, stroke: lw)
    for i in range(6) { let a = i * 60deg; draw.line(P(690 + dx + 4 * calc.cos(a), 170 + dy + 4 * calc.sin(a)), P(690 + dx + 12 * calc.cos(a), 170 + dy + 12 * calc.sin(a)), stroke: thin) }
  }
  // 外圈纹
  for i in range(8) { let a = i * 45deg; draw.circle(P(690 + 45 * calc.cos(a), 170 + 45 * calc.sin(a)), radius: 5 * u, stroke: thin) }
  num(760, 170, "3")
  note(748, 210, "64 oz. 金.")

  // ================= 4 权杖头 2 件 =================
  // 上
  draw.line(P(790, 42), P(830, 40), P(834, 46), P(880, 44), P(910, 30), P(916, 52), P(884, 60), P(834, 56), P(830, 62), P(790, 60), close: true, stroke: lw, fill: gray)
  draw.line(P(806, 42), P(806, 60), stroke: thin); draw.line(P(816, 42), P(816, 60), stroke: thin)
  // 下（翻转）
  draw.line(P(790, 92), P(830, 90), P(834, 94), P(880, 92), P(910, 78), P(916, 100), P(884, 108), P(834, 104), P(830, 108), P(790, 106), close: true, stroke: lw, fill: gray)
  draw.line(P(806, 90), P(806, 108), stroke: thin); draw.line(P(816, 90), P(816, 108), stroke: thin)
  num(866, 22, "4")
  note(842, 122, "34 oz. 金.")

  // ================= 5 & 6 女性躯干像 =================
  // 5
  draw.line(P(480, 250), P(450, 262), P(438, 300), P(444, 350), P(430, 400), P(460, 420), P(500, 400), P(514, 340), P(508, 290), P(516, 258), close: true, stroke: lw, fill: rgb("#f4f4f4"))
  // 乳房
  draw.circle(P(462, 300), radius: 12 * u, stroke: lw); draw.circle(P(494, 300), radius: 12 * u, stroke: lw)
  draw.circle(P(462, 300), radius: 4 * u, stroke: thin); draw.circle(P(494, 300), radius: 4 * u, stroke: thin)
  // 6
  draw.line(P(600, 250), P(630, 244), P(660, 262), P(664, 300), P(680, 360), P(650, 400), P(600, 410), P(566, 380), P(570, 320), P(560, 280), close: true, stroke: lw, fill: rgb("#f4f4f4"))
  draw.line(P(596, 292), P(600, 310), P(606, 292), stroke: lw); draw.line(P(626, 290), P(630, 308), P(636, 290), stroke: lw)
  num(480, 436, "5 & 6")

  // ================= 7 漏斗形器 =================
  draw.line(P(810, 290), P(852, 286), P(856, 336), P(846, 350), P(822, 356), P(806, 340), close: true, stroke: lw, fill: gray)
  draw.line(P(806, 300), P(820, 292), P(846, 292), P(856, 300), stroke: thin)
  draw.line(P(820, 356), P(816, 420), P(824, 430), P(836, 420), P(834, 356), stroke: lw)
  draw.circle(P(828, 404), radius: 5 * u, stroke: thin)
  num(790, 320, "7")

  // ================= 8 罐 =================
  draw.line(P(50, 420), P(30, 436), P(26, 470), P(36, 520), P(50, 550), P(70, 560), P(94, 560), P(112, 550), P(124, 520), P(134, 470), P(128, 436), P(108, 420), close: true, stroke: lw, fill: rgb("#f5f5f5"))
  // 口沿波浪
  for i in range(5) { draw.line(P(50 + i * 12, 420), P(56 + i * 12, 410), P(62 + i * 12, 420), stroke: lw) }
  draw.line(P(54, 420), P(104, 420), stroke: lw)
  num(80, 402, "8")

  // ================= 9 圆柱形座 =================
  draw.line(P(230, 410), P(214, 420), P(218, 440), P(228, 450), P(228, 520), P(214, 530), P(216, 548), P(244, 548), P(248, 530), P(236, 520), P(236, 450), P(246, 440), P(250, 420), P(238, 410), close: true, stroke: lw, fill: gray)
  // 两侧横突
  for y in (440, 480, 520) {
    draw.line(P(206, y), P(224, y - 8), P(226, y + 8), close: true, stroke: lw, fill: gray)
    draw.line(P(246, y), P(264, y - 8), P(262, y + 8), close: true, stroke: lw, fill: gray)
  }
  // 竖纹
  for i in range(3) { draw.line(P(226 + i * 5, 440), P(226 + i * 5, 540), stroke: thin) }
  num(232, 396, "9")

  // ================= 10 凿 =================
  draw.line(P(20, 670), P(310, 660), P(360, 664), P(310, 676), P(20, 676), close: true, stroke: lw, fill: gray)
  draw.line(P(30, 664), P(40, 656), P(40, 680), stroke: thin)
  num(180, 646, "10")
  note(180, 696, "Three 内 数量.")

  // ================= 11 叉形器 =================
  draw.line(P(570, 660), P(760, 656), P(770, 650), P(778, 650), P(760, 664), P(570, 672), close: true, stroke: lw, fill: gray)
  draw.line(P(760, 656), P(800, 620), P(840, 608), stroke: lw)
  draw.line(P(760, 664), P(810, 668), P(850, 664), stroke: lw)
  draw.line(P(760, 660), P(820, 636), P(860, 630), stroke: lw)
  num(700, 690, "11")
  note(700, 706, "Six 内 数量.")

  // ================= 12 勺 =================
  draw.line(P(370, 550), P(360, 530), P(380, 504), P(430, 500), P(470, 520), P(480, 560), P(460, 596), P(410, 600), P(376, 576), close: true, stroke: lw, fill: rgb("#f5f5f5"))
  draw.line(P(480, 560), P(520, 554), P(530, 548), P(532, 564), P(520, 572), P(480, 576), close: true, stroke: lw, fill: gray)
  num(430, 484, "12")

  // ================= 13 斧 =================
  draw.line(P(590, 530), P(610, 512), P(700, 510), P(760, 530), P(780, 540), P(760, 548), P(700, 560), P(630, 558), P(610, 572), close: true, stroke: lw, fill: gray)
  // 斧柄孔
  draw.line(P(640, 520), P(660, 516), P(680, 524), P(680, 552), P(660, 560), P(640, 554), close: true, stroke: lw)
  draw.line(P(650, 500), P(670, 500), P(672, 540), P(652, 540), close: true, stroke: lw)
  // 排线
  for i in range(8) { draw.line(P(690 + i * 8, 512), P(696 + i * 8, 540), stroke: thin) }
  num(670, 490, "13")
  note(700, 588, "Two copies.")

  // ================= 14 三叉器 =================
  draw.line(P(820, 500), P(890, 496), stroke: lw)
  draw.line(P(880, 500), P(910, 486), stroke: lw); draw.line(P(890, 500), P(930, 496), stroke: lw); draw.line(P(880, 504), P(906, 520), stroke: lw)
  num(900, 474, "14")
})