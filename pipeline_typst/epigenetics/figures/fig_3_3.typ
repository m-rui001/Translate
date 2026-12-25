// 图 3.3：trxG 与 PcG 蛋白对核小体的修饰及染色质重塑调控（a–d）
#set page(width: 13cm, height: (13 * 1394 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1394
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let gdna = rgb("#2f8a3a")
#let me-c = rgb("#a8c84a")
#let flag-c = rgb("#5a9fd4")
#let tm-c = rgb("#e07a3a")
#let ub-c = rgb("#7aaed4")
#let red-c = rgb("#d84030")

// 六边形小标签（Me）
#let hex(x, y, col) = {
  let pts = ()
  for i in range(6) {
    let a = (i * 60 + 30) * 1deg
    pts.push(P(x + 12 * calc.cos(a), y + 12 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: col, stroke: 0.8pt + rgb("#444444"))
  draw.content(P(x, y), text(size: 3.8pt, "Me"), anchor: "center")
}

// 蓝色小旗（ac）
#let flag(x, y) = {
  draw.line(P(x, y - 18), P(x, y + 14), stroke: 1.2pt + ink)
  draw.line(P(x, y - 18), P(x + 16, y - 10), P(x, y - 3), close: true, fill: flag-c, stroke: 0.8pt + ink)
}

// 橙色三球（H3K27me3）
#let me3(x, y) = {
  for (dx, dy) in ((0, 0), (10, -6), (20, 0)) {
    draw.circle(P(x + dx, y + dy), radius: 6.5 * u, fill: tm-c, stroke: 0.7pt + rgb("#8a4518"))
    draw.circle(P(x + dx - 2, y + dy - 2), radius: 2.5 * u, fill: white.transparentize(45%), stroke: none)
  }
}

// 蓝色 Ub 圆
#let ub(x, y) = {
  draw.circle(P(x, y), radius: 12 * u, fill: ub-c, stroke: 0.8pt + rgb("#3a5a8a"))
  draw.content(P(x, y), text(size: 3.5pt, fill: white, "Ub"), anchor: "center")
}

// 核小体（灰桶 + 黑色缠绕线 + 绿色 DNA 穿过）
#let nuc(x, y, fill-col: rgb("#b8b8b8"), dna: true, w: 1.0) = {
  draw.circle(P(x, y), radius: (17 * w * u, 27 * w * u), fill: fill-col, stroke: 1pt + rgb("#666666"))
  draw.circle(P(x - 4 * w, y), radius: (10 * w * u, 23 * w * u), fill: fill-col.lighten(35%), stroke: 0.7pt + rgb("#888888"))
  // 黑色 DNA 缠绕
  draw.bezier(P(x - 14 * w, y + 16), P(x + 14 * w, y - 12), P(x - 24 * w, y - 12), P(x + 24 * w, y + 16), stroke: 1.3pt + ink)
  if dna {
    draw.bezier(P(x - 28, y + 12), P(x + 28, y - 6), P(x - 15, y - 6), P(x + 12, y + 12), stroke: 2.4pt + gdna)
  }
}

// PRE 元件
#let pre(x1, x2, y, label: "PRE") = {
  draw.rect(P(x1, y - 15), P(x2, y + 15), radius: 6 * u, fill: rgb("#c8c8c8"), stroke: 1pt + rgb("#666666"))
  draw.content(P((x1 + x2) / 2, y), text(size: 4.6pt, weight: "bold", label), anchor: "center")
}

// 核小体阵列（等间距）
#let array(y, xs, w: 1.0, dna-x1: none, dna-x2: none) = {
  let x1 = if dna-x1 == none { xs.first() - 20 } else { dna-x1 }
  let x2 = if dna-x2 == none { xs.last() + 20 } else { dna-x2 }
  draw.line(P(x1, y + 6), P(x2, y - 4), stroke: 2.4pt + gdna)
  for x in xs { nuc(x, y, w: w) }
}

// 大灰色箭头
#let garr(x1, y1, x2, y2, th: 7pt, sc: 2.2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#c0c0c0"), thickness: th), mark: (end: "stealth", scale: sc, fill: rgb("#c0c0c0")))
}

// 小黑色弯箭头
#let barr(p0, p3, p1, p2, th: 1.6pt) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: th), mark: (end: "stealth", scale: 0.6, fill: ink))
}

// 粗红色 T 形/条（抑制）
#let redbar(x1, x2, y, tbar: false) = {
  draw.line(P(x1, y), P(x2, y), stroke: 9pt + red-c)
  if tbar {
    draw.line(P(x1, y - 28), P(x1, y + 28), stroke: 9pt + red-c)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：起始染色质 =================
  draw.line(P(510, 100), P(1100, 90), stroke: 2.6pt + gdna)
  nuc(535, 95)
  pre(612, 700, 92)
  for x in (770, 830, 888, 946, 1002, 1058) { nuc(x, 95) }
  // 转录箭头
  draw.line(P(1062, 70), P(1062, 42), P(1105, 42), stroke: (paint: rgb("#777777"), thickness: 2.4pt), mark: (end: "stealth", scale: 0.9, fill: rgb("#777777")))
  // 两条大灰箭头
  garr(552, 158, 470, 232, sc: 1.8)
  garr(1000, 158, 1120, 232, sc: 1.8)

  // 面板标号
  for (x, y, s) in ((355, 285, "a"), (908, 285, "b"), (120, 745, "c"), (908, 745, "d")) {
    draw.content(P(x, y), text(size: 7.0pt, weight: "bold", s), anchor: "west")
  }

  // ================= 面板 a =================
  draw.line(P(405, 418), P(880, 400), stroke: 2.6pt + gdna)
  nuc(430, 412)
  pre(460, 540, 408, label: "PRE")
  nuc(575, 410)
  nuc(628, 410, fill-col: rgb("#c8d8b0"))
  nuc(683, 410)
  nuc(738, 410)
  nuc(793, 410)
  nuc(850, 410)
  hex(425, 350, me-c)
  flag(628, 368)
  hex(680, 358, me-c)
  // 蛋白：CBP（蓝）、TRX（绿）、TF（黄）
  draw.circle(P(555, 305), radius: (42 * u, 28 * u), fill: rgb("#5a9fd4"), stroke: 1pt + ink)
  draw.content(P(555, 305), text(size: 4.5pt, weight: "bold", "CBP"), anchor: "center")
  draw.circle(P(548, 358), radius: 28 * u, fill: rgb("#6a9a6a"), stroke: 1pt + ink)
  draw.content(P(548, 358), text(size: 4.3pt, weight: "bold", "TRX"), anchor: "center")
  draw.circle(P(562, 402), radius: (15 * u, 32 * u), fill: rgb("#e8b830"), stroke: 1pt + ink)
  draw.content(P(562, 398), text(size: 4.3pt, weight: "bold", "TF"), anchor: "center")
  draw.content(P(598, 390), text(size: 4.5pt, weight: "bold", fill: rgb("#3a7a3a"), "ASH1"), anchor: "center")
  // 弯箭头
  barr((515, 305), (438, 348), (475, 298), (445, 305))
  barr((590, 312), (632, 355), (625, 310), (652, 325))
  barr((568, 404), (672, 355), (590, 388), (635, 368), th: 2pt)
  // 转录箭头
  draw.line(P(720, 408), P(720, 362), P(790, 362), stroke: (paint: rgb("#999999"), thickness: 3pt), mark: (end: "stealth", scale: 1.0, fill: rgb("#999999")))
  // 说明
  draw.content(P(478, 512), text(size: 5.3pt, weight: "bold", "trxG 蛋白对核小体的修饰"), anchor: "center")
  draw.content(P(478, 545), text(size: 5.3pt, weight: "bold", "（ASH1、TRX）"), anchor: "center")
  // “解除抑制” 红色横条
  redbar(600, 752, 462)
  draw.content(P(676, 462), text(size: 5.0pt, weight: "bold", fill: white, "解除抑制"), anchor: "center")

  // ================= 面板 b =================
  draw.line(P(920, 440), P(1400, 420), stroke: 2.6pt + gdna)
  // PRC1 / PRC2 红色蛋白
  draw.circle(P(965, 315), radius: (42 * u, 52 * u), fill: red-c, stroke: 1pt + ink)
  draw.content(P(965, 315), text(size: 4.5pt, weight: "bold", fill: white, rotate(-65deg, reflow: true)[PRC1]), anchor: "center")
  draw.circle(P(990, 360), radius: (44 * u, 58 * u), fill: rgb("#e06440"), stroke: 1pt + ink)
  draw.content(P(990, 360), text(size: 4.5pt, weight: "bold", fill: white, "PRC2"), anchor: "center")
  nuc(945, 432)
  pre(952, 1022, 430)
  nuc(1058, 432)
  nuc(1110, 432)
  nuc(1160, 432)
  nuc(1215, 432)
  nuc(1270, 432)
  nuc(1325, 432)
  nuc(1380, 432)
  me3(925, 390)
  me3(1048, 390)
  me3(1142, 390)
  barr((935, 322), (918, 378), (900, 340), (905, 370))
  barr((1020, 320), (1160, 375), (1070, 310), (1120, 330))
  // 右侧虚线箭头
  draw.line(P(1385, 352), P(1428, 352), stroke: (paint: rgb("#999999"), thickness: 2pt, dash: "dashed"))
  draw.content(P(1120, 512), text(size: 5.3pt, weight: "bold", "PcG 蛋白对核小体的修饰"), anchor: "center")
  draw.content(P(1120, 545), text(size: 5.3pt, weight: "bold", "（PRC2）"), anchor: "center")

  // ================= 中部：上下通道箭头 =================
  // 左侧（面板 a 下方）
  garr(405, 620, 405, 715, sc: 1.4)
  garr(460, 715, 460, 620, sc: 1.4)
  // 右侧（面板 b 下方）
  garr(1175, 620, 1175, 715, sc: 1.4)
  garr(1230, 715, 1230, 620, sc: 1.4)
  // 红色 PRC1 蛋白（中右）
  draw.circle(P(1290, 645), radius: (55 * u, 34 * u), fill: red-c, stroke: 1pt + ink)
  draw.content(P(1290, 645), text(size: 4.6pt, weight: "bold", fill: white, "PRC1"), anchor: "center")

  // ================= 面板 c =================
  draw.line(P(205, 895), P(675, 880), stroke: 2.6pt + gdna)
  nuc(235, 890)
  pre(250, 322, 888)
  nuc(360, 888)
  nuc(470, 885)
  nuc(528, 885)
  nuc(640, 885)
  hex(225, 828, me-c)
  flag(355, 850)
  hex(520, 828, me-c)
  // SWI/SNF 与 KIS（绿色）
  draw.circle(P(350, 800), radius: (55 * u, 42 * u), fill: rgb("#7fb89a"), stroke: 1pt + ink)
  draw.content(P(350, 800), text(size: 4.5pt, weight: "bold", "SWI/SNF"), anchor: "center")
  draw.circle(P(590, 815), radius: (55 * u, 42 * u), fill: rgb("#7fb89a"), stroke: 1pt + ink)
  draw.content(P(590, 815), text(size: 4.5pt, weight: "bold", "KIS"), anchor: "center")
  // 黄色 TF
  draw.circle(P(272, 838), radius: (18 * u, 30 * u), fill: rgb("#e8c030"), stroke: 1pt + ink)
  draw.content(P(272, 838), text(size: 4.5pt, weight: "bold", "TF"), anchor: "center")
  // ATP→ADP
  draw.content(P(392, 750), text(size: 4.3pt, weight: "bold", "ATP"), anchor: "center")
  draw.content(P(455, 772), text(size: 4.3pt, weight: "bold", "ADP"), anchor: "center")
  barr((390, 760), (448, 775), (430, 745), (452, 758), th: 1.4pt)
  draw.content(P(622, 782), text(size: 4.3pt, weight: "bold", "ATP"), anchor: "center")
  draw.content(P(685, 805), text(size: 4.3pt, weight: "bold", "ADP"), anchor: "center")
  barr((620, 792), (678, 808), (660, 778), (682, 790), th: 1.4pt)
  // 抑制重塑（红色 T 形条）
  redbar(700, 868, 878, tbar: true)
  draw.content(P(784, 926), text(size: 5.5pt, weight: "bold", "抑制重塑"), anchor: "center")
  // 说明
  draw.content(P(478, 986), text(size: 5.3pt, weight: "bold", "trxG 蛋白识别修饰"), anchor: "center")
  draw.content(P(478, 1018), text(size: 5.3pt, weight: "bold", "（具有染色质重塑活性）"), anchor: "center")
  draw.content(P(478, 1050), text(size: 5.3pt, weight: "bold", "（SWI/SNF、KIS）"), anchor: "center")

  // ================= 面板 d =================
  draw.line(P(920, 895), P(1400, 880), stroke: 2.6pt + gdna)
  nuc(955, 888)
  pre(955, 1030, 886)
  nuc(1062, 886)
  // 密集排列的核小体（异染色质）
  for i in range(10) {
    nuc(1100 + i * 25, 886, w: 0.7)
  }
  ub(925, 848)
  ub(1262, 852)
  // 橙色 me3 标记
  for x in (1075, 1105, 1135, 1165, 1195, 1225, 1295, 1325, 1355) {
    draw.circle(P(x, 852), radius: 6 * u, fill: tm-c, stroke: 0.7pt + rgb("#8a4518"))
  }
  // PRC1（红色）
  draw.circle(P(990, 810), radius: (50 * u, 34 * u), fill: red-c, stroke: 1pt + ink)
  draw.content(P(990, 810), text(size: 4.6pt, weight: "bold", fill: white, "PRC1"), anchor: "center")
  barr((1010, 790), (1325, 840), (1120, 755), (1250, 770), th: 2.2pt)
  barr((960, 830), (940, 845), (950, 835), (945, 840), th: 1.4pt)
  // 红色 X 与虚线箭头
  draw.line(P(1300, 782), P(1340, 808), stroke: 2.6pt + red-c)
  draw.line(P(1300, 808), P(1340, 782), stroke: 2.6pt + red-c)
  draw.line(P(1320, 795), P(1420, 795), stroke: (paint: rgb("#999999"), thickness: 2pt, dash: "dashed"))
  draw.content(P(1120, 986), text(size: 5.3pt, weight: "bold", "PcG 蛋白识别修饰"), anchor: "center")
  draw.content(P(1120, 1018), text(size: 5.3pt, weight: "bold", "（PRC1）"), anchor: "center")

  // ================= 底部结果与图例 =================
  garr(415, 1095, 415, 1178, sc: 1.6)
  draw.content(P(415, 1222), text(size: 5.6pt, weight: "bold", "活跃转录"), anchor: "center")
  garr(1185, 1095, 1185, 1178, sc: 1.6)
  draw.content(P(1185, 1222), text(size: 5.6pt, weight: "bold", "可遗传的抑制"), anchor: "center")

  draw.rect(P(380, 1265), P(1450, 1345), fill: rgb("#f0f0f0"), stroke: 1pt + rgb("#888888"))
  hex(430, 1305, me-c)
  draw.content(P(452, 1305), text(size: 5.0pt, "H3K4me3"), anchor: "west")
  hex(545, 1305, me-c)
  draw.content(P(567, 1305), text(size: 5.0pt, "H3K36me2/3"), anchor: "west")
  flag(700, 1300)
  draw.content(P(722, 1305), text(size: 5.0pt, "H3K27ac"), anchor: "west")
  me3(818, 1302)
  draw.content(P(850, 1305), text(size: 5.0pt, "H3K27me3"), anchor: "west")
  ub(975, 1305)
  draw.content(P(1000, 1305), text(size: 5.0pt, "H2Bub1"), anchor: "west")
})
