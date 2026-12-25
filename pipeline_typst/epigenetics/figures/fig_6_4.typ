// 图 6.4：植物小 RNA 生物发生途径（miRNA、hp-siRNA、natsiRNA、次级 siRNA、hetsiRNA）
#set page(width: 13cm, height: (13 * 803 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 803
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let pol-c = rgb("#9fd0e8")
#let pol-b = rgb("#4a90b8")
#let dcl1 = rgb("#c8c8e0")
#let dcl2 = rgb("#8a8ad0")
#let dcl3 = rgb("#6a6ac0")
#let dcl4 = rgb("#3a3a98")
#let rdr-g = rgb("#7ab89a")
#let rdr-d = rgb("#1e8a7a")

// RNA 聚合酶椭圆
#let pol(x, y, label, rx: 52, ry: 24) = {
  draw.circle(P(x, y), radius: (rx * u, ry * u), fill: pol-c, stroke: 1.5pt + pol-b)
  draw.content(P(x, y), text(size: 8.6pt, label), anchor: "center")
}

// 细向下箭头
#let darr(x, y1, y2, lw: 2pt) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: 0.75, fill: ink))
}

// DCL / RDR 椭圆
#let blob(cx, cy, rx, ry, col, label, tsize: 8.6pt, tcol: ink) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: 1.5pt + rgb("#444444"))
  if label != "" {
    draw.content(P(cx, cy), text(size: tsize, fill: tcol, label), anchor: "center")
  }
}

// 小 RNA 双链（水平两条线 + 短竖齿）
#let duplex(x1, x2, y) = {
  draw.line(P(x1, y - 4), P(x2, y - 4), stroke: 2pt + rgb("#3a6ac0"))
  draw.line(P(x1 + 8, y + 4), P(x2 + 8, y + 4), stroke: 2pt + rgb("#d84a30"))
  let n = int((x2 - x1) / 9)
  for i in range(n + 1) {
    let x = x1 + i * 9
    draw.line(P(x, y - 8), P(x, y - 2), stroke: 1pt + rgb("#3a6ac0"))
    draw.line(P(x + 5, y + 2), P(x + 5, y + 8), stroke: 1pt + rgb("#d84a30"))
  }
}

// DNA 双线
#let dna2(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 1.8pt + ink)
  draw.line(P(x1, y + 7), P(x2, y + 7), stroke: 1.8pt + ink)
}

// 带框注释
#let boxlab(x1, x2, y1, y2, lines, tsize: 8pt, lgap: 22) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#e8e8e8"), stroke: 1.8pt + rgb("#555555"))
  let n = lines.len()
  for (i, s) in lines.enumerate() {
    let cy = (y1 + y2) / 2 + (i - (n - 1) / 2) * lgap
    draw.content(P((x1 + x2) / 2, cy), text(size: tsize, s), anchor: "center")
  }
}

// AAAAA 尾巴（小波浪）
#let poly(a, x, y) = {
  draw.content(P(x, y), text(size: 8pt, fill: rgb("#444444"), a), anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(55, 40), text(size: 12pt, weight: "bold", "a"), anchor: "west")
  draw.content(P(75, 78), text(size: 9pt, "miRNA"), anchor: "center")
  draw.content(P(345, 30), text(size: 13pt, weight: "bold", "PTGS"), anchor: "center")
  draw.content(P(302, 78), text(size: 8.6pt, "hp-siRNA"), anchor: "center")
  draw.content(P(520, 78), text(size: 8.6pt, "natsiRNA"), anchor: "center")
  draw.content(P(828, 40), text(size: 12pt, weight: "bold", "b"), anchor: "west")
  draw.content(P(992, 30), text(size: 12pt, weight: "bold", "PTGS/TGS"), anchor: "center")
  draw.content(P(905, 82), text(size: 8pt, "次级 siRNA"), anchor: "center")
  draw.content(P(1155, 40), text(size: 12pt, weight: "bold", "c"), anchor: "west")
  draw.content(P(1270, 30), text(size: 13pt, weight: "bold", "TGS"), anchor: "center")
  draw.content(P(1235, 78), text(size: 8.6pt, "hetsiRNA"), anchor: "center")

  // ===== 第 1 列：miRNA =====
  dna2(130, 250, 138)
  pol(78, 146, "Pol II")
  // pri-miRNA：转录曲线 + 发夹 + 红色加工位点 + polyA
  draw.bezier(P(58, 158), P(105, 205), P(40, 190), P(95, 200), stroke: 2pt + ink)
  draw.line(P(100, 200), P(165, 185), stroke: 2pt + ink)
  draw.line(P(105, 208), P(162, 194), stroke: 2pt + ink)
  draw.circle(P(175, 180), radius: 12 * u, stroke: 2pt + ink, fill: none)
  draw.line(P(108, 199), P(135, 194), stroke: 3.4pt + rgb("#d84a30"))
  draw.content(P(158, 256), text(size: 8.6pt, "pri-miRNA"), anchor: "center")
  poly("AAAAA", 122, 282)
  darr(108, 325, 385)
  draw.content(P(100, 406), text(size: 8.6pt, "pre-miRNA"), anchor: "center")
  // pre-miRNA 发夹穿过 DCL1
  draw.line(P(108, 438), P(130, 480), stroke: 1.8pt + ink)
  draw.line(P(118, 435), P(140, 475), stroke: 1.8pt + ink)
  blob(110, 465, 42, 30, dcl1, "DCL1")
  draw.line(P(105, 490), P(80, 512), stroke: 1.8pt + ink)
  draw.line(P(118, 492), P(95, 518), stroke: 1.8pt + ink)
  darr(110, 515, 585)
  duplex(55, 160, 600)
  draw.content(P(115, 625), text(size: 8.8pt, "20–22 nt"), anchor: "center")

  // ===== 第 2 列：hp-siRNA =====
  dna2(365, 495, 138)
  pol(315, 146, "Pol II")
  draw.bezier(P(295, 158), P(340, 205), P(278, 190), P(330, 200), stroke: 2pt + ink)
  draw.line(P(330, 200), P(398, 188), stroke: 2pt + ink)
  draw.line(P(332, 208), P(400, 196), stroke: 2pt + ink)
  draw.circle(P(410, 192), radius: 12 * u, stroke: 2pt + ink, fill: none)
  draw.content(P(400, 245), text(size: 8.6pt, "发夹 RNA"), anchor: "center")
  poly("AAAAA", 345, 286)
  darr(345, 325, 385)
  // DCL1-4 斜向排列
  blob(275, 508, 42, 29, dcl1, "")
  blob(333, 476, 39, 27, dcl2, "")
  blob(386, 445, 37, 26, dcl3, "")
  blob(430, 414, 35, 25, dcl4, "")
  draw.content(P(275, 508), text(size: 8.4pt, "DCL1"), anchor: "center")
  draw.content(P(333, 476), text(size: 8.4pt, "DCL2"), anchor: "center")
  draw.content(P(386, 445), text(size: 8.4pt, fill: white, "DCL3"), anchor: "center")
  draw.content(P(430, 414), text(size: 8.4pt, fill: white, "DCL4"), anchor: "center")
  // 发夹穿过 DCL4
  draw.line(P(385, 380), P(420, 395), stroke: 1.8pt + ink)
  draw.line(P(392, 372), P(428, 386), stroke: 1.8pt + ink)
  draw.circle(P(432, 368), radius: 10 * u, stroke: 1.8pt + ink, fill: none)
  darr(345, 540, 585)
  duplex(295, 400, 600)
  draw.content(P(345, 625), text(size: 8.8pt, "21–24 nt"), anchor: "center")

  // ===== 第 3 列：natsiRNA =====
  dna2(665, 795, 138)
  // Pol II 或 Pol IV：同一椭圆内分两行
  draw.circle(P(590, 145), radius: (66 * u, 25 * u), fill: pol-c, stroke: 1.5pt + pol-b)
  draw.content(P(590, 145), text(size: 8pt, "Pol II/IV"), anchor: "center")
  draw.bezier(P(550, 160), P(580, 195), P(530, 200), P(570, 205), stroke: 2pt + ink)
  // 正义与反义 RNA
  draw.line(P(660, 148), P(750, 146), stroke: 2pt + ink)
  poly("AAAAA", 475, 182)
  draw.line(P(560, 190), P(640, 190), stroke: 2pt + ink)
  draw.line(P(555, 197), P(635, 197), stroke: 2pt + ink)
  for i in range(8) {
    draw.line(P(572 + i * 8, 183), P(572 + i * 8, 190), stroke: 1pt + ink)
  }
  poly("AAAAA", 785, 164)
  darr(620, 240, 305)
  // RDR2 或 RDR4
  blob(575, 340, 58, 32, rdr-g, "", )
  draw.content(P(575, 329), text(size: 7pt, "RDR2 或"), anchor: "center")
  draw.content(P(575, 352), text(size: 7pt, "RDR4"), anchor: "center")
  dna2(640, 750, 330)
  draw.content(P(760, 358), text(size: 8pt, "dsRNA"), anchor: "center")
  draw.content(P(652, 298), text(size: 9pt, "?"), anchor: "center")
  darr(620, 365, 430)
  blob(595, 480, 96, 42, rgb("#c8c8e0"), "", )
  draw.content(P(595, 468), text(size: 7.2pt, "DCL1、DCL2"), anchor: "center")
  draw.content(P(595, 492), text(size: 7.2pt, "或 DCL3"), anchor: "center")
  for k in (0, 1, 2) {
    draw.line(P(698, 472 + k * 8), P(750, 472 + k * 8), stroke: 1.6pt + ink)
  }
  darr(620, 530, 585)
  duplex(555, 660, 600)
  draw.content(P(615, 625), text(size: 8.8pt, "21–24 nt"), anchor: "center")
  boxlab(530, 715, 642, 700, ("顺式或反式", "natsiRNA"), tsize: 7pt, lgap: 23)

  // ===== 第 4 列：次级 siRNA（PTGS 与 TGS） =====
  dna2(1030, 1160, 138)
  pol(950, 146, "Pol II")
  draw.bezier(P(930, 158), P(975, 208), P(915, 195), P(960, 205), stroke: 2pt + ink)
  poly("AAAAA", 975, 225)
  darr(1010, 245, 345)
  blob(940, 330, 48, 26, rdr-d, "RDR6", tcol: white)
  dna2(992, 1085, 325)
  poly("AAAAA", 1085, 305)
  draw.content(P(1082, 360), text(size: 8.4pt, "dsRNA"), anchor: "center")
  darr(1010, 365, 425)
  // DCL2 与 DCL4
  for k in (0, 1) {
    draw.line(P(885, 470 + k * 8), P(932, 470 + k * 8), stroke: 1.6pt + ink)
  }
  blob(975, 478, 40, 26, rgb("#8a8ad0"), "DCL2", tsize: 8.2pt)
  blob(1075, 458, 40, 26, dcl4, "DCL4", tcol: white, tsize: 8.2pt)
  for k in (0, 1) {
    draw.line(P(1015, 470 + k * 8), P(1035, 470 + k * 8), stroke: 1.6pt + ink)
  }
  darr(950, 505, 582)
  darr(1045, 490, 578)
  duplex(905, 960, 600)
  draw.content(P(932, 625), text(size: 8.8pt, "22 nt"), anchor: "center")
  duplex(1000, 1060, 600)
  draw.content(P(1030, 625), text(size: 8.8pt, "21 nt"), anchor: "center")
  boxlab(840, 1120, 642, 700, ("tasiRNA、phasiRNA", "easiRNA"), tsize: 7pt, lgap: 23)

  // ===== 第 5 列：hetsiRNA（TGS） =====
  dna2(1300, 1390, 138)
  pol(1245, 146, "Pol IV")
  draw.bezier(P(1225, 158), P(1262, 225), P(1205, 200), P(1250, 215), stroke: 2pt + ink)
  darr(1275, 240, 300)
  blob(1235, 345, 42, 29, rdr-g, "RDR2", tsize: 7.8pt)
  dna2(1275, 1360, 335)
  draw.content(P(1342, 363), text(size: 8.4pt, "dsRNA"), anchor: "center")
  darr(1275, 375, 430)
  blob(1240, 480, 42, 28, dcl3, "DCL3", tsize: 8.2pt, tcol: white)
  for k in (0, 1) {
    draw.line(P(1290, 472 + k * 8), P(1385, 472 + k * 8), stroke: 1.6pt + ink)
  }
  darr(1260, 520, 585)
  duplex(1225, 1330, 600)
  draw.content(P(1275, 625), text(size: 8.8pt, "24 nt"), anchor: "center")

  // ================= 底部大括号与效应 =================
  let bracket(x1, x2, y: 708, dy: 16) = {
    draw.line(P(x1, y + dy), P(x1, y), P(x2, y), P(x2, y + dy), stroke: 1.8pt + rgb("#666666"))
  }
  bracket(5, 815)
  bracket(845, 1155)
  bracket(1180, 1390)
  draw.content(P(410, 754), text(size: 9pt, "mRNA 切割与翻译抑制"), anchor: "center")
  draw.content(P(1000, 744), text(size: 8.6pt, "mRNA 切割与翻译抑制"), anchor: "center")
  draw.content(P(1000, 778), text(size: 8.6pt, "及 DNA 甲基化"), anchor: "center")
  draw.content(P(1285, 754), text(size: 9pt, "DNA 甲基化"), anchor: "center")
})
