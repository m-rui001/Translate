// 图 3.1：果蝇与哺乳动物的多梳抑制复合物 PRC1 和 PRC2（纯 CeTZ 重绘）
// 原图 1511×2273 px，坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 14cm, height: (14 * 2273 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 2273
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let fnt = ("Arial", "Noto Sans SC")
#let pt2px = 1 / (u * 28.3465)
#let ink = rgb("#1a1a1a")
#let line = rgb("#4a4a4a")
#let teal-bg = rgb("#63c2a6")
#let blue-bg = rgb("#6ec6f2")
#let blue = rgb("#1583c6")
#let dblue = rgb("#1c5f9e")
#let red = rgb("#e43a2d")
#let orange = rgb("#f2a51f")
#let yellow = rgb("#d8e02c")
#let green = rgb("#7db83a")
#let brown = rgb("#c68b52")
#let purple = rgb("#7b1f5c")
#let crimson = rgb("#c4122f")
#let magenta = rgb("#e63c7a")

// 居中文字（可多行）
#let lbl(x, y, lines, size: 8pt, fill: ink, weight: "regular", anchor: "center") = {
  let ls = if type(lines) == array { lines } else { (lines,) }
  let n = ls.len()
  let lh = size / 1pt * 1.2 * pt2px
  for (i, l) in ls.enumerate() {
    draw.content(P(x, y + (i - (n - 1) / 2) * lh),
      text(font: fnt, size: size, fill: fill, weight: weight, l), anchor: anchor)
  }
}

// 椭圆蛋白
#let oval(cx, cy, rx, ry, col, lines, size: 8.5pt, tcol: white, stroke: 0.8pt + rgb("#35586e")) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: col, stroke: stroke)
  lbl(cx, cy, lines, size: size, fill: tcol, weight: "bold")
}

// 六边形（左右尖角）催化亚基
#let hex(cx, cy, rx, ry, col, lines, size: 8pt) = {
  let pts = ((-rx, 0), (-rx * 0.62, -ry), (rx * 0.62, -ry), (rx, 0), (rx * 0.62, ry), (-rx * 0.62, ry))
  draw.line(..pts.map(p => P(cx + p.at(0), cy + p.at(1))), fill: col, stroke: 1.2pt + rgb("#a02018"), close: true)
  lbl(cx, cy, lines, size: size, fill: white, weight: "bold")
}

// 矩形（gene / 伴侣蛋白表）
#let box(x0, y0, x1, y1, lines, col: white, stroke: 0.8pt + ink, size: 6.8pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: stroke)
  lbl((x0 + x1) / 2, (y0 + y1) / 2, lines, size: size, fill: ink)
}

// 细箭头
#let arr(x0, y0, x1, y1, col: ink, th: 1.0pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th), mark: (end: "stealth", scale: 0.75, fill: col))
}

// 双向箭头
#let darr(x0, y0, x1, y1, col: ink, th: 1.2pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th),
    mark: (start: "stealth", end: "stealth", scale: 0.8, fill: col))
}

// 染色质结构域小椭圆 + 引线
#let chromodomain(x, y, tx, ty, lines) = {
  draw.line(P(x, y), P(tx, ty), stroke: 0.8pt + ink)
  draw.circle(P(tx, ty), radius: (11 * u, 10 * u), fill: dblue, stroke: 0.6pt + ink)
  lbl(x, y, lines, size: 6.4pt, fill: ink, anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 顶部标题 =====
  lbl(760, 26, "多梳抑制复合物 1（PRC1）", size: 11pt, weight: "bold")

  // 外框
  draw.rect(P(130, 82), P(1490, 1382), fill: none, stroke: 2pt + ink)

  // 背景分区
  draw.rect(P(150, 105), P(565, 540), fill: teal-bg, stroke: none)
  draw.rect(P(150, 570), P(565, 1010), fill: teal-bg, stroke: none)
  draw.rect(P(600, 105), P(1470, 540), fill: blue-bg, stroke: none)
  draw.rect(P(600, 570), P(1470, 1292), fill: blue-bg, stroke: none)

  // ===== 果蝇 PRC1 =====
  lbl(355, 132, "PRC1", size: 10pt, weight: "bold")
  chromodomain(203, 170, 250, 192, ("染色质", "结构域"))
  oval(273, 233, 65, 42, dblue, "Pc", size: 8.5pt)
  hex(357, 287, 60, 52, red, ("Sce", "(dRing)"), size: 8pt)
  oval(283, 405, 70, 53, orange, "Ph", size: 8.5pt, tcol: white)
  oval(430, 410, 82, 45, blue, "Psc/Su(z)2", size: 8pt)
  oval(355, 490, 66, 27, yellow, "Scm", size: 8pt, tcol: ink)

  // ===== 哺乳动物 cPRC1 =====
  lbl(960, 132, "cPRC1（PRC1,2,1.4）", size: 10pt, weight: "bold")
  chromodomain(790, 160, 838, 178, ("染色质", "结构域"))
  oval(862, 236, 58, 42, dblue, ("CBX", "2,4,6,7,8"), size: 7.2pt)
  hex(965, 296, 62, 54, red, "RING 1A/B", size: 7.8pt)
  oval(895, 410, 72, 55, orange, ("HPH/PHC", "1-3"), size: 8pt)
  oval(1070, 415, 88, 52, blue, "PCGF2,4", size: 8pt)

  // 催化亚基箭头
  darr(430, 287, 890, 287)
  box(548, 250, 712, 305, ("催化亚基", "H2Aub"), size: 7pt)

  // ===== 果蝇 dRAF/vPRC1 =====
  lbl(350, 600, "dRAF/vPRC1", size: 10pt, weight: "bold")
  hex(330, 707, 56, 46, red, ("Sce", "(dRing)"), size: 7.6pt)
  oval(415, 790, 85, 40, blue, "Psc/Su(z)2", size: 8pt)
  oval(300, 885, 85, 42, brown, "Kdm2", size: 8.5pt)

  // ===== 哺乳动物 vPRC1 =====
  oval(1050, 620, 75, 30, purple, "RYBP/YAF", size: 7.6pt)
  hex(955, 692, 65, 56, red, "RING 1A/B", size: 7.8pt)
  let pcgfx = (700, 812, 925, 1040, 1155, 1270)
  for (i, x) in pcgfx.enumerate() {
    oval(x, 890, 52, 32, blue, "PCGF " + str(i + 1), size: 7.6pt)
    arr(955, 762, x, 850, th: 0.9pt)
  }
  // 下游框
  arr(700, 926, 700, 996, th: 0.9pt)
  box(660, 1000, 762, 1158, ("BCOR", "KDM2B", "SKP1", "USP7"), size: 6.6pt)
  lbl(700, 1200, "vPRC1.1", size: 9pt, weight: "bold")

  arr(812, 926, 838, 996, th: 0.9pt)
  arr(925, 926, 905, 996, th: 0.9pt)
  lbl(928, 1052, "vPRC1.2/4", size: 9pt, weight: "bold")

  arr(1040, 926, 1130, 996, th: 0.9pt)
  arr(1155, 926, 1150, 996, th: 0.9pt)
  box(1100, 1000, 1200, 1158, ("AUTS2", "CKI2", "FBRS"), size: 6.6pt)
  lbl(1150, 1200, "vPRC1.3/5", size: 9pt, weight: "bold")

  arr(1270, 926, 1335, 996, th: 0.9pt)
  box(1275, 1000, 1402, 1248, ("CBX3", "E2F6-TDP1", "HDAC1/2", "HP1-G", "L3MBTL2", "MGA-MAX", "WDR5"), size: 6.4pt)
  lbl(1338, 1286, "vPRC1.6", size: 9pt, weight: "bold")

  lbl(350, 1085, "果蝇", size: 11pt, weight: "bold")
  lbl(1010, 1352, "哺乳动物", size: 11pt, weight: "bold")

  // ===== PRC2 =====
  lbl(760, 1452, "多梳抑制复合物 2（PRC2）", size: 11pt, weight: "bold")
  draw.rect(P(130, 1512), P(1490, 2248), fill: none, stroke: 2pt + ink)
  draw.rect(P(150, 1532), P(935, 2182), fill: teal-bg, stroke: none)
  draw.rect(P(960, 1532), P(1470, 2182), fill: blue-bg, stroke: none)

  // 果蝇 PRC2
  oval(280, 1652, 90, 52, blue, "Esc", size: 9pt)
  oval(400, 1790, 95, 120, green, ["Su(z)12"], size: 9pt, tcol: white, stroke: none)
  hex(540, 1732, 72, 66, orange, "E(z)", size: 9pt)
  oval(350, 1888, 100, 42, yellow, ("Caf1-55/", "Nurf55"), size: 8pt, tcol: ink)
  oval(650, 1858, 68, 32, crimson, "Pcl", size: 8.5pt)
  oval(660, 1988, 72, 38, magenta, ("AEBP2/", "Jing"), size: 8pt)
  oval(285, 2055, 72, 35, rgb("#f05a2a"), "Jarid2", size: 8pt)
  oval(470, 2055, 72, 33, purple, "Scm", size: 8.5pt)
  arr(470, 1840, 598, 1852, th: 0.9pt)
  arr(480, 1910, 605, 1962, th: 0.9pt)
  arr(430, 1928, 330, 2016, th: 0.9pt)
  arr(490, 1928, 475, 2018, th: 0.9pt)

  // 哺乳动物 PRC2
  oval(1020, 1662, 95, 55, blue, "EED1-4", size: 9pt)
  oval(1070, 1800, 80, 125, green, "SUZ12", size: 9pt, tcol: white, stroke: none)
  hex(1225, 1742, 75, 66, orange, "EZH1/2", size: 9pt)
  oval(1000, 1890, 95, 42, yellow, "RbAp46/48", size: 8pt, tcol: ink)
  oval(1380, 1790, 58, 38, rgb("#f5a623"), "PALI1/2", size: 7.8pt)
  oval(1365, 1895, 72, 38, crimson, "PCL1-3", size: 8.2pt)
  oval(1425, 2048, 68, 32, magenta, "EPOP", size: 8.2pt)
  oval(1310, 2062, 72, 34, crimson, "PCL1-3", size: 8.2pt)
  oval(995, 2085, 72, 36, rgb("#f05a2a"), "Jarid2", size: 8pt)
  oval(1010, 2150, 58, 26, yellow, "AEBP2", size: 7.4pt, tcol: ink)
  arr(1150, 1800, 1215, 1882, th: 0.9pt)
  arr(1125, 1790, 1280, 1786, th: 0.9pt)
  arr(1140, 1840, 1360, 1870, th: 0.9pt)
  arr(1100, 1925, 1020, 2048, th: 0.9pt)
  arr(1140, 1900, 1240, 2042, th: 0.9pt)

  // 催化亚基箭头
  darr(612, 1732, 1150, 1732)
  box(760, 1698, 1020, 1756, ("催化亚基", "H3K27me1/2/3"), size: 7pt)

  lbl(480, 2222, "果蝇", size: 11pt, weight: "bold")
  lbl(1155, 2222, "哺乳动物", size: 11pt, weight: "bold")
})
