// 图 4.6：X 染色体失活中 Xist RNA 的结构域与蛋白复合物（a–c）
#set page(width: 12cm, height: (12 * 2044 / 1407) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1407
#let H = 2044
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let red = rgb("#e02020")
#let purple = rgb("#5a2a8a")
#let green = rgb("#1a7a2a")
#let orange = rgb("#e86818")

// 椭圆蛋白斑块（黑色粗轮廓、白/浅色填充）
#let blob(cx, cy, rx, ry, fill-col: white, lw: 3.2pt) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill-col, stroke: lw + ink)
  draw.circle(P(cx - rx * 0.15, cy - ry * 0.18), radius: (rx * 0.75 * u, ry * 0.72 * u), fill: fill-col, stroke: none)
}

// 文字标签（居中）
#let lab(x, y, s, size: 7.6pt, col: ink, weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: "center")
}

// 粗黑箭头（空心感：粗线 + 大 stealth）
#let barr(x1, y1, x2, y2, lw: 5pt, sc: 2.2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}

// 弯箭头
#let carrow(p0, p3, p1, p2, col: ink, lw: 2.4pt, sc: 1.1) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: col, thickness: lw), mark: (end: "stealth", scale: sc, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(335, 42), text(size: 11pt, weight: "bold", "a"), anchor: "west")
  // 绿色 X 染色体（抑制前）
  draw.circle(P(385, 168), radius: (55 * u, 118 * u), fill: rgb("#8fbf3f"), stroke: 3pt + ink)
  draw.circle(P(398, 200), radius: 10 * u, fill: red, stroke: 1.5pt + ink)
  draw.line(P(405, 193), P(460, 128), stroke: 1.4pt + ink)
  draw.content(P(488, 100), text(size: 8pt, style: "italic", "Xic"), anchor: "center")
  // 三个逐渐凝结的染色体（红线圈 + 绿色标记）
  let xi-col = (rgb("#ead2c8"), rgb("#e0c0b4"), rgb("#d09890"))
  for (i, cx) in (668, 995, 1298).enumerate() {
    draw.circle(P(cx, 168), radius: (52 * u, 112 * u), fill: xi-col.at(i), stroke: 3pt + ink)
    // 红色 Xist RNA 缠绕线
    for k in range(5) {
      let yy = 95 + k * 38
      draw.bezier(P(cx - 68, yy + 30), P(cx + 68, yy - 30), P(cx - 55, yy - 15), P(cx + 55, yy + 45), stroke: 4.5pt + red)
    }
    draw.circle(P(cx + 16, 208), radius: 11 * u, fill: rgb("#7ab83a"), stroke: 1.5pt + ink)
  }
  // 阶段箭头
  barr(505, 195, 612, 212)
  barr(756, 192, 838, 192)
  barr(1072, 192, 1158, 192)
  // 标注
  draw.content(P(540, 272), text(size: 8pt, weight: "bold", style: "italic", fill: red, "Xist RNA"), anchor: "center")
  draw.line(P(595, 245), P(640, 250), stroke: 1.4pt + ink)
  lab(745, 320, "Polycomb"); lab(745, 346, "复合物")
  lab(1055, 324, "DNA"); lab(1055, 350, "甲基化")
  lab(1150, 55, "macroH2A"); lab(1140, 86, "SmcHD1"); lab(1130, 126, "SAF-A")
  // 括线
  draw.line(P(440, 420), P(440, 442), P(955, 442), P(955, 420), stroke: 3pt + ink)
  lab(700, 470, "起始阶段", size: 8.4pt)
  draw.line(P(962, 478), P(962, 500), P(1320, 500), P(1320, 478), stroke: 3pt + ink)
  lab(1140, 528, "维持阶段", size: 8.4pt)

  // ================= 面板 b =================
  draw.content(P(305, 612), text(size: 11pt, weight: "bold", "b"), anchor: "west")
  // Xist RNA 波浪线
  let xb = ()
  for i in range(60) {
    let x = 255 + i * 19.2
    xb.push(P(x, 945 + 16 * calc.sin(x / 55)))
  }
  draw.line(..xb, stroke: 2.6pt + ink)
  // A / B / E 结构域色块
  draw.rect(P(328, 918), P(422, 972), radius: 10 * u, fill: rgb("#d82020"), stroke: 2pt + ink)
  lab(375, 945, "A", size: 9pt, col: white, weight: "bold")
  draw.rect(P(490, 930), P(568, 986), radius: 10 * u, fill: rgb("#6a3a9a"), stroke: 2pt + ink)
  lab(529, 958, "B", size: 9pt, col: white, weight: "bold")
  draw.rect(P(1025, 928), P(1128, 982), radius: 10 * u, fill: rgb("#1a7a5a"), stroke: 2pt + ink)
  lab(1076, 955, "E", size: 9pt, col: white, weight: "bold")
  lab(1245, 972, "Xist RNA", size: 8pt)
  // 蛋白
  blob(418, 765, 65, 46, fill-col: rgb("#f5f5f5")); lab(418, 765, "HDAC3", size: 8pt)
  blob(405, 852, 68, 38); lab(405, 852, "Spen", size: 8pt)
  blob(1070, 815, 68, 45); lab(1070, 815, "Ciz1", size: 8pt)
  blob(520, 1068, 70, 42); lab(520, 1068, "hnRNPK", size: 8pt)
  blob(500, 1168, 68, 55); lab(500, 1168, "Pcgf3/5", size: 8pt)
  blob(700, 1132, 76, 55); lab(700, 1132, "Ring1", size: 8pt)
  // 箭头与文字
  carrow((545, 762), (620, 735), (575, 780), (610, 755), col: red, lw: 2.8pt, sc: 1.3)
  lab(625, 695, "基因", col: red); lab(625, 728, "抑制", col: red)
  carrow((880, 760), (955, 745), (900, 730), (930, 745), col: green, lw: 2.8pt, sc: 1.3)
  lab(1040, 712, "体细胞中的", col: green); lab(1040, 746, "定位", col: green)
  carrow((720, 1002), (798, 1032), (760, 995), (785, 1015), col: purple, lw: 2.6pt, sc: 1.2)
  draw.content(P(815, 1070), text(size: 8pt, weight: "bold", fill: purple, rotate(20deg, reflow: true)[H2AK119ub]), anchor: "center")
  carrow((865, 1090), (985, 1125), (920, 1085), (955, 1110), col: purple, lw: 2.6pt, sc: 1.2)
  lab(1120, 1130, "Polycomb", col: purple); lab(1120, 1164, "招募", col: purple)

  // ================= 面板 c =================
  draw.content(P(295, 1300), text(size: 11pt, weight: "bold", "c"), anchor: "west")
  let xc = ()
  for i in range(42) {
    let x = 270 + i * 18.8
    xc.push(P(x, 1400 + 14 * calc.sin(x / 50)))
  }
  draw.line(..xc, stroke: 2.6pt + ink)
  draw.rect(P(435, 1380), P(510, 1424), radius: 9 * u, fill: rgb("#6a3a9a"), stroke: 2pt + ink)
  lab(472, 1402, "B", size: 9pt, col: white, weight: "bold")
  lab(585, 1368, "Xist RNA", size: 8pt)
  blob(450, 1540, 82, 42); lab(450, 1540, "hnRNPK", size: 8pt)
  blob(430, 1632, 80, 55); lab(430, 1632, "Pcgf3/5", size: 8pt)
  blob(620, 1585, 76, 60); lab(620, 1585, "Ring1", size: 8pt)
  carrow((700, 1588), (805, 1648), (745, 1590), (775, 1625), col: purple, lw: 2.6pt, sc: 1.2)
  lab(855, 1460, "Polycomb", col: purple); lab(855, 1492, "招募", col: purple)
  // PRC2 复合物
  blob(1015, 1560, 68, 38); lab(1015, 1560, "Suz12", size: 8pt)
  blob(1120, 1515, 58, 52); lab(1120, 1515, "Ezh2", size: 8pt)
  blob(1095, 1630, 58, 38); lab(1095, 1630, "Eed", size: 8pt)
  blob(975, 1640, 52, 45); lab(975, 1640, "Jarid2", size: 8pt)
  lab(1265, 1520, "PRC2", col: orange, weight: "bold", size: 8.4pt)
  carrow((1245, 1600), (1275, 1700), (1250, 1640), (1275, 1670), col: orange, lw: 2.8pt, sc: 1.3)
  lab(1265, 1735, "H3K27me3", col: orange, weight: "bold", size: 8.4pt)
  // H2AK119ub 与 PRC1
  lab(780, 1812, "H2AK119ub", col: purple, weight: "bold", size: 8.4pt)
  carrow((800, 1885), (848, 1800), (835, 1870), (845, 1835), col: purple, lw: 2.6pt, sc: 1.2)
  draw.line(P(1055, 1800), P(872, 1790), stroke: (paint: purple, thickness: 2.6pt), mark: (end: "stealth", scale: 1.1, fill: purple))
  blob(625, 1800, 46, 62); lab(625, 1800, "RyBP", size: 7.6pt)
  blob(550, 1880, 62, 36); lab(550, 1880, "Bmi1", size: 8pt)
  blob(700, 1930, 66, 58); lab(700, 1930, "Ring1", size: 8pt)
  lab(910, 1945, "PRC1", col: purple, weight: "bold", size: 8.4pt)
  blob(1120, 1790, 58, 40); lab(1120, 1790, "Cbx7", size: 8pt)
  blob(1060, 1875, 55, 50); lab(1060, 1875, "Ring1", size: 8pt)
  blob(1190, 1905, 62, 38); lab(1190, 1905, "Bmi1", size: 8pt)
})
