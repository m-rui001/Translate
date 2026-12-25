// 图 Box 1.1：染色质免疫共沉淀测序（ChIP-seq）流程与基因组浏览器信号轨道
#set page(width: 13cm, height: (13 * 865 / 1403) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1403
#let H = 865
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grey = rgb("#a8a8a8")
#let cyan = rgb("#38a8c8")
#let red = rgb("#e03030")
#let purple = rgb("#c050a0")
#let orange = rgb("#e07820")
#let green = rgb("#2c9a40")
#let blue = rgb("#3080c0")
#let ab = rgb("#3a6ab0")

// 文字
#let t(x, y, s, size: 3.9pt, col: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: anchor)
}
// 单个核小体（灰色缠绕 + 黑线）
#let nuc(x, y, s: 1.0) = {
  draw.bezier(P(x - 38 * s, y - 6 * s), P(x + 38 * s, y + 8 * s), P(x - 5 * s, y - 30 * s), P(x + 5 * s, y + 30 * s), stroke: (paint: grey, thickness: 6pt * s))
  draw.bezier(P(x - 34 * s, y - 18 * s), P(x + 34 * s, y - 10 * s), P(x - 10 * s, y - 28 * s), P(x + 10 * s, y + 2 * s), stroke: 3pt + ink)
  draw.bezier(P(x - 30 * s, y + 14 * s), P(x + 30 * s, y + 18 * s), P(x - 8 * s, y + 30 * s), P(x + 10 * s, y - 2 * s), stroke: 3pt + ink)
}
// 小圆标记（甲基化组蛋白尾）及其连接线
#let mark(x, y, col, stemToY) = {
  draw.line(P(x, y + 10), P(x, stemToY), stroke: 2.6pt + ink)
  draw.circle(P(x, y), radius: 10 * u, fill: col, stroke: 2pt + ink)
}
// 蓝色抗体（Y 形）
#let antibody(x, y) = {
  draw.line(P(x, y + 22), P(x, y - 2), stroke: 2.4pt + ab)
  draw.line(P(x, y - 2), P(x - 14, y - 22), stroke: 2.4pt + ab)
  draw.line(P(x, y - 2), P(x + 14, y - 22), stroke: 2.4pt + ab)
}
// 粗黑箭头
#let arrow(x1, y1, x2, y2, lw: 5pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: 1.3, fill: ink))
}
// 信号轨道：给定 (x, 高度) 折线，向下填充到基线
#let track(base, pts, col, x0: 735, x1: 1325) = {
  let poly = ((x0, base),)
  for (x, h) in pts {
    poly.push((x, base - h))
  }
  poly.push((x1, base))
  let pp = poly.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp, close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：ChIP 流程 =================
  // 顶部：交联染色质（两种组蛋白修饰群落）
  nuc(140, 150)
  nuc(205, 160)
  nuc(270, 150)
  nuc(330, 135)
  nuc(385, 115)
  mark(100, 98, cyan, 142)
  mark(168, 110, cyan, 148)
  mark(230, 100, cyan, 144)
  mark(288, 90, cyan, 132)
  nuc(430, 190)
  nuc(495, 185)
  nuc(560, 175)
  nuc(625, 165)
  mark(425, 148, red, 185)
  mark(490, 155, red, 183)
  mark(555, 160, red, 175)
  mark(625, 165, red, 170)
  // 说明文字
  t(68, 238, "• 甲醛交联", size: 4.5pt, anchor: "west")
  t(68, 262, "• 剪切至 150–500 bp", size: 4.5pt, anchor: "west")
  t(68, 286, "蛋白质/DNA 片段", size: 4.5pt, anchor: "west")
  // 向下箭头
  arrow(337, 232, 337, 290, lw: 5pt)

  // 中段：片段化后的染色质
  nuc(140, 385)
  nuc(205, 395)
  nuc(262, 348)
  nuc(345, 360)
  nuc(372, 402)
  mark(130, 328, cyan, 375)
  mark(155, 382, cyan, 388)
  mark(278, 355, cyan, 352)
  mark(362, 412, cyan, 395)
  nuc(390, 332)
  nuc(455, 335)
  mark(360, 310, red, 330)
  mark(438, 318, red, 332)
  nuc(462, 425)
  nuc(530, 430)
  mark(442, 408, red, 422)
  mark(512, 408, red, 426)
  // 免疫纯化
  t(245, 495, "免疫纯化", size: 4.5pt)
  t(245, 515, "（例如 H3K4me3）", size: 4.5pt)
  arrow(337, 490, 337, 548, lw: 5pt)
  antibody(385, 505)

  // 下段：免疫沉淀富集（固相载体 + 抗体 + 目标核小体）
  draw.rect(P(88, 588), P(100, 778), radius: 6 * u, fill: rgb("#c8c8c8"), stroke: 1.6pt + rgb("#888888"))
  antibody(125, 608)
  antibody(125, 680)
  antibody(125, 746)
  nuc(208, 600, s: 0.85)
  nuc(268, 620, s: 0.85)
  nuc(212, 680, s: 0.85)
  nuc(275, 702, s: 0.85)
  nuc(235, 762, s: 0.85)
  mark(198, 572, cyan, 598)
  mark(248, 590, cyan, 612)
  mark(205, 652, cyan, 678)
  mark(258, 665, cyan, 690)
  mark(228, 735, cyan, 758)
  // 去交联与 DNA 纯化
  t(315, 590, "• 去交联", size: 4.5pt, anchor: "west")
  t(315, 612, "• DNA 纯化", size: 4.5pt, anchor: "west")
  arrow(332, 672, 392, 672, lw: 10pt)
  // 纯化的 DNA 片段
  draw.line(P(462, 608), P(584, 608), stroke: 5pt + ink)
  draw.line(P(488, 642), P(588, 642), stroke: 5pt + ink)
  draw.line(P(452, 682), P(542, 682), stroke: 5pt + ink)
  draw.line(P(512, 718), P(608, 718), stroke: 5pt + ink)
  arrow(522, 730, 525, 770, lw: 5pt)
  // 检测方式
  t(380, 742, "检测：", size: 4.5pt, anchor: "west")
  t(380, 765, "• PCR", size: 4.5pt, anchor: "west")
  t(380, 788, "⇒ 获取单个目标基因的信息", size: 4.5pt, anchor: "west")
  t(380, 811, "• 高通量测序", size: 4.5pt, anchor: "west")
  t(380, 834, "⇒ 获取全基因组信息", size: 4.5pt, anchor: "west")

  // ================= 右侧：基因组浏览器 =================
  t(735, 104, "15 号染色体", size: 5.2pt, anchor: "west")
  // 染色体区段坐标尺
  draw.line(P(735, 148), P(1328, 148), stroke: 5pt + ink)
  for (x, lab) in ((772, "101,900 kb"), (890, "102,000 kb"), (1002, "102,100 kb"), (1112, "102,200 kb"), (1218, "102,300 kb")) {
    draw.line(P(x, 148), P(x, 158), stroke: 2pt + ink)
    t(x, 134, lab, size: 3.2pt)
  }
  // --- 轨道 1：H3K4me3（紫） ---
  t(735, 172, "H3K4me3", size: 4.7pt, col: purple, weight: "bold", anchor: "west")
  t(735, 188, "0-792", size: 3.4pt, col: purple, anchor: "west")
  track(252, ((745, 6), (760, 4), (770, 8), (790, 5), (800, 10), (810, 4), (825, 12), (840, 6), (860, 20), (875, 8), (890, 25), (900, 10), (920, 12), (940, 5), (960, 58), (975, 8), (985, 20), (1000, 8), (1010, 10), (1025, 22), (1040, 10), (1060, 16), (1070, 8), (1090, 18), (1100, 22), (1110, 10), (1120, 30), (1130, 12), (1142, 42), (1152, 10), (1162, 32), (1172, 45), (1182, 12), (1195, 30), (1205, 22), (1220, 32), (1235, 10), (1250, 12), (1265, 28), (1280, 22), (1300, 10), (1320, 12)), purple)
  // --- 轨道 2：H3K27me3（橙） ---
  t(735, 268, "H3K27me3", size: 4.7pt, col: orange, weight: "bold", anchor: "west")
  t(735, 284, "0-572", size: 3.4pt, col: orange, anchor: "west")
  track(338, ((745, 3), (800, 2), (860, 4), (900, 2), (940, 4), (965, 22), (980, 6), (1000, 4), (1040, 6), (1080, 10), (1095, 24), (1110, 40), (1125, 20), (1138, 60), (1148, 28), (1160, 50), (1175, 12), (1190, 8), (1220, 4), (1250, 4), (1280, 5), (1300, 8), (1318, 35), (1324, 65)), orange)
  // --- 轨道 3：H3K36me3（绿） ---
  t(735, 356, "H3K36me3", size: 4.7pt, col: green, weight: "bold", anchor: "west")
  t(735, 372, "0-50", size: 3.4pt, col: green, anchor: "west")
  track(426, ((745, 3), (800, 2), (860, 4), (890, 6), (920, 3), (960, 8), (975, 18), (985, 52), (998, 24), (1012, 18), (1025, 30), (1040, 20), (1052, 45), (1065, 28), (1078, 32), (1090, 18), (1105, 30), (1118, 16), (1130, 36), (1142, 30), (1152, 48), (1162, 60), (1172, 38), (1185, 52), (1198, 22), (1212, 32), (1225, 45), (1240, 50), (1255, 30), (1268, 20), (1282, 42), (1295, 55), (1315, 36)), green)
  // --- 轨道 4：H3K27me3（黑） ---
  t(735, 444, "H3K27me3", size: 4.7pt, weight: "bold", anchor: "west")
  t(735, 460, "0-63", size: 3.4pt, anchor: "west")
  track(514, ((745, 6), (755, 10), (768, 6), (780, 8), (792, 16), (805, 10), (818, 22), (830, 12), (845, 24), (858, 14), (872, 30), (885, 12), (900, 8), (920, 6), (940, 10), (955, 22), (965, 32), (978, 26), (995, 14), (1010, 30), (1022, 12), (1040, 18), (1058, 8), (1075, 16), (1090, 10), (1110, 26), (1125, 14), (1140, 10), (1155, 18), (1170, 24), (1185, 14), (1200, 30), (1215, 12), (1235, 8), (1255, 14), (1270, 24), (1285, 22), (1298, 48), (1310, 38)), ink)
  // --- 轨道 5：RNA（蓝） ---
  t(735, 532, "RNA", size: 4.7pt, col: blue, weight: "bold", anchor: "west")
  t(735, 548, "0-200", size: 3.4pt, col: blue, anchor: "west")
  track(604, ((745, 4), (800, 3), (860, 4), (900, 2), (945, 6), (954, 78), (962, 20), (972, 72), (980, 18), (988, 76), (996, 30), (1005, 8), (1020, 4), (1060, 4), (1090, 6), (1120, 4), (1140, 6), (1148, 30), (1158, 20), (1168, 65), (1178, 24), (1188, 42), (1198, 10), (1208, 8), (1215, 4), (1228, 30), (1238, 8), (1250, 48), (1260, 14), (1272, 40), (1282, 22), (1292, 36), (1305, 10), (1320, 12)), blue)
  // 底部分隔线
  draw.line(P(735, 616), P(1328, 616), stroke: 1.4pt + rgb("#888888"))
  // 基因注释（外显子盒 + 基因名）
  for (i, item) in (
    (722, 756, "Krt1"), (780, 812, "Krt76"), (822, 840, "Krt4"), (852, 884, "Krt78"),
    (898, 916, "Krt8"), (926, 952, "Krt18"), (984, 1004, "Eif4b"), (1032, 1054, "Tns2"),
    (1060, 1078, "Igfbp6"), (1086, 1104, "Csad"), (1108, 1130, "Zfp740"), (1136, 1166, "Rarg"),
    (1218, 1246, "Mfsd5"), (1252, 1278, "Espl1"), (1282, 1298, "Myg1"), (1304, 1322, "Sp7")
  ).enumerate() {
    let (x1, x2, g) = item
    draw.rect(P(x1, 620), P(x2, 640), fill: ink, stroke: none)
    draw.line(P(x1, 630), P(x2, 630), stroke: 6pt + ink)
    t((x1 + x2) / 2, if calc.even(i) { 665 } else { 688 }, g, size: 3.0pt)
  }
})
