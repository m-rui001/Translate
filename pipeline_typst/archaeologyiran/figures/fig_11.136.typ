// =====================================================================
// 图 11.136 —— 阿契美尼德时期至萨珊时期的苏萨（Sauvage 2020: 133）
// 原图：figures/fig_11.136.jpg（1124×908）
// 说明：左上为《古代近东历史地图集》标题框；底图绘 Chaour 河（蓝）与地形等高线；
//       主要遗迹：TELL DU CHAOUR / Palais d'Artaxerxès / Sucrerie、APADANA（Apadana、
//       Hamman、Porte de Darius、Palais de Darius）、Propylée、Ville Royale A、
//       Château、Musée、Tombeau de Daniel、ACROPOLE（Tombe achéménide）、
//       Village perse achéménide、Mosquée、Bâtiment oriental、Porte des Artisans、
//       VILLE DES ARTISANS、VILLE ROYALE、DONJON；红色为防御工事/墙线；
//       彩色方块/三角/菱形/圆点表示各期遗存（见左下角图例）；
//       左下指北针与 0–100 m 比例尺。建筑平面与等高线为简化示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1124
#let H = 908
#let u = 19.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 19.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let tan = rgb("#ead8a8")
#let contour = rgb("#c2ab78")
#let river = rgb("#8fc3de")
#let wall = rgb("#a23a2a")
#let green = rgb("#437a35")
#let purple = rgb("#8a4a9a")
#let orange = rgb("#e0a020")
#let red = rgb("#c0392b")
#let grey = rgb("#8c8c8c")
#let brown = rgb("#8a6a4a")

// 折线
#let pl(pts, th: 0.8pt, col: ink, close: false) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if close { draw.line(close: true, ..arr, stroke: (paint: col, thickness: th)) }
  else { draw.line(..arr, stroke: (paint: col, thickness: th, join: "round")) }
}
// 填充多边形（仅填充）
#let fill(pts, col) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: true, ..arr, fill: col, stroke: none)
}
// 矩形
#let box(x0, y0, x1, y1, th: 0.7pt, col: ink, fill: none, dash: none) = {
  if dash == none { draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th), fill: fill) }
  else { draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th, dash: dash), fill: fill) }
}
// 不规则闭合等高线
#let blob(cx, cy, rx, ry, k: 20, seed: 0) = {
  let pts = ()
  for i in range(k) {
    let a = 2 * calc.pi * i / k
    let r = 1 + 0.08 * calc.sin(3 * a + seed) + 0.05 * calc.sin(5 * a + 2 * seed)
    pts.push((cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)))
  }
  pts
}
#let contour_loop(cx, cy, rx, ry, seed: 1) = {
  pl(blob(cx, cy, rx, ry, k: 22, seed: seed), th: 0.45pt, col: contour, close: true)
}

// 文字
#let t(x, y, s, sz: 6.2pt, anchor: "center", rot: 0deg, col: ink, w: "regular", style: "normal", bg: 0) = {
  if bg > 0 { draw.rect(P(x - bg, y - 4), P(x + bg, y + 4), fill: tan, stroke: none) }
  let body = text(size: sz, fill: col, weight: w, style: style)[#s]
  if rot == 0deg { draw.content(P(x, y), body, anchor: anchor) }
  else { draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor) }
}
// 字母间距较大的标题（自绘分隔）
#let spaced(x, y, s, sz: 6.4pt, gap: " ") = { t(x, y, s.split("").join(gap), sz: sz, w: "bold") }

// 彩色小标记
#let sq(x, y, col, s: 4.5) = { fill(((x - s, y - s), (x + s, y - s), (x + s, y + s), (x - s, y + s)), col) }
#let tri(x, y, col, s: 5) = { fill(((x, y - s), (x + s, y + s), (x - s, y + s)), col) }
#let dia(x, y, col, s: 5) = { fill(((x, y - s), (x + s, y), (x, y + s), (x - s, y)), col) }
#let cir(x, y, col, s: 4) = { draw.circle(P(x, y), radius: s * L, fill: col, stroke: none) }

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: tan, stroke: none)

  // ==================== 河（Chaour）与等高线 ====================
  fill(((374, 0), (398, 0), (396, 60), (380, 130), (356, 190), (322, 250), (296, 320), (286, 400), (276, 480), (264, 560), (250, 640), (236, 720), (218, 800), (196, 880), (176, 908), (150, 908), (170, 860), (188, 780), (206, 700), (222, 620), (238, 540), (250, 460), (262, 380), (272, 310), (300, 240), (336, 180), (360, 120), (374, 60)), river)
  t(205, 800, "沙乌尔", sz: 6.4pt, rot: -74deg, col: rgb("#3a6f95"), style: "italic")
  // 河上箭头（向下）
  pl(((222, 742), (218, 762)), th: 0.9pt, col: rgb("#3a6f95"))
  pl(((218, 762), (212, 752)), th: 0.9pt, col: rgb("#3a6f95"))
  pl(((218, 762), (225, 754)), th: 0.9pt, col: rgb("#3a6f95"))

  // 等高线（大面积稀疏闭合圈）
  for (cx, cy, rx, ry, sd) in (
    (330, 520, 150, 130, 0.3), (320, 500, 120, 100, 1.1), (310, 520, 90, 78, 2.2),
    (420, 560, 140, 100, 3.0), (540, 620, 160, 110, 4.1), (560, 650, 120, 82, 5.0),
    (680, 560, 130, 90, 6.2), (840, 520, 150, 110, 7.1), (900, 700, 160, 120, 8.3),
    (980, 440, 120, 90, 9.0), (760, 760, 130, 100, 10.2), (600, 780, 160, 100, 11.1),
    (450, 760, 140, 100, 12.0), (680, 380, 100, 80, 13.2), (850, 360, 110, 80, 14.0),
    (1000, 300, 110, 70, 15.1), (540, 230, 100, 70, 16.0), (700, 260, 130, 80, 17.1),
  ) {
    contour_loop(cx, cy, rx, ry, seed: sd)
  }

  // ==================== 左上：TELL DU CHAOUR / Palais d'Artaxerxès ====================
  spaced(66, 58, "TELL", sz: 6.4pt)
  spaced(72, 76, "的", sz: 6.4pt)
  spaced(68, 94, "沙乌尔", sz: 6.4pt)
  // 宫殿建筑群（倾斜矩形围合 + 内部小室）
  pl(((32, 100), (100, 96), (182, 152), (166, 214), (96, 176), (36, 138)), th: 0.8pt, close: true)
  pl(((42, 108), (96, 104), (170, 154), (158, 200), (98, 168), (46, 136)), th: 0.6pt, close: true)
  // 内部小室（若干矩形）
  for i in range(3) {
    for j in range(2) {
      box(60 + i * 16, 116 + j * 14, 72 + i * 16, 126 + j * 14, th: 0.5pt)
    }
  }
  box(104, 130, 130, 152, th: 0.5pt)
  box(120, 150, 146, 170, th: 0.5pt)
  // 绿色（Sucrerie）厂房/管线
  pl(((140, 110), (168, 128), (166, 150), (150, 160)), th: 0.7pt, col: green)
  box(142, 116, 156, 130, th: 0.5pt, col: green)
  t(166, 116, "糖厂", sz: 6.2pt, col: green)
  // 彩色标记（Achéménide/Hellénistique 等）
  sq(160, 186, ink); sq(168, 190, purple); sq(176, 194, red); tri(170, 206, red); sq(178, 210, orange); sq(186, 200, green)
  // 标注
  t(36, 230, "阿尔塔薛西斯宫殿", sz: 6.6pt, anchor: "west")

  // ==================== APADANA 建筑群（中央偏上） ====================
  spaced(404, 150, "阿帕达纳宫", sz: 7.0pt)
  // 北部红色墙线（折线）
  pl(((375, 88), (420, 96), (470, 100), (520, 104), (540, 128), (532, 152), (540, 176), (520, 190)), th: 1.3pt, col: wall)
  fill(((400, 94), (470, 98), (520, 104), (510, 116), (430, 112), (392, 104)), wall)
  fill(((392, 104), (400, 108), (392, 140), (378, 150), (370, 140)), wall)
  // Apadana 柱厅：方形台基 + 柱网点阵
  box(388, 152, 468, 232, th: 1.0pt, fill: tan)
  for i in range(6) { for j in range(6) { draw.circle(P(398 + i * 12, 162 + j * 12), radius: 1.3 * L, fill: ink, stroke: none) } }
  t(406, 176, "阿帕达纳宫", sz: 6.6pt, bg: 20)
  // 柱厅周边小屋
  box(388, 140, 430, 152, th: 0.7pt)
  box(432, 140, 470, 152, th: 0.7pt)
  box(472, 144, 494, 164, th: 0.7pt)
  box(472, 172, 500, 196, th: 0.7pt)
  // Hamman（绿色）
  box(492, 218, 530, 240, th: 0.7pt, col: green)
  t(548, 222, "Hamman", sz: 6.2pt, col: green, anchor: "west")
  // 柱厅南侧：Palais de Darius（密集建筑群，柱网 + 长厅）
  box(338, 256, 510, 312, th: 1.0pt, fill: tan)
  for i in range(10) {
    for j in range(3) {
      draw.line(P(348 + i * 16, 262 + j * 16), P(358 + i * 16, 262 + j * 16), stroke: (paint: ink, thickness: 0.5pt))
      draw.line(P(348 + i * 16, 262 + j * 16), P(348 + i * 16, 272 + j * 16), stroke: (paint: ink, thickness: 0.5pt))
    }
  }
  box(360, 214, 392, 256, th: 0.9pt)
  box(360, 218, 390, 240, th: 0.5pt)
  // 红色墙段（柱厅与 Darius 宫之间）
  fill(((496, 262), (512, 256), (530, 268), (528, 284), (510, 286), (496, 276)), wall)
  // 彩色标记
  sq(372, 330, ink); sq(382, 330, purple); sq(400, 330, red); sq(420, 330, orange); sq(452, 330, green)
  t(400, 348, "大流士宫殿", sz: 6.8pt, bg: 38)
  // Porte de Darius
  box(500, 300, 540, 328, th: 1.0pt, fill: tan)
  t(518, 296, "门", sz: 6.2pt)
  t(518, 308, "大流士的", sz: 6.2pt)
  sq(506, 316, red); sq(514, 316, orange); tri(524, 320, red); sq(534, 320, orange)

  // ==================== 红色防御工事长墙（向东） ====================
  pl(((546, 270), (580, 278), (640, 284), (700, 288), (760, 296)), th: 1.4pt, col: wall)
  fill(((546, 270), (580, 278), (640, 284), (700, 288), (760, 296), (762, 312), (700, 304), (640, 300), (580, 294), (546, 286)), wall)
  // 折向下的红墙 + 折线（Ville Royale A 东侧）
  pl(((756, 300), (762, 340), (750, 380)), th: 1.2pt, col: wall)
  // 竖向防御墙（右下，断续）
  pl(((700, 400), (690, 440), (680, 500), (676, 560), (672, 600), (668, 640)), th: 1.2pt, col: wall)
  pl(((668, 660), (660, 700), (650, 740), (640, 780), (630, 820), (620, 860), (606, 892)), th: 1.2pt, col: wall)

  // ==================== Propylée 与 Ville Royale A ====================
  box(558, 318, 600, 352, th: 1.0pt, fill: tan)
  // 红色立柱/墙
  pl(((558, 318), (600, 318)), th: 1.3pt, col: wall)
  sq(566, 342, purple); sq(574, 342, red); sq(582, 342, orange); sq(590, 342, green)
  t(566, 366, "门廊", sz: 6.4pt, bg: 26)
  // 红色建筑平面（Ville Royale A）
  box(610, 330, 660, 378, th: 0.8pt, col: wall)
  box(618, 338, 640, 356, th: 0.6pt, col: wall)
  box(642, 354, 656, 372, th: 0.6pt, col: wall)
  t(652, 372, "王室城 A", sz: 6.6pt, bg: 42)
  sq(626, 396, orange); sq(636, 396, red); sq(646, 396, green); sq(656, 396, orange); tri(636, 408, red)

  // ==================== 中西部：Musée / Château / Daniel / Acropole ====================
  box(236, 314, 260, 334, th: 0.6pt, col: grey, fill: rgb("#c9c9b8"))
  t(214, 318, "博物馆", sz: 6.2pt)
  t(272, 388, "城堡", sz: 6.4pt, bg: 24)
  fill(((290, 360), (312, 366), (316, 392), (300, 396), (288, 384)), wall)
  sq(292, 384, red)
  // Tombeau de Daniel（绿色矩形）
  box(142, 418, 162, 450, th: 0.7pt, col: green, fill: rgb("#7aa86a"))
  t(118, 450, "但以理墓", sz: 6.4pt, anchor: "west")
  // ACROPOLE 区域
  spaced(258, 492, "卫城", sz: 7.0pt)
  contour_loop(300, 520, 76, 74, seed: 3.3)
  contour_loop(300, 520, 60, 58, seed: 4.1)
  contour_loop(300, 520, 44, 42, seed: 5.2)
  // 红点遗迹（Acropole 上）
  sq(350, 480, red); sq(360, 484, purple)
  sq(420, 498, red); sq(430, 498, purple)
  fill(((268, 570), (292, 574), (308, 590), (290, 600), (268, 592)), wall)
  fill(((316, 566), (324, 560), (328, 590), (320, 598), (314, 580)), wall)
  // Tombe achéménide（黑色三角）
  tri(345, 548, ink, s: 5)
  t(358, 556, "阿契美尼德墓", sz: 6.0pt, anchor: "west")

  // ==================== 东部：Village perse / Mosquée / Bâtiment oriental ====================
  t(920, 312, "村庄 perse 阿契美尼德", sz: 6.6pt, bg: 62)
  sq(914, 330, green); sq(924, 334, purple); tri(930, 340, red)
  // Mosquée（绿色菱形/方形旋转）
  fill(((870, 420), (892, 446), (868, 470), (848, 446)), green)
  fill(((874, 428), (888, 446), (868, 462), (854, 446)), tan)
  t(836, 440, "清真寺", sz: 6.2pt, col: green, anchor: "east")
  tri(826, 470, red); tri(838, 470, red)
  // Bâtiment oriental（绿色小建筑）
  fill(((944, 404), (964, 404), (964, 422), (944, 422)), none)
  pl(((944, 404), (964, 404), (964, 422), (944, 422)), th: 0.8pt, col: green, close: true)
  pl(((948, 408), (960, 408), (960, 418), (948, 418)), th: 0.5pt, col: green, close: true)
  t(972, 414, "东建筑", sz: 6.2pt, col: green, anchor: "west")

  // ==================== VILLE DES ARTISANS / Porte des Artisans / VILLE ROYALE ====================
  spaced(806, 588, "城", sz: 7.0pt)
  spaced(800, 622, "DES ARTISANS", sz: 6.6pt)
  t(690, 586, "工匠门", sz: 6.2pt, anchor: "east")
  fill(((688, 582), (700, 580), (704, 600), (692, 602)), wall)
  sq(688, 612, red)
  spaced(462, 646, "城", sz: 6.8pt)
  spaced(456, 676, "王室", sz: 6.8pt)

  // ==================== DONJON（底部中央） ====================
  contour_loop(560, 856, 52, 46, seed: 6.1)
  contour_loop(560, 856, 38, 34, seed: 7.3)
  spaced(552, 834, "主塔", sz: 6.8pt)
  sq(544, 856, red); sq(552, 856, orange); sq(560, 856, red); sq(576, 862, purple); sq(584, 862, red)
  tri(566, 886, brown)

  // ==================== 各处散布的彩色标记（按原图位置简化） ====================
  // 右侧聚落遗迹群（菱形/三角/方块）
  for (cx, cy, kind, col) in (
    (944, 424, "tri", red), (952, 424, "tri", red),
    (1000, 500, "dia", purple), (1010, 500, "dia", red),
    (840, 590, "dia", purple), (850, 590, "dia", red),
    (945, 640, "tri", red), (956, 640, "tri", red), (978, 636, "dia", purple), (988, 636, "dia", orange),
    (960, 660, "dia", purple), (970, 660, "dia", red), (980, 660, "dia", orange),
    (812, 674, "dia", purple), (822, 674, "dia", purple),
    (824, 728, "dia", purple), (856, 720, "dia", red), (866, 720, "dia", orange),
    (884, 776, "dia", orange), (894, 776, "dia", red), (904, 776, "dia", purple),
    (830, 800, "dia", purple), (840, 800, "dia", red), (852, 800, "dia", orange),
    (980, 662, "sq", red), (990, 674, "sq", red),
    (1086, 740, "cir", purple),
    (540, 654, "dia", purple), (550, 654, "dia", red),
    (500, 700, "dia", red),
    (448, 706, "dia", purple), (458, 706, "dia", red),
    (560, 778, "sq", red),
    (560, 704, "sq", purple), (570, 700, "sq", orange),
    (470, 726, "tri", brown), (480, 726, "tri", orange),
    (330, 722, "sq", purple), (340, 726, "sq", red),
    (900, 390, "cir", red),
  ) {
    if kind == "sq" { sq(cx, cy, col) }
    else if kind == "tri" { tri(cx, cy, col) }
    else if kind == "dia" { dia(cx, cy, col) }
    else { cir(cx, cy, col) }
  }
  // 右侧南部紫色圆点
  cir(1104, 742, purple, s: 5)

  // ==================== 图例（左下） ====================
  let lx = 176
  let ly = 652
  let step = 21
  // 形状图例
  sq(lx, ly, ink, s: 4) // 空心
  draw.rect(P(lx - 4, ly - 4), P(lx + 4, ly + 4), fill: tan, stroke: (paint: ink, thickness: 0.8pt))
  t(lx + 22, ly, "居住区", sz: 6.4pt, anchor: "west")
  tri(lx, ly + step, ink, s: 5)
  t(lx + 22, ly + step, "单人墓", sz: 6.4pt, anchor: "west")
  dia(lx, ly + 2 * step, ink, s: 5)
  t(lx + 22, ly + 2 * step, "合葬墓 (caveaux)", sz: 6.4pt, anchor: "west")
  draw.circle(P(lx, ly + 3 * step), radius: 5 * L, stroke: (paint: ink, thickness: 0.9pt), fill: tan)
  t(lx + 22, ly + 3 * step, "Fours 与 ateliers", sz: 6.4pt, anchor: "west")
  // 年代图例
  let py = ly + 4 * step + 10
  for (i, (lab, col)) in (
    ("阿契美尼德", ink),
    ("希腊化", purple),
    ("帕提亚", red),
    ("萨珊", orange),
    ("伊斯兰", green),
    ("现代建筑", rgb("#b8b8a8")),
    ("防御工事", brown),
  ).enumerate() {
    sq(lx, py + i * step, col, s: 4.5)
    t(lx + 22, py + i * step, lab, sz: 6.4pt, anchor: "west")
  }

  // ==================== 指北针与比例尺（左下角） ====================
  // 指北针
  fill(((34, 842), (44, 878), (34, 868), (24, 878)), ink)
  t(34, 834, "N", sz: 7pt, w: "bold")
  // 0–100 m 比例尺
  draw.rect(P(34, 884), P(120, 890), fill: ink, stroke: none)
  draw.rect(P(120, 884), P(160, 890), fill: tan, stroke: (paint: ink, thickness: 0.6pt))
  t(34, 899, "0", sz: 6pt)
  t(160, 899, "100 m", sz: 6pt)

  // ==================== 右上：标题框 ====================
  draw.rect(P(790, 4), P(1120, 62), fill: rgb("#f7f0d8"), stroke: (paint: ink, thickness: 0.6pt))
  t(1108, 14, "古代近东历史地图集", sz: 6.4pt, anchor: "east", style: "italic")
  t(1108, 30, "苏萨 的 l'époque 阿契美尼德 à l'époque 萨珊", sz: 7.2pt, anchor: "east", w: "bold")
  t(1108, 48, "© Julien Cuny, François Bridey, Clélia Paladre 与 Martin Sauvage", sz: 6.4pt, anchor: "east")
})
