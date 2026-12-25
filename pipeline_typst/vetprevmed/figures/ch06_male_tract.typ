// =====================================================================
// 图 ch06_male_tract —— 公畜生殖系统（肾、输尿管、膀胱、前列腺、睾丸/附睾、尿道、阴茎）
// 原图：ch06_male_tract.png（1000 × 1000 px）
// 深酒红躯干剪影 + 粉色器官（金黄描边）+ 灰色前列腺/睾丸 + 标注箭头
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
#let grey = rgb("#9b9b9b")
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

  // ============ 肾脏（粉红 + 金边 + 深色髓质） ============
  draw.catmull(
    P(168, 372), P(184, 340), P(222, 326), P(258, 334), P(290, 344),
    P(314, 362), P(314, 392), P(290, 406), P(254, 400), P(222, 414),
    P(184, 406),
    close: true, fill: organ, stroke: ol,
  )
  draw.catmull(P(186, 370), P(210, 350), P(244, 350), P(256, 372), P(236, 392), P(200, 392), close: true, fill: organ-dark, stroke: none)
  draw.catmull(P(262, 362), P(284, 356), P(302, 370), P(300, 390), P(276, 396), P(258, 384), close: true, fill: organ-dark, stroke: none)

  // ============ 膀胱（深红椭圆 + 金边 + 内部金线） ============
  draw.catmull(
    P(382, 462), P(410, 438), P(468, 432), P(520, 444), P(540, 468),
    P(516, 492), P(458, 496), P(406, 488),
    close: true, fill: organ-dark, stroke: ol,
  )
  draw.catmull(P(404, 462), P(438, 448), P(486, 450), P(510, 464), stroke: (paint: gold, thickness: 1.8pt))

  // ============ 输尿管：肾 → 膀胱 ============
  duct((P(252, 360), P(310, 390), P(372, 428), P(430, 452), P(476, 458)))

  // ============ 阴茎 + 尿道（粉色长条朝左下 + 灰蓝尿道） ============
  // 阴茎主体（从骨盆处向左下延伸的粉色长袋）
  draw.catmull(
    P(688, 566), P(650, 596), P(590, 606), P(520, 606), P(450, 606),
    P(380, 600), P(310, 612), P(248, 630), P(198, 656), P(180, 678),
    P(204, 690), P(256, 684), P(318, 672), P(384, 662), P(452, 654),
    P(520, 642), P(582, 632), P(642, 620), P(690, 606),
    close: true, fill: organ, stroke: ol,
  )
  // 阴茎根部上突（朝前列腺方向）
  draw.catmull(P(596, 578), P(628, 548), P(656, 528), P(678, 540), P(672, 570), P(646, 596), close: true, fill: organ, stroke: ol)
  // 阴茎下部膨大（金边分割）
  draw.catmull(P(196, 664), P(252, 656), P(308, 648), P(360, 640), P(370, 652), P(318, 664), P(256, 676), P(204, 682), close: true, fill: organ, stroke: (paint: gold, thickness: 2.0pt))
  draw.catmull(P(360, 612), P(428, 606), P(482, 610), P(560, 608), P(600, 600), stroke: (paint: gold, thickness: 2.0pt))
  // 尿道：灰蓝长管（金边）沿阴茎走行，从膀胱/前列腺弯向右下再折向左
  draw.catmull(
    P(572, 484), P(608, 512), P(634, 560), P(636, 604), P(620, 622),
    P(560, 628), P(480, 634), P(400, 644), P(330, 654), P(260, 666), P(206, 674),
    stroke: (paint: gold, thickness: 3.4pt),
  )
  draw.catmull(
    P(572, 484), P(608, 512), P(634, 560), P(636, 604), P(620, 622),
    P(560, 628), P(480, 634), P(400, 644), P(330, 654), P(260, 666), P(206, 674),
    stroke: (paint: tube-grey, thickness: 2.2pt),
  )

  // ============ 前列腺（灰色豆形 + 金边） ============
  draw.catmull(
    P(552, 442), P(574, 420), P(614, 418), P(644, 440), P(652, 476),
    P(634, 506), P(600, 514), P(570, 498), P(550, 470),
    close: true, fill: grey, stroke: ol,
  )
  // 前列腺下方短管（接尿道）
  draw.line(P(602, 508), P(614, 532), stroke: (paint: grey, thickness: 5.0pt))
  draw.line(P(596, 504), P(608, 530), stroke: (paint: gold, thickness: 1.6pt))

  // ============ 睾丸/附睾（灰色椭圆 + 白弧 + 金边） ============
  // 输精管（从膀胱后/前列腺连到睾丸）
  draw.catmull(P(566, 500), P(640, 520), P(700, 548), P(730, 566), stroke: (paint: gold, thickness: 3.2pt))
  draw.catmull(P(566, 500), P(640, 520), P(700, 548), P(730, 566), stroke: (paint: white, thickness: 1.6pt))
  // 睾丸主体
  draw.catmull(
    P(692, 550), P(704, 524), P(738, 514), P(768, 534), P(778, 570),
    P(762, 604), P(724, 618), P(694, 598), P(682, 574),
    close: true, fill: grey, stroke: ol,
  )
  // 附睾（白色新月）
  draw.catmull(P(700, 552), P(716, 532), P(744, 526), P(756, 538), P(730, 544), P(714, 562), P(724, 590), P(746, 600), P(738, 610), P(708, 596), P(696, 574), close: true, fill: white, stroke: (paint: gold, thickness: 1.6pt))

  // ============ 标注与金色箭头 ============
  lab(270, 140, "肾")
  garrow(P(270, 206), P(262, 260), P(248, 322))

  lab(436, 182, "输尿管")
  garrow(P(432, 248), P(404, 310), P(388, 372))

  lab(568, 214, "膀胱")
  garrow(P(548, 266), P(514, 350), P(478, 424))

  lab(790, 364, "前列腺")
  garrow(P(738, 384), P(692, 414), P(642, 452))

  lab(884, 578, "睾丸/附睾")
  garrow(P(806, 582), P(780, 580), P(750, 574))

  lab(574, 815, "尿道")
  garrow(P(554, 790), P(538, 700), P(520, 594))

  lab(228, 795, "阴茎")
  garrow(P(228, 756), P(228, 728), P(228, 692))
})
