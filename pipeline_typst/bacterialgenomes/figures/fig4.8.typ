// =====================================================================
// 图 4.8 —— 光合作用基因的水平基因转移（psbA 与 psbD 基因树）
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.8.png（1280×720）
// (A) psbA；(B) psbD。红色=噬菌体/蓝细菌病毒，蓝色=海洋 Synechococcus，
// 绿色=HL/Low-Light (LL) Prochlorococcus，棕色=Prochlorococcus 病毒，
// 黑色=淡水蓝细菌与其它原核生物；分支旁为 bootstrap 支持度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let cRed = rgb("#c0392b")
#let cBlue = rgb("#1f7ec2")
#let cGreen = rgb("#2e9e44")
#let cBrown = rgb("#a0522d")
#let cGray = rgb("#555555")

// 画一段树（水平/垂直线）
#let T(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + black)
// 叶标签
#let L(x, y, txt, col) = draw.content(P(x, y), text(size: 5.4pt, fill: col)[#txt], anchor: "west")
// 支持度 Numbers
#let N(x, y, txt) = draw.content(P(x, y - 7), text(size: 4.6pt)[#txt], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)

  // ==================== 面板 A ====================
  draw.content(P(8, 58), text(size: 11pt)[A], anchor: "north-west")
  // 主干与各分支（近似原图拓扑）
  let segs-a = (
    (148, 20, 148, 716), (148, 60, 198, 60), (198, 26, 198, 74), (198, 26, 240, 26),
    (198, 48, 240, 48), (198, 74, 240, 74),
    (240, 18, 240, 80), (240, 18, 260, 18), (240, 40, 260, 40), (240, 60, 260, 60), (240, 74, 260, 74),
    (260, 12, 260, 84),
    (148, 118, 178, 118), (148, 146, 178, 146), (148, 172, 178, 172), (148, 206, 178, 206),
    (148, 240, 178, 240), (148, 274, 178, 274), (148, 308, 178, 308), (148, 340, 178, 340),
    (148, 372, 178, 372), (148, 402, 178, 402), (148, 434, 178, 434), (148, 466, 178, 466),
    (178, 118, 178, 184), (178, 118, 208, 118), (178, 152, 208, 152), (178, 184, 208, 184),
    (178, 240, 178, 300), (178, 240, 208, 240), (178, 270, 208, 270), (178, 300, 208, 300),
    (178, 340, 178, 384), (178, 340, 208, 340), (178, 362, 208, 362), (178, 384, 208, 384),
    (178, 402, 208, 402), (178, 434, 208, 434), (178, 466, 208, 466),
    // 中部 Pro 病毒与 Prochlorococcus
    (148, 510, 200, 510), (200, 480, 200, 548), (200, 480, 232, 480), (200, 505, 232, 505),
    (200, 528, 232, 528), (200, 548, 232, 548),
    (200, 590, 220, 590), (220, 578, 220, 602), (220, 578, 250, 578), (220, 602, 250, 602),
    (200, 640, 230, 640), (230, 616, 230, 664), (230, 616, 260, 616), (230, 638, 260, 638), (230, 664, 260, 664),
    // LL Prochlorococcus 与 Pro 病毒
    (148, 690, 200, 690), (200, 658, 200, 716), (200, 658, 235, 658), (200, 690, 235, 690),
    (200, 716, 235, 716),
    // 底部淡水蓝细菌
    (148, 716, 230, 716),
  )
  for s in segs-a { T(s.at(0), s.at(1), s.at(2), s.at(3)) }
  // A 面板叶子标签
  for (x, y, t, c) in (
    (245, 16, "S-SSM5 8102(A), S-SSM3 8018(A)", cRed),
    (245, 28, "syn30 80189(A)", cRed),
    (245, 40, "syn19 8109(A)", cRed),
    (245, 51, "S-RSM2 7803(?)", cRed),
    (245, 63, "S-WHM1 7803(A)", cRed),
    (245, 75, "S-BM4 7803(?)", cRed),
    (245, 92, "syn10 8017(A), syn26 8017(A)", cRed),
    (245, 104, "syn19 8109(A)", cRed),
    (245, 116, "p-SSM1 9303(P) **", cRed),
    (245, 128, "syn1 8101(S)", cRed),
    (245, 140, "S-PM2 7803(S)", cRed),
    (245, 152, "S-RSM88 7803(?)", cRed),
    (265, 166, "BAC9D04 uncultured podovirus (?)", black),
    // 海洋 Synechococcus
    (212, 118, "SynWH8020 B", cBlue), (212, 152, "SynWH8012", cBlue), (212, 184, "SynCC9902 4", cBlue),
    (212, 240, "SynCC9902 1, SynCC9902 2, SynCC9902 3", cBlue),
    (212, 270, "SynCC9605 2, SynCC9605 3", cBlue),
    (212, 300, "SynWH8109", cBlue), (212, 340, "SynWH8102 1", cBlue),
    (212, 362, "SynWH8103 A", cBlue), (212, 384, "SynWH8102 D", cBlue),
    (212, 402, "SynWH8018 C", cBlue), (212, 434, "SynWH8018 A", cBlue),
    (212, 466, "SynWH7803", cBlue),
    // Prochlorococcus 病毒 group 1 & 2
    (236, 470, "\"S-ShM1 6501(S)\"", cRed), (236, 482, "\"S-ShM1 6501(S)\"", cRed),
    (236, 494, "P-SSM4 NATL2A(P), P-RSM2 NATL2A(Δ)", cRed),
    (236, 506, "P-SSM2 NATL2A(P)", cRed), (236, 518, "P-RSM3 NATL2A(Δ)", cRed),
    (236, 530, "P-SSM4 9303(P)", cRed), (236, 542, "P-SSM10 NATL2A(P)", cRed),
    // HL Prochlorococcus
    (238, 566, "ProMED4", cGreen), (238, 578, "ProMIT9515", cGreen), (255, 590, "ProMIT9302", cGreen),
    (255, 602, "ProMIT9312", cGreen),
    // Prochlorococcus 病毒 group 2
    (255, 614, "P-SSM2 NATL1A(P)", cRed), (255, 626, "P-SSM3 NATL2A(P)", cRed),
    (255, 638, "P-SSM3 NATL1A(P)", cRed), (255, 650, "P-RSM6 NATL1A(P)", cRed),
    (255, 662, "P-SSM8 9211(P)", cRed),
    // LL Prochlorococcus
    (240, 676, "ProNATL2A", cGreen), (240, 688, "ProMIT9211", cGreen), (240, 700, "ProSS120", cGreen),
    (240, 712, "ProMIT9313", cGreen), (265, 724, "ProMIT9303", cGreen),
    // Prochlorococcus 病毒（底部）
    (285, 690, "P-SSM5 9515", cRed), (285, 702, "P-SSP7 MED4", cRed), (285, 714, "P-GSP1 MED4", cRed),
    (285, 726, "P-SSP3 9312", cRed), (285, 738, "P-SSP6 9515", cRed),
    // 淡水蓝细菌
    (240, 744, "Anab 4", black), (240, 752, "Anab 2", black), (240, 760, "Anab 3", black),
    (240, 768, "Anab 1", black), (240, 776, "Syncy 1", black), (240, 784, "Syncy 2", black),
    (240, 792, "Thermo 3", black), (240, 800, "Thermo 1", black), (240, 808, "Thermo 2", black),
    (270, 816, "Gloe A", black),
  ) { L(x, y, t, c) }
  // 情境标题文字
  for (x, y, t, c) in (
    (500, 32, "Synechococcus", cRed), (500, 52, "myoviruses", cRed),
    (395, 190, "marine", cBlue), (395, 208, "Synechococcus", cBlue),
    (495, 322, "Prochlorococcus", cRed), (495, 338, "myovirus group 1", cRed),
    (500, 388, "HL Prochlorococcus", cGreen),
    (505, 440, "Prochlorococcus", cRed), (505, 456, "myovirus group 2", cRed),
    (400, 500, "LL Prochlorococcus", cGreen),
    (300, 640, "Prochlorococcus", black), (300, 656, "podoviruses", black),
    (390, 690, "freshwater cyanobacteria", cBlue),
  ) { draw.content(P(x, y), text(size: 6.8pt, weight: "bold", fill: c)[#t], anchor: "west") }
  // A 面板支持度数值
  for (x, y, t) in (
    (128, 72, "75/41"), (118, 190, "97/72"), (132, 246, "89/60"), (140, 300, "55/-"),
    (118, 356, "61/71"), (120, 430, "99/90"), (128, 490, "91/-"), (128, 560, "99/90"),
    (132, 610, "92/82"), (120, 640, "66/71"), (120, 690, "78/76"),
  ) { N(x, y, t) }
  // A 面板比例尺
  draw.line(P(120, 840), P(190, 840), stroke: 1.2pt)
  draw.content(P(155, 854), text(size: 6.4pt)[每个位点 0.1 次替换], anchor: "center")

  // ==================== 面板 B ====================
  draw.content(P(660, 58), text(size: 11pt)[B], anchor: "north-west")
  let segs-b = (
    (720, 30, 720, 840), (720, 60, 760, 60), (760, 36, 760, 84), (760, 36, 800, 36),
    (760, 52, 800, 52), (760, 70, 800, 70), (760, 84, 800, 84),
    (720, 120, 760, 120), (760, 96, 760, 142), (760, 96, 800, 96), (760, 118, 800, 118),
    (760, 128, 800, 128), (760, 142, 800, 142),
    (720, 160, 760, 160), (760, 150, 760, 172), (760, 150, 800, 150), (760, 172, 800, 172),
    (720, 190, 760, 190), (760, 182, 760, 198), (760, 182, 800, 182), (760, 198, 800, 198),
    // 海洋 Synechococcus
    (720, 250, 760, 250), (760, 214, 760, 290), (760, 214, 800, 214), (760, 235, 800, 235),
    (760, 256, 800, 256), (760, 270, 800, 270), (760, 290, 800, 290),
    // Prochlorococcus 大分支
    (720, 430, 800, 430), (800, 360, 800, 520), (800, 360, 850, 360), (800, 400, 850, 400),
    (800, 440, 850, 440), (800, 475, 850, 475), (800, 520, 850, 520),
    (800, 560, 850, 560), (800, 600, 850, 600), (800, 640, 850, 640), (800, 670, 850, 670),
    (800, 700, 850, 700),
    // 蓝细菌下部
    (720, 750, 780, 750), (780, 730, 780, 770), (780, 730, 840, 730), (780, 750, 840, 750),
    (780, 770, 840, 770),
    (720, 800, 760, 800), (760, 788, 760, 812), (760, 788, 820, 788), (760, 812, 820, 812),
  )
  for s in segs-b { T(s.at(0), s.at(1), s.at(2), s.at(3)) }
  // B 面板叶子标签
  for (x, y, t, c) in (
    (805, 34, "syn10 8017(Δ)", cRed), (805, 44, "syn26 8017(Δ)", cRed), (805, 54, "syn19 8012(Δ)", cRed),
    (805, 72, "S-RSM2 7803(?)", cRed), (805, 84, "S-SM1 6501(S)", cRed),
    (805, 98, "S-PM2 7803(S)", cRed), (805, 108, "S-SSM5 8102(Δ)", cRed),
    (805, 120, "S-SSM2 8102(Δ)", cRed), (805, 130, "S-SM2 8102(Δ)", cRed),
    (805, 140, "syn1 8101(S)", cRed), (805, 152, "S-SSM3 8018(A)", cRed),
    (805, 164, "syn30 8018(A)", cRed), (805, 176, "S-BM4 7803(?)", cRed),
    (805, 192, "S-PM2 7803(S)", cRed),
    // marine Synechococcus
    (805, 214, "SynWH8109", cBlue), (805, 226, "SynCC9902 1, SynCC9902 2", cBlue),
    (805, 238, "SynWH8017, SynWH8018", cBlue), (805, 250, "SynWH8012", cBlue),
    (805, 262, "SynCC9605 1, SynCC9605 2", cBlue), (805, 274, "SynWH8102 1, SynWH8102 2", cBlue),
    (805, 286, "SynWH8103", cBlue), (805, 298, "SynWH8101", cBlue),
    (805, 310, "SynWH8020", cBlue), (850, 340, "SynWH8102", cBlue),
    // Prochlorococcus 系列
    (855, 360, "ProMIT9215", cGreen), (855, 375, "ProMIT9312", cGreen), (855, 390, "ProMIT9302", cGreen),
    (855, 405, "ProMIT9515", cGreen), (855, 420, "ProMED4", cGreen),
    (855, 440, "ProNATL2A", cGreen), (855, 455, "ProNATL1A", cGreen),
    (855, 475, "ProSS120", cGreen), (855, 490, "ProMIT9211", cGreen),
    (855, 505, "ProMIT9313", cGreen), (855, 520, "ProMIT9303", cGreen),
    // Prochlorococcus 病毒
    (855, 560, "P-SSM4 NATL2A(P)", cRed), (855, 575, "P-RSM3 NATL2A(Δ)", cRed),
    (855, 590, "P-RSM2 NATL2A(Δ)", cRed), (855, 605, "P-SSM2 NATL2A(Δ)", cRed),
    // 淡水蓝细菌 / 其它
    (845, 728, "Anab A", black), (845, 740, "Anab B", black), (845, 752, "Arabidopsis", black),
    (845, 770, "Thermo 2", black), (845, 782, "Thermo 1", black),
    (825, 794, "Syncy", black), (825, 806, "Syncy 2", black), (825, 818, "Gloe", black),
  ) { L(x, y, t, c) }
  // B 情境标题
  for (x, y, t, c) in (
    (1010, 90, "Synechococcus", cRed), (1010, 106, "myoviruses", cRed),
    (915, 250, "marine", cBlue), (915, 266, "Synechococcus", cBlue),
    (1000, 330, "HL Prochlorococcus", cGreen),
    (1005, 450, "LL Prochlorococcus", cGreen),
    (1000, 600, "Prochlorococcus", cRed), (1000, 616, "myoviruses", cRed),
    (1000, 720, "freshwater", cBlue), (1000, 736, "cyanobacteria", cBlue),
  ) { draw.content(P(x, y), text(size: 6.8pt, weight: "bold", fill: c)[#t], anchor: "west") }
  // B 支持度
  for (x, y, t) in (
    (850, 300, "100/84"), (845, 360, "96/79"), (735, 420, "99/67"), (740, 470, "62/-"),
    (745, 520, "100/86"), (745, 600, "100/100"), (745, 640, "100/93"), (745, 700, "91/81"),
  ) { N(x, y, t) }
  draw.line(P(680, 840), P(750, 840), stroke: 1.2pt)
  draw.content(P(715, 854), text(size: 6.4pt)[每个位点 0.1 次替换], anchor: "center")
})
