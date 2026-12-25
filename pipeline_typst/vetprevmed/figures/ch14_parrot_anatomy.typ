// =====================================================================
// 图 ch14_parrot_anatomy —— 鹦鹉（桃脸牡丹鹦鹉）外部解剖标注
// 原图：ch14_parrot_anatomy.png（1090 × 730 px，照片）
// 用简化矢量插画重现站于木桩上的鹦鹉，保留全部 23 处中文标注与引线。
// =====================================================================
#set page(width: 12cm, height: 730 / 1090 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1090
#let P(x, y) = (x * u, -y * u)

// 配色
#let green-body = rgb("#8fbf9a")
#let green-light = rgb("#cfe0d0")
#let green-pale = rgb("#dfeadd")
#let face-orange = rgb("#e8783a")
#let beak-col = rgb("#d8c4aa")
#let beak-dark = rgb("#9a8a70")
#let wing-blue = rgb("#3c5a9e")
#let wing-light = rgb("#6a86bc")
#let tail-blue = rgb("#4a88a5")
#let tail-light = rgb("#7aaec2")
#let wood = rgb("#a67c52")
#let wood-dark = rgb("#7f5a36")
#let rope = rgb("#6a9a8a")
#let foot = rgb("#8a7a6a")
#let ink = rgb("#1a1a1a")
#let white = rgb("#ffffff")
#let lead-col = rgb("#444444")

// 标注文字（常规黑体）
#let lab(x, y, s, anchor: "west") = draw.content(P(x, y), anchor: anchor, text(size: 7.2pt, fill: ink)[#s])
// 引线（折线）
#let lead(pts) = draw.line(..pts.map(p => P(..p)), stroke: (paint: lead-col, thickness: 0.8pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1090, 730), fill: white, stroke: none)

  // ============ 木桩栖木 ============
  // 桩身
  draw.rect(P(432, 392), P(592, 608), radius: 8 * u, fill: wood, stroke: none)
  // 木纹
  for x in (458, 486, 514, 542, 570) {
    draw.line(P(x, 420), P(x - 4, 590), stroke: (paint: wood-dark, thickness: 1.2pt))
  }
  // 顶部椭圆
  draw.catmull(P(430, 394), P(446, 368), P(512, 358), P(578, 368), P(594, 394), P(578, 416), P(512, 424), P(446, 416), close: true, fill: rgb("#c09a70"), stroke: (paint: wood-dark, thickness: 1.4pt))
  draw.catmull(P(462, 394), P(486, 380), P(512, 378), P(538, 382), P(556, 394), P(538, 404), P(512, 406), P(486, 404), close: true, fill: rgb("#b08054"), stroke: none)
  // 底部暗边
  draw.catmull(P(432, 590), P(470, 610), P(512, 614), P(554, 610), P(592, 590), P(592, 606), P(552, 622), P(472, 622), P(432, 606), close: true, fill: wood-dark, stroke: none)

  // ============ 鹦鹉 ============
  // 尾羽（右下，蓝绿）
  draw.catmull(P(652, 386), P(740, 430), P(850, 508), P(858, 524), P(820, 516), P(720, 454), P(640, 410), close: true, fill: tail-blue, stroke: none)
  draw.catmull(P(660, 392), P(760, 440), P(848, 512), stroke: (paint: tail-light, thickness: 2.0pt))

  // 身体（绿色）
  draw.catmull(
    P(310, 150), P(352, 150), P(410, 190), P(470, 230), P(560, 285),
    P(640, 340), P(690, 390), P(660, 418), P(590, 400), P(500, 368),
    P(420, 338), P(360, 290), P(326, 230), P(304, 190),
    close: true, fill: green-body, stroke: none,
  )
  // 腹部浅色
  draw.catmull(P(345, 255), P(400, 300), P(470, 340), P(545, 372), P(505, 380), P(430, 355), P(366, 312), close: true, fill: green-light, stroke: none)

  // 翅膀（蓝色）
  draw.catmull(
    P(432, 208), P(500, 212), P(580, 256), P(660, 322), P(760, 392),
    P(820, 432), P(790, 448), P(700, 420), P(590, 372), P(490, 316), P(430, 262),
    close: true, fill: wing-blue, stroke: none,
  )
  // 小覆羽（浅蓝，肩部）
  draw.catmull(P(440, 212), P(510, 220), P(560, 252), P(530, 268), P(470, 250), close: true, fill: wing-light, stroke: none)
  // 飞羽线条
  for i in range(6) {
    draw.catmull(P(540 + i * 22, 272 + i * 12), P(640 + i * 22, 328 + i * 14), P(780 + i * 4, 420 + i * 4), stroke: (paint: rgb("#263f7a"), thickness: 1.4pt))
  }
  // 次级覆羽
  draw.catmull(P(555, 296), P(640, 340), P(720, 396), P(700, 404), P(610, 362), P(540, 316), close: true, fill: rgb("#4a68aa"), stroke: none)

  // 臀部（蓝色小斑）
  draw.catmull(P(660, 360), P(700, 372), P(726, 396), P(700, 408), P(668, 396), close: true, fill: wing-blue, stroke: none)

  // 头部（淡绿白）
  draw.circle(P(316, 128), radius: 62 * u, fill: green-pale, stroke: none)
  draw.catmull(P(268, 138), P(290, 92), P(330, 76), P(352, 96), P(360, 130), P(330, 170), P(290, 172), close: true, fill: green-light, stroke: none)
  // 面部橙色斑
  draw.catmull(P(256, 160), P(278, 138), P(310, 146), P(310, 180), P(292, 202), P(262, 198), close: true, fill: face-orange, stroke: none)
  // 眼周裸皮环 + 眼
  draw.circle(P(296, 128), radius: 18 * u, fill: rgb("#e8dcc8"), stroke: (paint: rgb("#b0a090"), thickness: 1.2pt))
  draw.circle(P(296, 128), radius: 11 * u, fill: ink, stroke: none)
  draw.circle(P(292, 124), radius: 3 * u, fill: white, stroke: none)
  // 蜡膜（眼与喙之间浅色）
  draw.catmull(P(256, 150), P(270, 140), P(276, 158), P(262, 172), close: true, fill: rgb("#e0d0b8"), stroke: none)
  // 上喙（弯钩）+ 下喙
  draw.catmull(P(250, 162), P(224, 170), P(208, 192), P(226, 208), P(246, 200), P(252, 180), close: true, fill: beak-col, stroke: (paint: beak-dark, thickness: 1.0pt))
  draw.catmull(P(242, 204), P(232, 214), P(234, 224), P(250, 220), P(256, 204), close: true, fill: rgb("#c8b498"), stroke: (paint: beak-dark, thickness: 0.8pt))

  // 腿与爪（抓住绳子/木桩）
  draw.line(P(452, 354), P(464, 454), stroke: (paint: foot, thickness: 6.0pt))
  draw.line(P(520, 370), P(536, 462), stroke: (paint: foot, thickness: 6.0pt))
  // 趾（环绕木桩）
  draw.catmull(P(462, 452), P(444, 470), P(450, 492), P(468, 498), stroke: (paint: foot, thickness: 5.0pt))
  draw.catmull(P(478, 456), P(488, 478), P(512, 486), stroke: (paint: foot, thickness: 5.0pt))
  draw.catmull(P(536, 458), P(556, 474), P(566, 496), P(552, 514), stroke: (paint: foot, thickness: 5.0pt))
  draw.catmull(P(522, 466), P(516, 492), P(498, 506), stroke: (paint: foot, thickness: 5.0pt))
  // 爪尖
  for (fx, fy, ex, ey) in ((450, 494, 458, 508), (512, 488, 520, 500), (552, 516, 544, 526), (498, 508, 496, 520)) {
    draw.line(P(fx, fy), P(ex, ey), stroke: (paint: rgb("#3a3330"), thickness: 3.0pt))
  }
  // 绳子（青绿三圈绕木桩）
  for i in range(3) {
    draw.catmull(P(444, 496 + i * 12), P(480, 508 + i * 12), P(525, 510 + i * 12), P(570, 496 + i * 12), stroke: (paint: rope, thickness: 5.0pt))
  }

  // ============ 标注与引线 ============
  lab(34, 78, "眼周裸皮环")
  lead(((120, 84), (200, 96), (278, 118)))
  lab(170, 140, "蜡膜")
  lead(((218, 146), (252, 150)))
  lab(112, 186, "上喙")
  lead(((158, 190), (208, 188)))
  lab(88, 250, "下喙")
  lead(((126, 246), (216, 226)))
  lab(215, 292, "眼先")
  lead(((250, 282), (260, 232), (264, 176)))
  lab(304, 333, "胸")
  lead(((318, 322), (326, 262), (300, 196)))
  lab(400, 55, "枕部(头顶)")
  lead(((390, 72), (356, 84)))
  lab(492, 137, "耳羽")
  lead(((480, 137), (350, 128)))
  lab(580, 190, "上背")
  lead(((572, 188), (484, 168)))
  lab(670, 230, "肩羽")
  lead(((662, 226), (510, 208)))
  lab(725, 272, "小覆羽")
  lead(((715, 268), (566, 242)))
  lab(770, 327, "次级覆羽")
  lead(((758, 322), (624, 288)))
  lab(790, 362, "臀部")
  lead(((780, 358), (716, 332)))
  lab(866, 408, "初级飞羽")
  lead(((860, 402), (798, 378)))
  lab(880, 488, "中央尾羽")
  lead(((872, 482), (826, 442)))
  lab(872, 530, "尾下覆羽")
  lead(((860, 518), (808, 476)))
  lab(872, 595, "次级飞羽")
  lead(((860, 584), (762, 428)))
  lab(856, 660, "大腿")
  lead(((846, 646), (616, 480)))
  lab(320, 382, "腹")
  lead(((338, 370), (352, 334), (368, 306)))
  lab(350, 428, "胫部")
  lead(((384, 412), (444, 402)))
  lab(332, 468, "趾")
  lead(((370, 462), (462, 452)))
  lab(356, 530, "爪")
  lead(((388, 520), (486, 500)))
})
