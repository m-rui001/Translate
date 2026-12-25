// 图 9.11：α-酮戊二酸（αKG）生成、跨区室转运及其在 TET/KDM 依赖的表观调控中的作用
#set page(width: 13cm, height: (13 * 996 / 1402) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1402
#let H = 996
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let orange = rgb("#e0902a")
#let blue = rgb("#3a6a9a")
#let red = rgb("#d82020")
#let lav = rgb("#d8d0e8")
#let grey = rgb("#b0b0b0")

// 文字
#let t(x, y, s, size: 5.0pt, col: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: anchor)
}
// 箭头
#let arr(x1, y1, x2, y2, lw: 2.6pt, sc: 1.1) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}
// 双向粗箭头
#let dblarrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 3.2pt), mark: (start: "stealth", end: "stealth", scale: 1.2, fill: ink))
}
// 虚线箭头
#let darr(x1, y1, x2, y2, lw: 2.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: lw, dash: "dashed"), mark: (end: "stealth", scale: 1.1, fill: ink))
}
// 弯箭头
#let carr(p0, p3, p1, p2, lw: 2.6pt, sc: 1.1) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: ink, thickness: lw), mark: (end: "stealth", scale: sc, fill: ink))
}

// 核小体
#let nuc(x, y, r: 50) = {
  for (a, b, c) in (((x - r * 0.65, y - r * 0.6), (x - r * 1.5, y - r * 0.9), (x - r * 0.95, y - r * 0.6)),
                    ((x - r * 0.5, y + r * 0.7), (x - r * 1.0, y + r * 1.5), (x - r * 0.72, y + r * 1.1)),
                    ((x + r * 0.5, y + r * 0.72), (x + r * 1.4, y + r * 1.15), (x + r * 0.95, y + r * 1.05))) {
    draw.bezier(P(..a), P(..b), P(x + 6, y), P(..c), stroke: (paint: grey, thickness: 4pt))
  }
  draw.circle(P(x, y), radius: r * u, fill: rgb("#d0d0d0"), stroke: 1.6pt + rgb("#888888"))
  draw.circle(P(x - 8, y - 5), radius: (r - 7) * u, fill: rgb("#e0e0e0"), stroke: none)
  draw.bezier(P(x - r * 0.55, y + r * 0.5), P(x + r * 0.1, y - r * 0.65), P(x - r * 0.75, y - r * 0.15), P(x + r * 0.3, y - r * 0.55), stroke: 4pt + ink)
  draw.bezier(P(x + r * 0.08, y + r * 0.62), P(x + r * 0.62, y - r * 0.45), P(x - r * 0.2, y + r * 0.72), P(x + r * 0.72, y + r * 0.1), stroke: 4pt + ink)
}

// 小标签框
#let tag(x, y, s) = {
  draw.rect(P(x - 26, y - 14), P(x + 26, y + 14), radius: 8 * u, fill: rgb("#f0f0f0"), stroke: 1.2pt + rgb("#555555"))
  t(x, y - 4, s, size: 4.0pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 线粒体 =================
  draw.circle(P(280, 450), radius: 260 * u, fill: rgb("#fbe8d8"), stroke: 4pt + orange)
  t(280, 735, "线粒体", size: 7.5pt, col: rgb("#d87818"), weight: "bold")

  // 线粒体内：Citrate → Isocitrate → αKG（IDH2/IDH3）
  t(100, 330, "柠檬酸", size: 6.5pt)
  carr((90, 358), (150, 575), (60, 470), (80, 540), lw: 5pt, sc: 1.8)
  draw.bezier(P(150, 575), P(500, 470), P(300, 650), P(420, 580), stroke: 5pt + orange, mark: (end: "stealth", scale: 1.8, fill: orange))
  t(255, 372, "异柠檬酸", size: 6.5pt)
  carr((220, 400), (300, 490), (260, 420), (290, 450), lw: 5pt, sc: 1.8)
  t(205, 662, "TCA 循环", size: 6.0pt)
  t(405, 385, "IDH2", size: 6.0pt, weight: "bold")
  carr((368, 312), (448, 312), (390, 275), (425, 275), lw: 3pt, sc: 1.2)
  t(315, 262, "NADP", size: 5.0pt)
  t(428, 262, "NADPH", size: 5.0pt)
  t(472, 398, "αKG", size: 6.5pt)
  t(340, 438, "IDH3", size: 6.0pt, weight: "bold")
  carr((278, 402), (305, 512), (240, 430), (270, 480), lw: 3pt, sc: 1.2)
  t(200, 410, "NAD", size: 5.0pt)
  t(220, 500, "NADH", size: 5.0pt)
  t(345, 555, "αKG", size: 6.5pt)

  // 顶部胞质/核途径
  t(155, 92, "柠檬酸", size: 6.5pt)
  dblarrow(225, 96, 315, 96)
  t(410, 92, "异柠檬酸", size: 6.5pt)
  dblarrow(482, 96, 572, 96)
  t(610, 90, "αKG", size: 6.5pt)
  t(600, 128, "IDH1", size: 6.0pt, weight: "bold")
  carr((522, 42), (642, 42), (545, 5), (620, 5), lw: 3pt, sc: 1.2)
  t(490, 30, "NADP", size: 5.0pt)
  t(680, 30, "NADPH", size: 5.0pt)
  darr(690, 88, 860, 88, lw: 3.2pt)

  // 虚线：Citrate → 胞质；αKG 双向运输
  darr(168, 320, 150, 118, lw: 3pt)
  darr(478, 348, 658, 135, lw: 3pt)
  darr(665, 120, 665, 430, lw: 3pt)
  darr(665, 430, 940, 430, lw: 3pt)
  darr(515, 355, 940, 402, lw: 3pt)

  // 右上方：αKG 依赖的羟化
  t(895, 96, "αKG", size: 6.5pt)
  t(910, 128, [#sym.plus O#sub[2]], size: 6.5pt)
  t(1120, 96, "琥珀酸", size: 6.5pt)
  t(1140, 128, [#sym.plus CO#sub[2]], size: 6.5pt)
  draw.circle(P(800, 205), radius: (105 * u, 47 * u), fill: lav, stroke: none)
  t(800, 205, "底物", size: 6.5pt)
  draw.circle(P(1155, 205), radius: (105 * u, 47 * u), fill: lav, stroke: none)
  t(1155, 205, "底物", size: 6.5pt)
  t(1168, 160, "OH", size: 6.0pt)
  draw.line(P(1193, 160), P(1193, 180), stroke: 2.4pt + ink)
  draw.line(P(920, 205), P(1010, 205), stroke: (paint: ink, thickness: 4pt), mark: (end: "stealth", scale: 1.6, fill: ink))
  carr((910, 180), (1005, 160), (930, 150), (980, 150), lw: 3pt, sc: 1.2)
  t(950, 278, "αKG 依赖性", size: 6.5pt)
  t(950, 308, "羟化", size: 6.5pt)

  // ================= 细胞核 =================
  draw.circle(P(1040, 690), radius: 230 * u, fill: rgb("#dce8f8"), stroke: 4pt + blue)
  t(1040, 950, "细胞核", size: 7.5pt, col: rgb("#3a5a9a"), weight: "bold")
  // TET / KDM
  draw.circle(P(935, 505), radius: (68 * u, 34 * u), fill: red, stroke: 1.2pt + rgb("#7a1810"))
  t(935, 506, "TET", size: 6.5pt, col: white)
  tag(1035, 490, "α-KG")
  draw.circle(P(1205, 452), radius: (68 * u, 34 * u), fill: rgb("#e87820"), stroke: 1.2pt + rgb("#a04a10"))
  t(1205, 454, "KDM", size: 6.5pt)
  tag(1306, 438, "α-KG")

  // 染色质
  draw.line(P(910, 610), P(1280, 610), stroke: 6pt + ink)
  draw.line(P(910, 805), P(1280, 805), stroke: 6pt + ink)
  nuc(1120, 610, r: 52)
  nuc(1120, 805, r: 52)
  // 甲基化/未甲基化标记：上链实心圆，下链空心圆
  draw.line(P(935, 562), P(935, 610), stroke: 4pt + ink)
  draw.circle(P(935, 545), radius: 17 * u, fill: ink, stroke: none)
  draw.line(P(935, 805), P(935, 850), stroke: 4pt + ink)
  draw.circle(P(935, 868), radius: 17 * u, fill: white, stroke: 4pt + ink)
  // 箭头：去甲基化（左支）、组蛋白去甲基化（右支）
  draw.line(P(935, 640), P(935, 700), stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.4, fill: ink))
  draw.line(P(935, 700), P(860, 700), stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.4, fill: ink))
  draw.line(P(935, 720), P(935, 780), stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.4, fill: ink))
  draw.line(P(1220, 640), P(1220, 690), stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.4, fill: ink))
  draw.line(P(1220, 690), P(1290, 690), stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.4, fill: ink))
  draw.line(P(1220, 705), P(1220, 780), stroke: (paint: ink, thickness: 4.4pt), mark: (end: "stealth", scale: 1.4, fill: ink))
  // 蓝色三角（甲基化赖氨酸）
  draw.line(P(1312, 676), P(1336, 676), P(1324, 655), close: true, fill: rgb("#4a90c8"), stroke: none)
  draw.line(P(1214, 545), P(1238, 545), P(1226, 524), close: true, fill: rgb("#4a90c8"), stroke: none)
})
