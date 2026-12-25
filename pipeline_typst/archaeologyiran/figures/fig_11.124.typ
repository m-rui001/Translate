// =====================================================================
// 图 11.124 —— 波斯波利斯地区地图（Sauvage 2020: 137；© Julien Cuny & Martin Sauvage）
// 原图：figures/fig_11.124.jpg（608×683）
// 说明：左上为三期图例（前阿契美尼德 / 阿契美尼德 / 后阿契美尼德），
//       右上为《古代近东历史地图集》标题框；底图绘 Polvar 河、Husain Kuh 与
//       Kuh-e Rahmat 山地等高线、Istakhr、Naqsh-e Rostam、Naqsh-e Rajab、
//       Persépolis（含西区、南区、Quartier sud、Bagh-e Firuzi、Firuzi sud）等；
//       底部 0–2 km 比例尺与指北针。地貌等高线与色块为简化示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 608
#let H = 683
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let ink = rgb("#2a2a2a")
#let sand = rgb("#f0e6c8")
#let sand2 = rgb("#e4d5a8")
#let hillc = rgb("#dccfa6")
#let blue = rgb("#2b7fb0")
#let bluel = rgb("#7fb6cf")
#let green = rgb("#7fae6b")
#let greenl = rgb("#b7cfa4")
#let orange = rgb("#e39a4a")
#let purple = rgb("#8e5b9a")
#let grey = rgb("#9a9a8a")
#let red = rgb("#c0392b")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if close { draw.line(close: true, ..arr, stroke: (paint: col, thickness: th)) }
  else { draw.line(..arr, stroke: (paint: col, thickness: th, join: "round")) }
}
// 填充多边形
#let poly(pts, fill: sand2, th: 0pt, col: ink) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if th == 0pt { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
// 文字
#let t(x, y, s, sz: 5.8pt, anchor: "center", rot: 0deg, col: ink, style: "normal", bg: 0, w: "regular") = {
  if bg > 0 { draw.rect(P(x - bg, y - 4), P(x + bg, y + 4), fill: sand, stroke: none) }
  let body = text(size: sz, fill: col, style: style, weight: w)[#s]
  if rot == 0deg { draw.content(P(x, y), body, anchor: anchor) }
  else { draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor) }
}
// 小符号
#let dot(x, y, r: 2.6, col: orange) = { draw.circle(P(x, y), radius: r * L, fill: col, stroke: none) }
#let sq(x, y, s: 4, col: blue, filled: true) = {
  if filled { draw.rect(P(x - s, y - s), P(x + s, y + s), fill: col, stroke: none) }
  else { draw.rect(P(x - s, y - s), P(x + s, y + s), stroke: (paint: col, thickness: 0.7pt)) }
}
// 菱形
#let dia(x, y, r: 4, col: purple) = {
  poly(((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: col)
}
// 山地等高线：若干条阶梯状曲线
#let contours(pts, n: 4, dy: 14, col: rgb("#c9b98c")) = {
  for k in range(n) {
    let q = ()
    for p in pts { q.push((p.at(0) + k * 6, p.at(1) + k * dy)) }
    pl(q, th: 0.4pt, col: col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: sand, stroke: none)

  // ==================== 山地/地貌（浅色起伏） ====================
  // Husain Kuh（北部山地）
  poly(((280, 28), (330, 18), (420, 22), (470, 40), (460, 92), (400, 112), (330, 108), (290, 86)), fill: hillc)
  contours(((300, 40), (340, 30), (400, 32), (440, 50), (430, 82)), n: 4, dy: 10)
  // Kuh-e Rahmat（东部—东南部山地）
  poly(((430, 300), (490, 255), (560, 250), (600, 300), (604, 420), (560, 520), (500, 560), (450, 520), (432, 430)), fill: hillc)
  contours(((470, 300), (520, 270), (570, 290), (585, 380), (560, 470), (500, 510)), n: 4, dy: 12)
  contours(((520, 380), (545, 420), (540, 480), (505, 520)), n: 3, dy: 10)
  // 采石场（竖线排线）
  for i in range(18) {
    draw.line(P(660 + i * 5, 80), P(660 + i * 5, 130), stroke: (paint: rgb("#b09a66"), thickness: 0.4pt))
  }
  for i in range(10) {
    draw.line(P(85 + i * 3, 750), P(85 + i * 3, 790), stroke: (paint: rgb("#b09a66"), thickness: 0.4pt))
  }
  for i in range(8) {
    draw.line(P(285 + i * 3, 880), P(285 + i * 3, 910), stroke: (paint: rgb("#b09a66"), thickness: 0.4pt))
  }

  // ==================== 水系：Polvar 河与古水渠 ====================
  // 主河道（蓝线，自左下向东北）
  pl(((20, 520), (60, 470), (110, 440), (160, 450), (200, 480), (250, 445), (300, 420), (340, 400), (370, 350), (430, 310), (470, 290), (530, 268), (580, 250), (606, 238)), th: 1.1pt, col: blue)
  // 支流（西侧）
  pl(((20, 490), (70, 520), (120, 560), (150, 610), (140, 650)), th: 0.8pt, col: blue)
  pl(((150, 610), (200, 600), (250, 570)), th: 0.6pt, col: blue)
  // 古水渠（虚线）
  pl(((360, 285), (420, 300), (470, 330), (520, 360), (560, 350)), th: 0.7pt, col: blue)
  draw.line(P(360, 285), P(420, 300), stroke: (paint: blue, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(440, 480), P(490, 470), stroke: (paint: blue, thickness: 0.6pt, dash: (3pt, 2pt)))
  draw.line(P(320, 455), P(360, 470), stroke: (paint: blue, thickness: 0.6pt, dash: (3pt, 2pt)))
  // 水源（蓝点）与蓄水池（蓝方块）
  dot(345, 410, r: 3.2, col: blue)
  sq(360, 350, s: 4, col: blue)

  // ==================== 聚落与遗址色块 ====================
  // Istakhr（橙色椭圆）
  draw.circle(P(470, 205), radius: (40 * L, 20 * L), fill: orange, stroke: none)
  // Bagh-e Firuzi（绿色）
  draw.circle(P(130, 500), radius: (52 * L, 22 * L), fill: green, stroke: none)
  // Persépolis 台地（绿色多边形）
  poly(((380, 478), (420, 470), (442, 510), (438, 536), (400, 540), (378, 512)), fill: green, th: 0.5pt)
  // Persépolis ouest（灰色椭圆）
  draw.circle(P(312, 479), radius: (46 * L, 20 * L), fill: grey, stroke: none)
  // 后阿契美尼德聚落（橙色小块）散布
  for (cx, cy, rx, ry) in ((300, 155, 8, 6), (285, 150, 6, 5), (335, 165, 10, 6), (560, 385, 10, 7), (585, 400, 8, 6), (390, 385, 8, 6), (420, 410, 10, 8), (345, 420, 7, 6), (540, 440, 9, 7)) {
    draw.circle(P(cx, cy), radius: (rx * L, ry * L), fill: orange, stroke: none)
  }
  // 橙色遗址点/线
  for (cx, cy) in ((430, 250), (400, 300), (460, 300), (330, 330), (410, 390), (455, 420), (505, 430), (525, 470), (395, 320)) {
    dot(cx, cy, r: 2.6, col: orange)
  }
  // 红色墓/建筑
  dot(300, 168, r: 3.0, col: red)
  dot(298, 172, r: 2.2, col: ink)
  dot(252, 150, r: 3.0, col: red)
  // 紫色菱形（前阿契美尼德）
  dia(325, 170, r: 5, col: purple)
  dia(300, 140, r: 4, col: purple)
  dia(435, 425, r: 4, col: purple)
  dia(420, 428, r: 4, col: purple)
  // 小方框（Sites de Firuzi：空心）
  for (cx, cy) in ((205, 520), (210, 545), (215, 505), (225, 530), (195, 560), (230, 490), (185, 600), (165, 620), (175, 640), (390, 520), (420, 545), (445, 530)) {
    sq(cx, cy, s: 2.8, col: ink, filled: false)
  }
  // 贝里浮雕/岩石遗迹小符号（黑点+弧）
  dot(400, 300, r: 3.2, col: ink)
  dot(530, 380, r: 2.6, col: ink)

  // ==================== 图例（左上） ====================
  t(14, 30, "前阿契美尼德居住期", sz: 6pt, anchor: "west", w: "bold")
  draw.circle(P(24, 51), radius: (13 * L, 7 * L), fill: purple, stroke: none)
  dia(45, 51, r: 4, col: purple)
  t(60, 52, "居住区, bas-浮雕 pré-阿契美尼德", sz: 5.6pt, anchor: "west")
  t(14, 82, "阿契美尼德居住期", sz: 6pt, anchor: "west", w: "bold")
  // 半圆灰
  draw.circle(P(24, 106), radius: (12 * L, 8 * L), fill: grey, stroke: none)
  t(60, 106, "民用居住区", sz: 5.6pt, anchor: "west")
  // 半圆绿
  draw.circle(P(24, 132), radius: (12 * L, 8 * L), fill: green, stroke: none)
  t(60, 132, "宫殿或贵族居住区", sz: 5.6pt, anchor: "west")
  // Sites de Firuzi
  sq(24, 158, s: 4, col: ink, filled: false)
  t(60, 158, "遗址 的 Firuzi", sz: 5.6pt, anchor: "west")
  // Bâtiment achéménide
  sq(24, 184, s: 4.5, col: ink, filled: false)
  t(60, 184, "阿契美尼德建筑", sz: 5.6pt, anchor: "west")
  // 墓
  dot(20, 210, r: 3, col: red)
  dot(30, 210, r: 3, col: ink)
  t(60, 210, "岩墓, 建造墓", sz: 5.6pt, anchor: "west")
  // 采石场排线
  for i in range(6) { draw.line(P(14 + i * 3, 224), P(14 + i * 3, 244), stroke: (paint: rgb("#b09a66"), thickness: 0.5pt)) }
  t(60, 234, "采石场", sz: 5.6pt, anchor: "west")
  // Citerne / Source / Canal
  sq(24, 258, s: 4, col: blue, filled: true)
  t(60, 258, "蓄水池", sz: 5.6pt, anchor: "west")
  dot(24, 282, r: 3, col: blue)
  t(60, 282, "Source", sz: 5.6pt, anchor: "west")
  draw.line(P(12, 302), P(36, 302), stroke: (paint: blue, thickness: 0.6pt, dash: (3pt, 2pt)))
  t(60, 302, "渠 antique", sz: 5.6pt, anchor: "west")
  t(14, 326, "后阿契美尼德居住期", sz: 6pt, anchor: "west", w: "bold")
  draw.circle(P(24, 348), radius: (12 * L, 6 * L), fill: orange, stroke: none)
  dia(46, 348, r: 4, col: orange)
  sq(60, 348, s: 3.5, col: orange, filled: true)
  t(78, 348, "居住区,", sz: 5.6pt, anchor: "west")
  t(78, 360, "bas-浮雕, 结构,", sz: 5.6pt, anchor: "west")
  t(78, 372, "ossuaire 柱-阿契美尼德", sz: 5.6pt, anchor: "west")

  // ==================== 标题框（右上） ====================
  draw.rect(P(444, 4), P(604, 50), fill: rgb("#f5efdc"), stroke: (paint: ink, thickness: 0.6pt))
  t(598, 14, "古代近东历史地图集", sz: 5.6pt, anchor: "east", style: "italic")
  t(598, 25, "波斯波利斯平原", sz: 6.6pt, anchor: "east", w: "bold")
  t(598, 38, "© Julien Cuny 与 Martin Sauvage", sz: 5.6pt, anchor: "east")

  // ==================== 比例尺与指北针（底部） ====================
  draw.line(P(240, 623), P(370, 623), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(240, 619), P(240, 627), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(305, 619), P(305, 627), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(370, 619), P(370, 627), stroke: (paint: ink, thickness: 0.8pt))
  t(240, 636, "0", sz: 5.4pt)
  t(370, 636, "2 km", sz: 5.4pt)
  // 指北针
  draw.line(P(328, 580), P(328, 608), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(328, 580), P(323, 594), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(328, 580), P(333, 594), stroke: (paint: ink, thickness: 0.9pt))
  t(328, 572, "N", sz: 6pt, w: "bold")

  // ==================== 地图标注 ====================
  t(500, 58, "Husain Kuh", sz: 7pt, rot: -36deg, style: "italic", w: "bold")
  t(555, 88, "铭文", sz: 5.6pt)
  t(555, 100, "哈吉阿巴德的", sz: 5.6pt)
  dia(555, 74, r: 3.5, col: orange)
  t(415, 172, "火祭坛", sz: 5.4pt, anchor: "east")
  t(520, 174, "纳克什-鲁斯塔姆", sz: 5.6pt)
  draw.line(P(514, 180), P(498, 166), stroke: (paint: ink, thickness: 0.5pt))
  t(525, 206, "« Ka'ba 的 Zoroastre »", sz: 5.6pt)
  t(480, 194, "Istakhr", sz: 6pt, style: "italic")
  // 注记：Takht-e Rostam
  t(345, 244, "塔赫特-鲁斯塔姆", sz: 5.4pt, anchor: "west", style: "italic")
  t(345, 255, "(墓 monumentale)", sz: 5.4pt, anchor: "west")
  draw.line(P(430, 262), P(498, 288), stroke: (paint: ink, thickness: 0.5pt))
  t(520, 292, "纳克什-拉贾卜", sz: 5.6pt)
  t(410, 312, "Dasht-e Gohar", sz: 5.4pt, anchor: "west", style: "italic")
  t(410, 324, "(宫殿)", sz: 5.4pt, anchor: "west")
  t(420, 358, "蓄水池", sz: 5.4pt, col: blue, anchor: "west")
  t(365, 370, "Jalyan", sz: 5.6pt, style: "italic")
  t(566, 400, "Kuh-e Rahmat", sz: 7.4pt, rot: 62deg, style: "italic", w: "bold")
  t(70, 378, "Polvar", sz: 5.8pt, col: blue, style: "italic")
  t(330, 437, "建筑群", sz: 5.6pt)
  t(330, 449, "des Frataraka", sz: 5.6pt)
  draw.line(P(330, 457), P(296, 462), stroke: (paint: ink, thickness: 0.5pt))
  t(345, 435, "source", sz: 5.4pt, col: blue)
  t(402, 435, "泉边墓地", sz: 5.4pt, anchor: "west")
  draw.line(P(505, 441), P(560, 446), stroke: (paint: ink, thickness: 0.5pt))
  t(425, 494, "蓄水池", sz: 5.4pt, col: blue, anchor: "west")
  t(545, 514, "波斯波利斯", sz: 6.6pt, style: "italic", w: "bold")
  t(316, 484, "波斯波利斯", sz: 5.6pt)
  t(316, 496, "西", sz: 5.6pt)
  t(25, 466, "vers  采石场", sz: 5.4pt, anchor: "west")
  t(25, 478, "马吉亚达巴德的", sz: 5.4pt, anchor: "west")
  draw.line(P(26, 486), P(14, 496), stroke: (paint: ink, thickness: 0.6pt))
  // 箭头（向左下）
  draw.line(P(14, 496), P(22, 494), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(14, 496), P(18, 487), stroke: (paint: ink, thickness: 0.6pt))
  t(240, 472, "Atori", sz: 5.4pt, style: "italic")
  t(140, 540, "Bagh-e Firuzi", sz: 5.6pt, style: "italic")
  t(240, 527, "宫殿 ?", sz: 5.4pt)
  t(300, 547, "Première enceinte ?", sz: 5.4pt)
  t(330, 567, "Deuxième enceinte", sz: 5.4pt)
  t(420, 550, "区", sz: 5.4pt)
  t(424, 562, "南", sz: 5.4pt)
  t(360, 602, "波斯波利斯", sz: 5.6pt)
  t(360, 614, "南", sz: 5.6pt)
  t(352, 634, "A", sz: 5.6pt)
  t(372, 634, "B", sz: 5.6pt)
  t(352, 648, "Batan", sz: 5.6pt, style: "italic")
  t(95, 638, "Firuzi 南", sz: 5.6pt, style: "italic")
  t(395, 662, "阿契美尼德建筑", sz: 5.4pt)
  sq(468, 662, s: 3.5, col: ink, filled: false)

  // Bagh-e Firuzi 周边遗址编号（0–12）
  for (cx, cy, s) in ((110, 492, "11"), (150, 480, "8"), (180, 485, "10"), (200, 500, "9"), (185, 515, "6"), (160, 520, "4"), (145, 540, "12"), (120, 522, "3"), (100, 512, "1"), (90, 495, "2"), (210, 515, "5"), (225, 510, "7"), (230, 495, "0")) {
    t(cx, cy, s, sz: 5pt)
  }
})
