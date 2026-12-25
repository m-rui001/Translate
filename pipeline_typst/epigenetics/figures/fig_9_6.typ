// 图 9.6：一碳代谢与甲硫氨酸循环（叶酸循环、甜菜碱途径、SAM/SAH）
#set page(width: 13cm, height: (13 * 838 / 1400) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1400
#let H = 838
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let blue = rgb("#2a5a9a")
#let red = rgb("#d82020")

#let t(x, y, s, size: 9pt, col: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight, s), anchor: anchor)
}

// 直箭头
#let arr(x1, y1, x2, y2, col: ink, lw: 2.4pt, sc: 1.0) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: lw), mark: (end: "stealth", scale: sc, fill: col))
}

// 弯箭头（start, end, ctrl1, ctrl2）
#let carr(p0, p3, p1, p2, col: ink, lw: 2.2pt, sc: 1.0) = {
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: (paint: col, thickness: lw), mark: (end: "stealth", scale: sc, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 文字标签 =================
  t(700, 28, "叶酸", size: 10.5pt, weight: "bold")
  t(250, 80, "丝氨酸", size: 10pt)
  t(480, 105, "四氢叶酸", size: 10pt)
  t(480, 138, "（THF）", size: 10pt)
  t(780, 115, "胆碱", size: 10.5pt, weight: "bold")
  t(930, 125, "甲硫氨酸", size: 10pt)
  t(930, 160, "（Met）", size: 10pt)
  t(105, 215, "甘氨酸", size: 10pt)
  t(260, 295, "5,10-亚甲基四氢叶酸", size: 10pt)
  t(260, 330, "（me-THF）", size: 10pt)
  t(580, 345, "维生素 B12", size: 10pt, weight: "bold")
  t(580, 383, "+", size: 10.5pt, weight: "bold")
  t(580, 421, "甲硫氨酸", size: 9.5pt, weight: "bold")
  t(580, 460, "合酶", size: 9.5pt, weight: "bold")
  t(780, 385, "甜菜碱", size: 10.5pt, weight: "bold")
  t(965, 398, "DMG", size: 10pt)
  t(1170, 260, "S-腺苷甲硫氨酸", size: 10pt)
  t(1170, 295, "（SAM）", size: 10pt)
  t(140, 440, "10-甲酰四氢叶酸", size: 9.5pt)
  t(140, 486, "（F-THF）", size: 9.5pt)
  t(140, 585, "嘌呤", size: 10pt)
  t(450, 555, "5-甲基", size: 10pt)
  t(450, 594, "四氢叶酸", size: 10pt)
  t(450, 633, "（mTHF）", size: 10pt)
  t(640, 585, "丝氨酸", size: 10pt)
  t(810, 490, "同型半胱氨酸", size: 10.5pt)
  t(810, 525, "（hCYS）", size: 10.5pt)
  t(1180, 475, "S-腺苷同型半胱氨酸", size: 10pt)
  t(1180, 510, "（SAH）", size: 10pt)
  t(975, 575, "SAHH", size: 10.5pt, weight: "bold")
  t(780, 675, "胱硫醚", size: 10pt)
  t(780, 785, "半胱氨酸", size: 10pt)
  t(1080, 155, "MAT", size: 10.5pt, weight: "bold")

  // 右侧说明框
  draw.rect(P(1190, 325), P(1385, 438), radius: 10 * u, fill: rgb("#f8e8d8"), stroke: 2pt + rgb("#e08050"))
  t(1287, 360, "• 表观遗传", size: 8.8pt)
  t(1287, 400, "• 甲基化代谢", size: 8.8pt)

  // ================= 箭头 =================
  // 叶酸 → THF
  arr(640, 50, 585, 78, lw: 2.8pt, sc: 1.2)
  // Glycine ↔ Serine（双向弧线）
  carr((150, 190), (225, 110), (160, 150), (200, 118), col: blue, lw: 2.6pt, sc: 1.1)
  carr((260, 112), (165, 190), (245, 150), (195, 170), lw: 2.4pt, sc: 1.0)
  // THF → mTHF 与 me-THF → mTHF 的蓝色弧
  carr((575, 138), (480, 535), (490, 220), (465, 400), col: blue, lw: 3.2pt, sc: 1.4)
  carr((260, 352), (365, 548), (255, 450), (320, 515), col: blue, lw: 3pt, sc: 1.2)
  // me-THF → F-THF → Purine
  arr(140, 355, 140, 412, lw: 3pt, sc: 1.2)
  arr(140, 512, 140, 558, lw: 3pt, sc: 1.2)
  // Choline → Betaine
  arr(780, 138, 780, 350, lw: 3.2pt, sc: 1.3)
  // Betaine → DMG（弧形）
  carr((825, 410), (922, 400), (860, 438), (900, 392), lw: 2.4pt, sc: 1.0)
  // Serine → Homocysteine
  arr(700, 580, 765, 552, lw: 2.6pt, sc: 1.1)
  // Homocysteine → Cystathione → Cystein
  arr(780, 552, 780, 650, lw: 3pt, sc: 1.2)
  arr(780, 696, 780, 752, lw: 3pt, sc: 1.2)
  // 红色：Met → SAM（MAT）
  carr((1015, 170), (1090, 230), (1035, 185), (1070, 212), col: red, lw: 3pt, sc: 1.3)
  // 红色：SAM → SAH
  carr((1075, 316), (1070, 445), (1050, 350), (1050, 410), col: red, lw: 3pt, sc: 1.3)
  // 红色：SAH → hCYS（SAHH）
  carr((1008, 515), (945, 525), (985, 548), (960, 535), col: red, lw: 3pt, sc: 1.3)
  // 红色：hCYS → Met（再甲基化）
  carr((730, 458), (850, 185), (640, 360), (660, 230), col: red, lw: 3pt, sc: 1.3)
  // SAM → 表观遗传/甲基化代谢
  arr(1120, 360, 1182, 360, lw: 2.6pt, sc: 1.1)
})
