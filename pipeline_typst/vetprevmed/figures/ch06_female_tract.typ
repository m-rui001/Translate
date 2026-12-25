// =====================================================================
// 图 ch06_female_tract —— 母畜生殖系统（肾、卵巢、子宫角、子宫、阴道、外阴、膀胱、输尿管）
// 原图：ch06_female_tract.png（1000 × 1000 px）
// 深酒红躯干剪影 + 粉色器官（金黄描边）+ 灰蓝阴道内壁 + 标注箭头
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let body-col = rgb("#6b0a18")
#let organ = rgb("#c9284f")
#let organ-dark = rgb("#8b1226")
#let gold = rgb("#f4b93f")
#let tube-grey = rgb("#9aa6b5")
#let white = rgb("#ffffff")
#let ink = rgb("#8a1020")
#let ol = (paint: gold, thickness: 2.8pt)

// 金色箭头引线
#let garrow(a, b, c, sw: 2.2pt) = {
  draw.catmull(a, b, c, mark: (end: ">", fill: gold, scale: 2.6), stroke: (paint: gold, thickness: sw))
}

// 文字标注
#let lab(x, y, s) = draw.content(P(x, y), anchor: "center", text(size: 11pt, weight: "bold", fill: ink)[#s])

// 白色导管（金边）
#let duct(pts) = {
  draw.catmull(..pts, stroke: (paint: gold, thickness: 3.4pt))
  draw.catmull(..pts, stroke: (paint: white, thickness: 1.8pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // ============ 躯干剪影（酒红） ============
  draw.catmull(
    P(102, 220), P(300, 250), P(450, 278), P(560, 325), P(640, 272),
    P(700, 258), P(748, 270), P(776, 305), P(770, 348), P(726, 364),
    P(730, 430), P(762, 500), P(780, 566), P(778, 650), P(770, 720),
    P(786, 792), P(360, 800), P(250, 760), P(100, 722), P(100, 400),
    close: true, fill: body-col, stroke: none,
  )

  // ============ 膀胱（深红椭圆 + 金边） ============
  draw.catmull(
    P(400, 600), P(430, 578), P(500, 570), P(570, 578), P(600, 606),
    P(592, 640), P(540, 660), P(470, 660), P(418, 644),
    close: true, fill: organ-dark, stroke: ol,
  )

  // ============ 肾脏（粉红双叶 + 金边 + 深色髓质） ============
  draw.catmull(
    P(184, 400), P(200, 372), P(240, 366), P(272, 386), P(310, 392),
    P(344, 420), P(352, 462), P(330, 486), P(290, 482), P(268, 468),
    P(238, 490), P(200, 478), P(180, 444),
    close: true, fill: organ, stroke: ol,
  )
  // 肾内深色髓质（两枚）
  draw.catmull(P(202, 398), P(224, 384), P(252, 390), P(262, 412), P(244, 432), P(212, 430), close: true, fill: organ-dark, stroke: none)
  draw.catmull(P(276, 420), P(300, 412), P(326, 424), P(330, 448), P(306, 460), P(278, 450), close: true, fill: organ-dark, stroke: none)

  // ============ 卵巢/子宫角（上方分叉的卷曲结构） ============
  draw.catmull(
    P(438, 488), P(436, 456), P(452, 434), P(436, 414), P(452, 394), P(478, 396),
    P(486, 420), P(476, 444), P(496, 462), P(520, 442), P(534, 418), P(552, 394),
    P(578, 392), P(588, 416), P(574, 444), P(552, 462), P(540, 486), P(520, 504),
    P(486, 506), P(460, 500),
    close: true, fill: organ, stroke: ol,
  )
  // 子宫角内小折线（金）
  draw.catmull(P(556, 430), P(566, 446), P(548, 472), stroke: (paint: gold, thickness: 1.8pt))
  draw.catmull(P(470, 420), P(458, 440), P(470, 466), stroke: (paint: gold, thickness: 1.8pt))

  // ============ 子宫（中央粉红大囊 + 金边 + 内部皱褶） ============
  draw.catmull(
    P(404, 520), P(414, 498), P(452, 486), P(500, 496), P(520, 482),
    P(552, 498), P(590, 516), P(640, 522), P(664, 544), P(654, 572),
    P(618, 586), P(570, 578), P(528, 560), P(492, 552), P(462, 562),
    P(430, 554), P(406, 540),
    close: true, fill: organ, stroke: ol,
  )
  // 子宫内皱褶线
  draw.catmull(P(438, 520), P(470, 512), P(506, 526), P(540, 520), stroke: (paint: gold, thickness: 1.8pt))
  draw.catmull(P(462, 544), P(500, 536), P(540, 554), P(584, 560), stroke: (paint: gold, thickness: 1.8pt))

  // ============ 阴道（向右下收窄的管道 + 灰蓝内壁） ============
  draw.catmull(
    P(646, 552), P(690, 566), P(726, 594), P(760, 626), P(776, 650),
    P(772, 674), P(742, 668), P(704, 642), P(660, 610), P(632, 588),
    close: true, fill: organ, stroke: ol,
  )
  // 灰蓝内壁长条
  draw.catmull(P(610, 554), P(656, 576), P(700, 606), P(744, 630), P(770, 652), P(756, 660), P(716, 636), P(670, 606), P(628, 586), close: true, fill: tube-grey, stroke: none)
  // 灰蓝管上的金线
  draw.catmull(P(616, 568), P(660, 590), P(710, 618), P(756, 646), stroke: (paint: gold, thickness: 1.6pt))

  // ============ 输尿管（白色 + 金边）：肾 → 膀胱 ============
  duct((P(252, 424), P(320, 472), P(392, 516), P(450, 552), P(516, 618), P(540, 644)))
  // 膀胱内白色短导管
  draw.catmull(P(500, 648), P(532, 642), P(560, 644), stroke: (paint: white, thickness: 2.0pt))

  // ============ 标注与金色箭头 ============
  lab(330, 180, "肾")
  garrow(P(332, 244), P(300, 310), P(256, 398))

  lab(470, 232, "卵巢")
  garrow(P(460, 286), P(458, 330), P(456, 392))

  lab(628, 242, "子宫角")
  garrow(P(604, 288), P(592, 380), P(564, 482))

  lab(816, 404, "子宫")
  garrow(P(756, 420), P(680, 468), P(580, 524))

  lab(832, 522, "阴道")
  garrow(P(782, 540), P(700, 546), P(618, 552))

  lab(900, 660, "外阴")
  draw.line(P(852, 660), P(782, 662), mark: (end: ">", fill: gold, scale: 2.6), stroke: (paint: gold, thickness: 2.4pt))

  lab(530, 852, "膀胱")
  garrow(P(528, 838), P(528, 760), P(528, 656))

  lab(265, 807, "输尿管")
  garrow(P(296, 778), P(338, 680), P(372, 564))
})
