// 图 9.2：细胞内乙酰辅酶 A 的来源与区室化（线粒体、胞质、细胞核）
#set page(width: 13cm, height: (13 * 1170 / 1499) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1499
#let H = 1170
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#3a6ab0")
#let orange = rgb("#d88020")
#let red = rgb("#d82020")

// 实线箭头
#let arr(x1, y1, x2, y2, col: ink, lw: 2pt, sc: 0.8) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: lw), mark: (end: "stealth", scale: sc, fill: col))
}

// 虚线双箭头
#let dbl(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 2pt, dash: "dashed"),
    mark: (start: "stealth", end: "stealth", scale: 0.8, fill: ink))
}

// 文字标签
#let t(x, y, s, size: 8.8pt, col: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 细胞核 =================
  draw.circle(P(1185, 370), radius: 285 * u, fill: rgb("#e8eef8"), stroke: 4pt + rgb("#4a7ab0"))
  t(1185, 48, "细胞核", size: 11pt, col: rgb("#3a5a9a"), weight: "bold")

  // ================= 线粒体 =================
  draw.circle(P(430, 830), radius: 285 * u, fill: rgb("#f8e8d8"), stroke: 4pt + rgb("#e0902a"))
  t(735, 995, "线粒体", size: 11pt, col: rgb("#d87818"), weight: "bold")

  // ================= 顶部：胞质乙酸/乙酰-CoA 途径 =================
  t(610, 25, "丙酮酸")
  arr(665, 45, 665, 88)
  t(682, 86, "PDC", anchor: "west")
  t(610, 148, "乙醛")
  arr(665, 168, 665, 215)
  t(690, 210, "ALDH", anchor: "west")
  t(605, 268, "乙酸")
  arr(655, 288, 655, 335)
  t(678, 330, "ACS", anchor: "west")
  t(605, 378, "乙酰辅酶 A", size: 9.5pt, col: blue, weight: "bold")

  // 葡萄糖 → 糖酵解 → 丙酮酸
  t(425, 293, "葡萄糖")
  draw.line(P(430, 310), P(430, 655), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  draw.content(P(392, 470), text(size: 8.8pt, rotate(-90deg, reflow: true)[糖酵解]), anchor: "center")
  t(430, 680, "丙酮酸")
  arr(430, 700, 430, 770)
  t(470, 728, "PDC", anchor: "west")
  t(490, 812, "乙酰辅酶 A", size: 9.5pt, col: blue, weight: "bold")

  // BCAA 与脂肪酸
  t(165, 490, "支链氨基酸")
  arr(165, 512, 165, 795)
  draw.line(P(165, 800), P(380, 800), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  t(268, 540, "脂肪酸")
  arr(270, 592, 270, 705)
  t(285, 740, "脂酰辅酶 A", weight: "bold")
  arr(385, 748, 390, 785)

  // 线粒体内 TCA 与柠檬酸
  t(660, 832, "柠檬酸", size: 7pt)
  draw.circle(P(490, 935), radius: 92 * u, fill: none, stroke: 4pt + orange)
  draw.bezier(P(580, 870), P(600, 960), P(620, 900), P(560, 1000), stroke: 4pt + orange, close: false)
  t(490, 912, "TCA")
  t(490, 966, "循环")
  arr(445, 828, 515, 858)
  // Citrate → Acetyl-CoA（ACL）
  draw.line(P(600, 795), P(600, 420), stroke: (paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  t(635, 468, "ACL", anchor: "west")
  // 线粒体 Citrate → 胞质（虚线向上）
  draw.line(P(600, 845), P(600, 605), stroke: (paint: ink, thickness: 2pt, dash: "dashed"), mark: (end: "stealth", scale: 0.8, fill: ink))

  // ================= 细胞核内代谢 =================
  // 蛋白乙酰化框
  draw.rect(P(1075, 105), P(1280, 190), radius: 14 * u, fill: rgb("#e8f0f8"), stroke: 2.4pt + rgb("#4a7ab0"))
  t(1178, 131, "蛋白质", size: 8.2pt)
  t(1178, 169, "乙酰化", size: 8.2pt)
  t(1095, 235, "乙酸")
  arr(1150, 342, 1150, 192)
  t(1040, 275, "ACS", anchor: "east")
  dbl(1105, 245, 1135, 295)
  t(1155, 372, "乙酰辅酶 A", size: 9.5pt, col: blue, weight: "bold")
  t(1075, 495, "柠檬酸")
  arr(1105, 478, 1145, 400)
  t(1072, 442, "ACL", anchor: "east")
  t(1230, 490, "丙酮酸")
  arr(1205, 468, 1170, 405)
  t(1298, 438, "PDC", anchor: "west")

  // 核内 PDC 虚线到线粒体 PDC
  draw.line(P(1290, 495), P(1360, 495), P(1360, 790), P(995, 790), stroke: (paint: ink, thickness: 2pt, dash: "dashed"), mark: (end: "stealth", scale: 0.8, fill: ink))

  // ================= 核-质虚线交换 =================
  dbl(690, 265, 935, 265)        // Acetate
  dbl(690, 370, 1040, 370)       // Acetyl-CoA
  dbl(690, 495, 1020, 495)       // Citrate
})
