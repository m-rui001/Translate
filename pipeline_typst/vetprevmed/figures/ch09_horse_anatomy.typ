// =====================================================================
// 图 ch09_horse_anatomy —— 马体表解剖部位标注（27 处中文名）
// 原图：ch09_horse_anatomy.png（1043 × 651 px，照片）
// 用简化矢量插画重现一匹面向左的棕色马，保留全部标注文字与相对位置。
// =====================================================================
#set page(width: 13cm, height: 651 / 1043 * 13cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 13 / 1043
#let P(x, y) = (x * u, -y * u)

// 配色
#let bay = rgb("#6b3b30")
#let bay-dark = rgb("#4a2a24")
#let leg-dark = rgb("#2c2523")
#let mane = rgb("#231b19")
#let muzzle = rgb("#a67d62")
#let sock = rgb("#e9e9e6")
#let hoof = rgb("#d8d8d4")
#let grey-lab = rgb("#6f6f6f")
#let box-dark = rgb("#3d2f2c")
#let box-light = rgb("#cfcfcf")

// 外部灰色标注（带浅白描边提高可读性）
#let lab(x, y, s, col: grey-lab, size: 9.2pt) = draw.content(P(x, y), anchor: "center", text(size: size, fill: col, weight: "regular")[#s])
// 深色半透明框上的白字
#let lab-box(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 9.4pt, fill: rgb("#f2f2f2"))[#s])
// 浅灰框上的黑字
#let lab-box-l(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 9.4pt, fill: rgb("#3a3a3a"))[#s])
// 灰色细引线
#let lead(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#8a8a8a"), thickness: 0.7pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1043, 651), fill: white, stroke: none)

  // ============ 马的剪影（面向左） ============
  // 尾巴（黑褐，长垂）
  draw.catmull(P(838, 176), P(876, 210), P(896, 290), P(904, 380), P(908, 480), P(902, 580), P(884, 622), P(866, 610), P(870, 520), P(864, 430), P(854, 340), P(838, 250), P(824, 200), close: true, fill: mane, stroke: none)
  // 躯干（棕色）
  draw.catmull(P(300, 130), P(380, 118), P(470, 126), P(560, 140), P(650, 142), P(750, 136), P(820, 160), P(852, 200), P(838, 270), P(820, 330), P(740, 384), P(640, 380), P(540, 392), P(440, 386), P(360, 372), P(320, 320), P(306, 250), close: true, fill: bay, stroke: none)
  // 颈（棕）+ 头（棕）
  draw.catmull(P(212, 92), P(270, 84), P(340, 100), P(410, 118), P(452, 130), P(420, 210), P(378, 290), P(340, 350), P(304, 352), P(286, 300), P(272, 230), P(250, 178), P(226, 160), P(210, 130), close: true, fill: bay, stroke: none)
  // 头与面部
  draw.catmull(P(90, 188), P(100, 168), P(122, 148), P(150, 130), P(176, 112), P(190, 90), P(204, 72), P(218, 88), P(226, 112), P(232, 142), P(222, 176), P(204, 206), P(182, 228), P(154, 234), P(116, 224), P(96, 208), close: true, fill: bay, stroke: none)
  // 口鼻部（浅棕）
  draw.catmull(P(88, 190), P(100, 170), P(122, 168), P(140, 180), P(142, 202), P(126, 222), P(102, 214), close: true, fill: muzzle, stroke: none)
  // 耳朵（黑褐）
  draw.line(P(196, 84), P(184, 30), P(214, 68), close: true, fill: mane, stroke: none)
  draw.line(P(214, 84), P(226, 38), P(242, 78), close: true, fill: mane, stroke: none)
  // 鬃毛（沿颈脊的黑褐锯齿）
  draw.catmull(P(200, 70), P(232, 66), P(268, 78), P(330, 88), P(400, 104), P(466, 122), P(474, 138), P(430, 128), P(380, 112), P(330, 106), P(276, 94), P(240, 86), P(212, 90), close: true, fill: mane, stroke: none)
  // 眼睛
  draw.circle(P(168, 126), radius: 5.2 * u, fill: rgb("#141010"), stroke: none)
  // 笼头细蓝线
  draw.catmull(P(150, 128), P(176, 156), P(190, 196), P(206, 214), stroke: (paint: rgb("#4a8fb5"), thickness: 1.2pt))
  draw.catmull(P(196, 72), P(180, 110), P(160, 150), stroke: (paint: rgb("#4a8fb5"), thickness: 1.2pt))

  // 前腿（近）
  draw.catmull(P(306, 342), P(300, 420), P(312, 500), P(302, 566), P(290, 600), P(302, 616), P(344, 614), P(352, 596), P(340, 560), P(350, 480), P(362, 398), P(374, 368), close: true, fill: bay, stroke: none)
  // 前腿（远）
  draw.catmull(P(358, 366), P(352, 440), P(348, 510), P(338, 560), P(336, 596), P(352, 612), P(378, 606), P(374, 572), P(378, 520), P(392, 440), P(400, 372), close: true, fill: bay-dark, stroke: none)
  // 后腿（近）
  draw.catmull(P(740, 360), P(726, 430), P(752, 500), P(736, 560), P(748, 600), P(770, 618), P(814, 612), P(824, 594), P(800, 560), P(790, 500), P(800, 430), P(820, 350), close: true, fill: bay, stroke: none)
  // 后腿（远）
  draw.catmull(P(792, 320), P(826, 390), P(842, 460), P(846, 530), P(860, 580), P(880, 606), P(916, 600), P(920, 582), P(894, 556), P(886, 490), P(874, 420), P(864, 340), P(846, 274), close: true, fill: bay-dark, stroke: none)
  // 四肢下段深色
  draw.catmull(P(304, 500), P(296, 560), P(288, 600), P(302, 614), P(344, 612), P(350, 592), P(336, 556), P(344, 500), close: true, fill: leg-dark, stroke: none)
  draw.catmull(P(350, 500), P(340, 556), P(336, 594), P(352, 610), P(378, 604), P(374, 572), P(376, 520), close: true, fill: leg-dark, stroke: none)
  draw.catmull(P(742, 490), P(736, 556), P(748, 598), P(770, 616), P(814, 610), P(822, 590), P(796, 556), P(786, 490), close: true, fill: leg-dark, stroke: none)
  draw.catmull(P(840, 450), P(846, 520), P(860, 578), P(880, 604), P(916, 598), P(920, 580), P(894, 554), P(886, 480), close: true, fill: leg-dark, stroke: none)
  // 白袜
  draw.catmull(P(288, 578), P(286, 600), P(302, 614), P(344, 612), P(348, 592), P(338, 576), close: true, fill: sock, stroke: none)
  draw.catmull(P(736, 568), P(748, 598), P(770, 616), P(814, 610), P(820, 590), P(802, 566), close: true, fill: sock, stroke: none)
  draw.catmull(P(880, 586), P(892, 602), P(916, 598), P(918, 582), P(902, 572), close: true, fill: sock, stroke: none)
  // 蹄（浅灰）
  draw.catmull(P(282, 606), P(300, 620), P(344, 620), P(358, 608), P(344, 626), P(300, 628), close: true, fill: hoof, stroke: none)
  draw.catmull(P(332, 600), P(350, 616), P(380, 610), P(388, 598), P(376, 618), P(348, 622), close: true, fill: hoof, stroke: none)
  draw.catmull(P(740, 602), P(766, 620), P(814, 616), P(828, 604), P(814, 630), P(762, 632), close: true, fill: hoof, stroke: none)
  draw.catmull(P(862, 594), P(884, 610), P(918, 604), P(930, 592), P(916, 616), P(880, 618), close: true, fill: hoof, stroke: none)

  // ============ 引线（灰色细线） ============
  lead(150, 84, 172, 108)
  lead(280, 54, 244, 72)
  lead(392, 92, 362, 104)
  lead(490, 122, 488, 134)
  lead(580, 154, 582, 164)
  lead(668, 124, 670, 142)
  lead(812, 138, 796, 158)
  lead(908, 184, 866, 190)
  lead(94, 222, 104, 204)
  lead(160, 248, 182, 218)
  lead(214, 292, 330, 262)
  lead(270, 350, 350, 336)
  lead(360, 482, 368, 428)
  lead(310, 566, 344, 536)
  lead(648, 438, 690, 432)
  lead(654, 494, 650, 476)
  lead(634, 538, 624, 530)
  lead(628, 588, 640, 590)
  lead(676, 476, 704, 462)
  lead(786, 348, 766, 330)
  lead(836, 404, 814, 392)
  lead(790, 582, 788, 598)

  // ============ 外部灰色标签 ============
  lab(118, 68, "额鬃")
  lab(300, 38, "枕部")
  lab(405, 78, "颈嵴")
  lab(490, 108, "鬐甲")
  lab(580, 140, "背部")
  lab(668, 110, "腰部")
  lab(815, 122, "尻部")
  lab(915, 170, "尾根")
  lab(68, 236, "口鼻部")
  lab(160, 262, "下颌")
  lab(200, 295, "肩端")
  lab(265, 362, "胸部")
  lab(325, 485, "腕关节")
  lab(280, 575, "蹄冠带")
  lab(605, 432, "附蝉")
  lab(592, 485, "管骨")
  lab(590, 532, "球节")
  lab(590, 575, "系部")
  lab(655, 490, "飞节", col: rgb("#e6e6e6"))
  lab(790, 580, "蹄")
  lab(955, 392, "胫部")

  // ============ 深色框上的浅色标签 ============
  draw.rect(P(382, 166), P(458, 262), fill: box-dark, stroke: none)
  draw.rect(P(468, 306), P(536, 350), fill: box-dark, stroke: none)
  draw.rect(P(498, 268), P(572, 312), fill: box-dark, stroke: none)
  draw.rect(P(562, 322), P(652, 368), fill: box-dark, stroke: none)
  draw.rect(P(796, 272), P(872, 318), fill: box-dark, stroke: none)
  draw.rect(P(744, 322), P(858, 364), fill: box-dark, stroke: none)
  draw.rect(P(692, 244), P(770, 286), fill: box-dark, stroke: none)

  lab-box(420, 214, "肩部")
  lab-box(502, 328, "肘部")
  lab-box(535, 290, "肋部")
  lab-box(607, 345, "腹部")
  lab-box(834, 295, "股部")
  lab-box(801, 343, "膝关节")
  lab-box(731, 265, "肋部")

  // 浅灰框上的深色标签
  draw.rect(P(518, 372), P(602, 410), fill: box-light, stroke: none)
  lab-box-l(560, 391, "腹围")
})
