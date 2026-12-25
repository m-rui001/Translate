// =====================================================================
// 图 9.7 —— 第五阶段（事件 20–21）建筑/埋藏平面图 + 现场照片 + 陶器线图与实物
// 原图：figures/fig_9.7.jpg（1139×926）
// 说明：
//  上部：遗迹平面图，注各堆积/遗物单元编号 [1]–[21] 及小字注释
//   （"space left by a removed jar"、sherds、copper slag、shell fragments、
//    ovicaprine astragalus / lower limbs / tail、layer with broken mandible,
//    teeth and ribs (16)、moulds of vertical logs、pink mud、charcal and
//    food mud、fish vertebrae、earth and corroded copper）。
//  左上：指北针（圆内 N 三角）；平面图左：图题 "Fifth stage (events 20-21)"
//   与 0–1–2 m 阶梯比例尺。
//  左下：探方现场照片（土坑、陶罐、人骨、比例尺杆）。
//  中下：陶器线图 a–n（左半剖面、右半外视）与 0–5–10 cm 比例尺。
//  右下：黑底陶器照片 a–n（与线图一一对应）及白色比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1139
#let H = 926
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let ln = (paint: ink, thickness: 0.7pt)
#let thin = (paint: ink, thickness: 0.45pt)

// —— 平面图用：小字注释与引线 ——
#let note(x, y, s, sz: 5.4pt, col: rgb("#2a2a2a"), anchor: "center") = draw.content(P(x, y), text(size: sz, fill: col)[#s], anchor: anchor)
#let tag(x, y, s, col: rgb("#1a1a1a")) = draw.content(P(x, y), text(size: 8pt, fill: col)[[#s]], anchor: "center")
#let lead(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#3a3a3a"), thickness: 0.45pt))
// 小圆点（遗物/堆积）
#let dot(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
// 小陶罐示意（平面图中）
#let potTop(x, y, r, col) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: (paint: rgb("#5a5038"), thickness: 0.5pt))
  draw.circle(P(x, y), radius: r * 0.55 * u, fill: rgb("#3a3224"), stroke: none)
}

// —— 陶器线图：碗/罐（左半剖面黑壁、右半外视；可选纹饰）——
#let bowlLine(cx, top, hw, h, pattern: 0) = {
  // 剖面线（左半：内壁与外壁之间的壁厚）
  draw.line(P(cx - hw, top), P(cx - hw * 0.86, top + h * 0.5), P(cx - hw * 0.42, top + h * 0.9),
    P(cx, top + h), stroke: ln)
  draw.line(P(cx - hw + 3, top + 1), P(cx - hw * 0.86 + 3, top + h * 0.5), P(cx - hw * 0.42 + 2, top + h * 0.88),
    P(cx, top + h - 3), stroke: (paint: ink, thickness: 1.8pt))
  // 外视（右半）
  draw.line(P(cx + hw, top), P(cx + hw * 0.86, top + h * 0.5), P(cx + hw * 0.42, top + h * 0.9),
    P(cx, top + h), stroke: ln)
  // 口沿
  draw.line(P(cx - hw, top), P(cx + hw, top), stroke: (paint: ink, thickness: 1.6pt))
  // 底
  draw.line(P(cx - hw * 0.2, top + h), P(cx + hw * 0.2, top + h), stroke: ln)
  if pattern == 1 {
    // 斜网格带（上腹）
    for k in range(5) {
      draw.line(P(cx + 2 + k * 4, top + 8), P(cx + 8 + k * 4, top + 24), stroke: thin)
      draw.line(P(cx + 18 - k * 2, top + 8), P(cx + 12 - k * 2, top + 24), stroke: thin)
    }
    draw.line(P(cx, top + 6), P(cx + hw * 0.8, top + 6), stroke: thin)
    draw.line(P(cx, top + 26), P(cx + hw * 0.66, top + 26), stroke: thin)
  } else if pattern == 2 {
    draw.line(P(cx, top + 8), P(cx + hw * 0.78, top + 8), stroke: thin)
    draw.line(P(cx, top + 18), P(cx + hw * 0.72, top + 18), stroke: thin)
  }
}
#let jarLine(cx, top, hw, h, pattern: 0, spout: false) = {
  let ny = top + h * 0.08
  let sy = top + h * 0.12
  let wy = top + h * 0.28
  // 左半剖面
  draw.line(P(cx - hw * 0.42, top), P(cx - hw * 0.3, sy), P(cx - hw, wy), P(cx - hw * 0.82, top + h * 0.8),
    P(cx, top + h), stroke: ln)
  draw.line(P(cx - hw * 0.4, top + 2), P(cx - hw * 0.28, sy + 2), P(cx - hw + 3, wy), P(cx - hw * 0.82 + 3, top + h * 0.8),
    P(cx, top + h - 2), stroke: (paint: ink, thickness: 1.8pt))
  // 右半外视
  draw.line(P(cx + hw * 0.42, top), P(cx + hw * 0.3, sy), P(cx + hw, wy), P(cx + hw * 0.82, top + h * 0.8),
    P(cx, top + h), stroke: ln)
  // 口沿
  draw.line(P(cx - hw * 0.42, top), P(cx + hw * 0.42, top), stroke: (paint: ink, thickness: 1.6pt))
  // 底足
  draw.line(P(cx - hw * 0.3, top + h), P(cx + hw * 0.3, top + h), stroke: ln)
  // 纹饰
  if pattern == 1 {
    // 横带 + 波折纹（j）
    draw.line(P(cx, wy), P(cx + hw * 0.9, wy), stroke: (paint: ink, thickness: 1.2pt))
    for k in range(4) {
      let xa = cx + 4 + k * 12
      draw.line(P(xa, wy + 12), P(xa + 6, wy + 22), P(xa + 12, wy + 12), stroke: thin)
    }
    draw.line(P(cx, wy + 30), P(cx + hw * 0.82, wy + 30), stroke: (paint: ink, thickness: 1.2pt))
    // 左半剖面内横线
    for k in range(3) { draw.line(P(cx - hw * 0.8, wy + 8 + k * 8), P(cx - hw * 0.2, wy + 8 + k * 8), stroke: thin) }
  } else if pattern == 2 {
    // 口侧带（i）
    for k in range(3) { draw.line(P(cx + 2, top + 16 + k * 6), P(cx + hw * 0.86, top + 12 + k * 6), stroke: thin) }
  }
  if spout {
    // 斜流（i）
    draw.line(P(cx - hw * 0.98, wy - 8), P(cx - hw * 1.6, wy - 34), P(cx - hw * 1.66, wy - 28), P(cx - hw * 1.06, wy + 2), close: true,
      fill: rgb("#e8e4da"), stroke: ln)
  }
}
// 小型线图（纺轮/小杯 m, n）
#let smallCup(cx, top, hw, h) = {
  draw.line(P(cx - hw, top), P(cx - hw * 0.7, top + h), P(cx + hw * 0.7, top + h), P(cx + hw, top), stroke: ln)
  draw.line(P(cx, top), P(cx, top + h), stroke: thin)
}
#let spindle(cx, cy, w, h) = {
  draw.line(P(cx, cy - h / 2), P(cx + w / 2, cy), P(cx, cy + h / 2), P(cx - w / 2, cy), close: true, stroke: ln)
  draw.circle(P(cx, cy), radius: w * 0.18 * u, fill: ink, stroke: none)
}

// —— 陶器实物照片示意（碗/罐，色块+高光+纹理）——
#let bowlPhoto(cx, top, hw, h, col: rgb("#b8b29c"), col2: rgb("#8a8470"), crack: false) = {
  draw.line(P(cx - hw, top), P(cx - hw * 0.8, top + h * 0.6), P(cx - hw * 0.36, top + h * 0.96), P(cx, top + h),
    P(cx + hw * 0.36, top + h * 0.96), P(cx + hw * 0.8, top + h * 0.6), P(cx + hw, top), close: true,
    fill: col, stroke: (paint: col2, thickness: 0.7pt))
  // 口沿暗影与内壁亮边
  draw.line(P(cx - hw, top), P(cx, top + 6), P(cx + hw, top), stroke: (paint: col2, thickness: 2pt))
  draw.line(P(cx - hw * 0.7, top + 8), P(cx - hw * 0.6, top + 6), stroke: (paint: rgb("#dedad0"), thickness: 2pt))
  // 竖条光泽
  draw.line(P(cx - hw * 0.45, top + 10), P(cx - hw * 0.36, top + h * 0.8), stroke: (paint: rgb("#e8e4da"), thickness: 3pt))
  for i in range(16) {
    let fx = calc.fract(i * 0.6180339 + 0.2)
    let fy = calc.fract(i * 0.7548776 + 0.3)
    draw.circle(P(cx - hw * 0.8 + fx * hw * 1.6, top + 8 + fy * h * 0.8), radius: (1 + 1.6 * fx) * u,
      fill: if calc.even(i) { col2 } else { rgb("#dedad0") }, stroke: none)
  }
  if crack {
    draw.line(P(cx - hw * 0.1, top + 4), P(cx + hw * 0.1, top + h * 0.4), P(cx - hw * 0.05, top + h * 0.7), stroke: (paint: rgb("#3a3428"), thickness: 1pt))
  }
}
#let jarPhoto(cx, top, hw, h, col: rgb("#c8bca4"), col2: rgb("#8a7e66"), crack: false, handle: false) = {
  let ny = top + h * 0.08
  let wy = top + h * 0.26
  draw.line(P(cx - hw * 0.42, top), P(cx - hw * 0.3, ny), P(cx - hw, wy), P(cx - hw * 0.8, top + h * 0.82),
    P(cx - hw * 0.36, top + h), P(cx + hw * 0.36, top + h), P(cx + hw * 0.8, top + h * 0.82), P(cx + hw, wy),
    P(cx + hw * 0.3, ny), P(cx + hw * 0.42, top), close: true, fill: col, stroke: (paint: col2, thickness: 0.7pt))
  draw.line(P(cx - hw * 0.42, top), P(cx, top + 5), P(cx + hw * 0.42, top), stroke: (paint: col2, thickness: 2pt))
  // 高光与暗部
  draw.line(P(cx - hw * 0.6, wy + 4), P(cx - hw * 0.46, top + h * 0.74), stroke: (paint: rgb("#ece8dc"), thickness: 3pt))
  draw.line(P(cx + hw * 0.7, wy + 4), P(cx + hw * 0.56, top + h * 0.76), stroke: (paint: col2, thickness: 3pt))
  for i in range(18) {
    let fx = calc.fract(i * 0.6180339 + 0.3)
    let fy = calc.fract(i * 0.7548776 + 0.5)
    draw.circle(P(cx - hw * 0.75 + fx * hw * 1.5, top + 8 + fy * h * 0.84), radius: (1 + 1.8 * fx) * u,
      fill: if calc.even(i) { col2 } else { rgb("#e4d8c0") }, stroke: none)
  }
  if crack { draw.line(P(cx + hw * 0.2, ny + 4), P(cx - hw * 0.1, top + h * 0.42), P(cx + hw * 0.12, top + h * 0.72), stroke: (paint: rgb("#3a3428"), thickness: 1pt)) }
  if handle {
    draw.line(P(cx + hw * 0.82, wy), P(cx + hw * 1.3, wy - 16), P(cx + hw * 1.34, wy - 2), P(cx + hw * 0.84, wy + 12), close: true,
      fill: col, stroke: (paint: col2, thickness: 0.7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================================================
  // 上部：平面图
  // ============================================================
  // 外轮廓（淡黄主区）
  let base = ((380, 186), (410, 138), (470, 112), (530, 100), (576, 62), (614, 46), (648, 52),
    (660, 78), (700, 86), (760, 72), (810, 46), (860, 34), (920, 46), (966, 84), (996, 134),
    (1006, 200), (996, 262), (968, 314), (900, 348), (820, 360), (740, 364), (660, 352),
    (590, 340), (520, 320), (464, 290), (420, 250), (388, 216))
  draw.line(..base.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f0e6ce"), stroke: none)
  // 左部 [3] 区（浅黄）
  draw.line(P(394, 190), P(450, 150), P(530, 150), P(552, 230), P(530, 280), P(460, 280), P(410, 240), close: true,
    fill: rgb("#f6ecd6"), stroke: (paint: rgb("#8a8070"), thickness: 0.5pt))
  // 左上 [2]/[21] 区
  draw.line(P(596, 66), P(648, 54), P(668, 84), P(654, 120), P(604, 132), P(582, 100), close: true,
    fill: rgb("#f4ead2"), stroke: (paint: rgb("#8a8070"), thickness: 0.5pt))
  // 粉红椭圆 [21] 圆
  draw.line(P(602, 112), P(608, 92), P(630, 86), P(648, 98), P(648, 118), P(630, 132), P(608, 128), close: true,
    fill: rgb("#e8c4b4"), stroke: (paint: rgb("#a86a5a"), thickness: 0.6pt))
  // 灰色带 [14]
  draw.line(P(600, 150), P(660, 136), P(750, 136), P(764, 200), P(756, 280), P(700, 330), P(620, 342),
    P(580, 300), P(586, 226), close: true, fill: rgb("#d6d2c8"), stroke: (paint: rgb("#7a766c"), thickness: 0.5pt))
  // 上部 [19]/[20] 粉红区（大）
  draw.line(P(652, 92), P(700, 80), P(760, 66), P(812, 42), P(862, 34), P(920, 46), P(964, 86),
    P(994, 134), P(1000, 196), P(988, 252), P(950, 286), P(892, 294), P(840, 270), P(800, 224),
    P(776, 166), P(742, 144), P(690, 140), P(660, 128), close: true, fill: rgb("#ecd2c2").transparentize(25%),
    stroke: (paint: rgb("#a87666"), thickness: 0.5pt))
  // 绿色竖带（moulds 区）
  draw.line(P(720, 150), P(768, 148), P(790, 220), P(778, 296), P(742, 330), P(704, 326), P(694, 260),
    P(700, 190), close: true, fill: rgb("#c8d8ae").transparentize(20%), stroke: (paint: rgb("#6a8a56"), thickness: 0.5pt))
  // 右侧土丘区（骨架区）
  draw.line(P(780, 150), P(840, 118), P(900, 108), P(980, 130), P(1000, 190), P(990, 260), P(950, 316),
    P(890, 330), P(830, 310), P(790, 260), close: true, fill: rgb("#e8d8bc").transparentize(35%), stroke: (paint: rgb("#9a8a6a"), thickness: 0.5pt))

  // —— 遗迹细节 ——
  // 顶部 "space left by a removed jar" 圆形痕迹（虚线圆）
  draw.circle(P(628, 88), radius: 18 * u, fill: none, stroke: (paint: rgb("#8a8070"), thickness: 0.5pt, dash: (2pt, 2pt)))
  // 左上角小陶片（橙色）
  for (px, py, r) in ((558, 112, 7), (576, 130, 6), (540, 150, 5), (590, 150, 5)) {
    draw.circle(P(px, py), radius: r * u, fill: rgb("#d89848"), stroke: (paint: rgb("#8a5a1c"), thickness: 0.5pt))
  }
  // 上部 sherds（小橙片）
  for (px, py, r) in ((700, 120, 5), (736, 124, 4.5), (778, 112, 5), (812, 130, 4)) {
    draw.circle(P(px, py), radius: r * u, fill: rgb("#d89848"), stroke: (paint: rgb("#8a5a1c"), thickness: 0.5pt))
  }
  // copper slag（绿点）
  for (px, py, r) in ((902, 118, 5), (916, 128, 4), (932, 116, 4.5), (948, 130, 3.5)) {
    draw.circle(P(px, py), radius: r * u, fill: rgb("#6a9a5a"), stroke: none)
  }
  // 小型骨骼/珠（浅色小块）
  for (px, py, w, h) in ((470, 108, 16, 5), (486, 116, 12, 4), (650, 100, 12, 4)) {
    draw.rect(P(px, py), P(px + w, py + h), fill: rgb("#e8e0cc"), stroke: (paint: rgb("#8a8070"), thickness: 0.4pt))
  }
  // 中央 "ovicaprine lower limbs" 骨骼（两根灰骨）
  draw.line(P(520, 168), P(548, 152), P(556, 158), P(528, 176), close: true, fill: rgb("#b0b0a8"), stroke: (paint: rgb("#6a6a62"), thickness: 0.5pt))
  draw.line(P(536, 180), P(566, 172), P(570, 180), P(540, 190), close: true, fill: rgb("#b0b0a8"), stroke: (paint: rgb("#6a6a62"), thickness: 0.5pt))
  // 中央灰带内：竖木朽痕（moulds of vertical logs）—— 一排小绿圈
  for k in range(10) {
    draw.circle(P(736 + (k * 9) - (k * k) * 0.25, 262 + k * 7), radius: 4.2 * u, fill: rgb("#c8d8ae"), stroke: (paint: rgb("#6a8a56"), thickness: 0.5pt))
  }
  // 底部绿色小圈（charcal and food mud 附近）
  for k in range(4) { draw.circle(P(680 + k * 9, 318 + k * 2), radius: 3.6 * u, fill: rgb("#c8d8ae"), stroke: (paint: rgb("#6a8a56"), thickness: 0.5pt)) }
  // 下部陶罐/器物堆积（粉红/橙/绿/蓝团块）
  for (px, py, r, col) in ((770, 296, 18, rgb("#e0b0a0")), (822, 282, 15, rgb("#e0b0a0")), (862, 300, 14, rgb("#d8a890")),
    (804, 250, 13, rgb("#e0b0a0")), (838, 280, 12, rgb("#e8b8a8")), (800, 322, 12, rgb("#c8b890"))) {
    draw.circle(P(px, py), radius: r * u, fill: col, stroke: (paint: rgb("#9a6a5a"), thickness: 0.5pt))
    draw.circle(P(px, py), radius: r * 0.4 * u, fill: rgb("#7a4a3a").transparentize(40%), stroke: none)
  }
  // 小绿团/铜绿块
  draw.circle(P(822, 318), radius: 8 * u, fill: rgb("#6aa890"), stroke: (paint: rgb("#3a6a58"), thickness: 0.5pt))
  // 骨/其他（蓝绿小块）
  draw.circle(P(756, 286), radius: 7 * u, fill: rgb("#d89848"), stroke: (paint: rgb("#8a5a1c"), thickness: 0.5pt))
  // 右上 "ovicaprine astragalus" 圆块 + 骨
  draw.circle(P(838, 196), radius: 12 * u, fill: rgb("#c8a878"), stroke: (paint: rgb("#8a6a3a"), thickness: 0.5pt))
  draw.circle(P(862, 214), radius: 10 * u, fill: rgb("#d8b888"), stroke: (paint: rgb("#8a6a3a"), thickness: 0.5pt))
  // 右上角 "m m" 两根小球/木钉
  draw.circle(P(880, 142), radius: 5 * u, fill: rgb("#8a8a6a"), stroke: (paint: rgb("#4a4a34"), thickness: 0.5pt))
  draw.circle(P(902, 150), radius: 5 * u, fill: rgb("#8a8a6a"), stroke: (paint: rgb("#4a4a34"), thickness: 0.5pt))
  draw.content(P(888, 172), text(size: 7pt)[m], anchor: "center")
  draw.content(P(906, 180), text(size: 7pt)[m], anchor: "center")
  // 骨骼（右侧，"th" 人骨/动物骨：肋骨+长骨）
  draw.hobby(P(872, 232), P(900, 220), P(930, 214), P(950, 222), stroke: (paint: rgb("#b8b4a4"), thickness: 3pt))
  for k in range(5) {
    draw.hobby(P(884 + k * 10, 228 + k * 0.5), P(890 + k * 10, 240), P(882 + k * 10, 250),
      stroke: (paint: rgb("#c8c4b4"), thickness: 2.4pt))
  }
  draw.line(P(930, 230), P(966, 240), P(964, 250), P(928, 242), close: true, fill: rgb("#c8c4b4"), stroke: (paint: rgb("#8a8474"), thickness: 0.5pt))
  draw.content(P(964, 256), text(size: 9pt)[th], anchor: "center")
  // 右侧小散件
  for (px, py, r, col) in ((936, 300, 8, rgb("#d89848")), (908, 322, 6, rgb("#c8a878")), (950, 270, 6, rgb("#e0b0a0"))) {
    draw.circle(P(px, py), radius: r * u, fill: col, stroke: (paint: rgb("#7a5a3a"), thickness: 0.5pt))
  }

  // —— 编号标签 [1]–[21] ——
  tag(452, 86, "1"); lead(452, 96, 430, 150)
  tag(556, 128, "2")
  tag(476, 226, "3")
  tag(558, 334, "4")
  tag(966, 316, "5")
  tag(838, 242, "6")
  tag(822, 208, "7")
  tag(934, 152, "8")
  tag(820, 286, "9")
  tag(642, 344, "10")
  tag(840, 196, "11")
  tag(710, 232, "12")
  tag(662, 148, "13")
  tag(608, 224, "14")
  tag(954, 178, "15")
  tag(950, 292, "16")
  tag(940, 42, "17")
  tag(900, 368, "18")
  tag(806, 118, "19")
  tag(614, 46, "20", col: rgb("#b23a2a"))
  tag(612, 98, "21", col: rgb("#b23a2a"))

  // —— 平面图内小字注释 ——
  note(662, 66, "空间 左 由 a", sz: 5pt)
  note(662, 74, "移走的罐", sz: 5pt)
  note(792, 86, "陶片", sz: 5.4pt)
  note(922, 86, "铜渣", sz: 5.4pt)
  note(976, 106, "贝壳碎片", sz: 5pt)
  note(858, 122, "羊类", sz: 5.4pt)
  note(858, 131, "astragalus", sz: 5.4pt)
  note(548, 176, "羊类", sz: 5.4pt)
  note(548, 185, "下 limbs", sz: 5.4pt)
  note(700, 190, "层 含", sz: 5pt)
  note(700, 196, "残破 mandible,", sz: 5pt)
  note(700, 202, "teeth 与 ribs (16)", sz: 5pt)
  note(718, 226, "模具", sz: 5pt)
  note(718, 234, "vertical logs", sz: 5pt)
  note(728, 250, "粉红色泥", sz: 5pt)
  note(700, 286, "charcal 与", sz: 5pt)
  note(700, 294, "food 泥", sz: 5pt)
  note(700, 322, "鱼椎骨", sz: 5pt)
  note(808, 352, "土 与", sz: 5pt)
  note(808, 359, "锈蚀铜器", sz: 5pt)
  note(902, 262, "羊类", sz: 5pt)
  note(902, 270, "tail", sz: 5pt)
  // 引线
  lead(640, 76, 628, 88)
  lead(600, 106, 596, 104)
  lead(744, 80, 744, 96)
  lead(858, 138, 862, 150)
  lead(856, 108, 896, 116)
  lead(940, 112, 944, 114)
  lead(560, 170, 548, 162)
  lead(660, 190, 700, 186)
  lead(718, 212, 732, 200)
  lead(918, 250, 956, 236)
  lead(820, 344, 820, 330)

  // —— 指北针（左上圆内三角 N）——
  draw.circle(P(66, 152), radius: 24 * u, fill: none, stroke: ln)
  draw.line(P(60, 160), P(72, 160), P(66, 136), close: true, fill: ink, stroke: none)
  draw.content(P(66, 168), text(size: 8pt)[N], anchor: "center")
  // —— 图题与比例尺 ——
  draw.content(P(170, 176), text(size: 13.5pt)[Fifth 阶段 (事件 20-21)], anchor: "west")
  // 阶梯比例尺 0–2 m
  let sby = 230
  let segs = ((96, 16), (112, 10), (122, 14), (136, 10), (146, 14), (160, 12), (172, 14), (186, 12), (198, 14))
  for k in range(segs.len()) {
    let (sx, sw) = segs.at(k)
    draw.rect(P(sx, sby - 14), P(sx + sw, sby), fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  // 长黑条至 2 m
  draw.rect(P(206, sby - 16), P(406, sby - 4), fill: ink, stroke: none)
  draw.content(P(96, sby + 8), text(size: 9pt)[0], anchor: "center")
  draw.content(P(286, sby + 8), text(size: 9pt)[1], anchor: "center")
  draw.content(P(410, sby + 8), text(size: 9pt)[2 m], anchor: "center")

  // ============================================================
  // 左下：现场照片
  // ============================================================
  let px0 = 4
  let py0 = 368
  let px1 = 362
  let py1 = 920
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#8a7052"), stroke: none)
  // 土色斑驳（大块明暗）
  for i in range(34) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    draw.circle(P(px0 + fx * (px1 - px0), py0 + fy * (py1 - py0)), radius: (16 + 26 * calc.fract(i * 0.41)) * u,
      fill: if calc.even(i) { rgb("#725a40") } else { rgb("#a48a68") }, stroke: none)
  }
  // 坑内较深土区（中部）
  draw.line(P(60, 520), P(140, 430), P(260, 410), P(330, 470), P(340, 640), P(310, 780), P(230, 860),
    P(120, 870), P(40, 800), P(24, 640), close: true, fill: rgb("#6e5840").transparentize(30%), stroke: none)
  // 上缘亮土壁
  draw.line(P(4, 380), P(120, 372), P(240, 386), P(340, 406), P(362, 430), P(340, 460), P(250, 420),
    P(120, 404), P(20, 420), close: true, fill: rgb("#b89c76").transparentize(20%), stroke: none)
  // 陶罐（照片中：圆口/侧视）
  for (cx, cy, r, col) in ((160, 560, 24, rgb("#c8a678")), (188, 636, 20, rgb("#b89464")), (176, 756, 22, rgb("#e0d8c8")),
    (210, 848, 22, rgb("#c8a678")), (130, 858, 20, rgb("#b08c5c")), (250, 800, 14, rgb("#d8c8a8"))) {
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: (paint: rgb("#5a4a30"), thickness: 0.8pt))
    draw.circle(P(cx, cy), radius: r * 0.5 * u, fill: rgb("#4a3c28").transparentize(20%), stroke: none)
    draw.hobby(P(cx - r * 0.6, cy - r * 0.3), P(cx - r * 0.2, cy - r * 0.7), P(cx + r * 0.2, cy - r * 0.6),
      stroke: (paint: rgb("#eee4d0"), thickness: 1.6pt))
  }
  // 骨骼（浅色长骨/肋）
  for k in range(6) {
    draw.hobby(P(170 + k * 8, 700 + k * 14), P(210 + k * 10, 716 + k * 12), P(250 + k * 8, 706 + k * 12),
      stroke: (paint: rgb("#cfc4ac"), thickness: 3pt))
  }
  draw.line(P(156, 690), P(300, 740), stroke: (paint: rgb("#d8ccb4"), thickness: 4pt))
  draw.line(P(206, 680), P(286, 780), stroke: (paint: rgb("#c4b89c"), thickness: 3pt))
  // 小青铜/蓝白物（中左）
  draw.circle(P(150, 704), radius: 10 * u, fill: rgb("#8a9a9a"), stroke: (paint: rgb("#5a6a6a"), thickness: 0.6pt))
  draw.circle(P(150, 704), radius: 4 * u, fill: rgb("#3a4a4a"), stroke: none)
  // 环形器（右侧，白色环）
  draw.circle(P(278, 690), radius: 18 * u, fill: none, stroke: (paint: rgb("#e0d8c4"), thickness: 4pt))
  draw.circle(P(278, 690), radius: 12 * u, fill: none, stroke: (paint: rgb("#5a4a30"), thickness: 1pt))
  // 比例尺杆（右侧竖立，蓝白分段、黑顶）
  let rx = 324
  for k in range(10) {
    draw.rect(P(rx - 5, 690 + k * 17), P(rx + 5, 690 + (k + 1) * 17),
      fill: if calc.rem(k, 2) == 0 { rgb("#e8e8e0") } else { rgb("#5a7a9a") }, stroke: (paint: rgb("#2a2a2a"), thickness: 0.4pt))
  }
  draw.rect(P(rx - 5, 664), P(rx + 5, 690), fill: rgb("#1a1a1a"), stroke: none)
  draw.line(P(rx, 690), P(rx, 860), stroke: (paint: rgb("#1a1a1a"), thickness: 1pt))

  // ============================================================
  // 中下：陶器线图 a–n
  // ============================================================
  let lab = (x, y, s) => draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
  // a, b
  bowlLine(486, 396, 38, 52, pattern: 1); lab(486, 462, "a")
  bowlLine(600, 396, 28, 44, pattern: 2); lab(600, 452, "b")
  // c, d
  bowlLine(482, 478, 44, 56, pattern: 0); lab(482, 546, "c")
  bowlLine(602, 482, 26, 40, pattern: 0); lab(602, 532, "d")
  // e, f, g（罐）
  jarLine(478, 550, 32, 74, pattern: 2); lab(478, 636, "e")
  jarLine(586, 552, 34, 78, pattern: 0); lab(586, 642, "f")
  jarLine(686, 556, 28, 68, pattern: 0); lab(686, 636, "g")
  // h, i, j
  bowlLine(480, 642, 42, 70, pattern: 0); lab(480, 724, "h")
  jarLine(588, 652, 34, 68, pattern: 2, spout: true); lab(588, 732, "i")
  jarLine(690, 648, 34, 72, pattern: 1); lab(690, 734, "j")
  // k, l, m, n
  jarLine(488, 744, 36, 62, pattern: 0); lab(488, 816, "k")
  bowlLine(606, 752, 28, 44, pattern: 0); lab(606, 806, "l")
  spindle(688, 770, 14, 34); spindle(714, 770, 14, 34)
  lab(688, 800, "m"); lab(714, 800, "n")
  // 线图比例尺 0–5–10 cm
  let lx = 588
  let ly = 886
  for k in range(8) {
    draw.rect(P(lx + k * 15, ly), P(lx + (k + 1) * 15, ly + 6),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(lx - 4, ly + 18), text(size: 7pt)[0], anchor: "center")
  draw.content(P(lx + 60, ly + 18), text(size: 7pt)[5], anchor: "center")
  draw.content(P(lx + 120 + 12, ly + 18), text(size: 7pt)[10 cm], anchor: "center")

  // ============================================================
  // 右下：黑底陶器照片 a–n
  // ============================================================
  draw.rect(P(748, 372), P(1136, 920), fill: rgb("#0c0c0b"), stroke: none)
  let wl = (x, y, s) => draw.content(P(x, y), text(size: 8pt, fill: rgb("#f0f0ea"))[#s], anchor: "center")
  // a, b
  bowlPhoto(814, 392, 36, 52, col: rgb("#cfcab4"), col2: rgb("#6a6a5c")); wl(850, 434, "a")
  bowlPhoto(908, 396, 28, 44, col: rgb("#c8c4ac"), col2: rgb("#6a6a5c")); wl(938, 432, "b")
  // c, d（橙色碗）
  bowlPhoto(814, 456, 42, 60, col: rgb("#d89858"), col2: rgb("#9a5a20")); wl(858, 512, "c")
  bowlPhoto(912, 460, 30, 44, col: rgb("#d09050"), col2: rgb("#9a5a20"), crack: true); wl(944, 498, "d")
  // e, f, g（罐）
  jarPhoto(812, 552, 36, 72, col: rgb("#8a9a8a"), col2: rgb("#4a5a4a")); wl(850, 636, "e")
  jarPhoto(908, 548, 34, 78, col: rgb("#c89080"), col2: rgb("#8a5040"), crack: true); wl(944, 640, "f")
  jarPhoto(998, 566, 26, 62, col: rgb("#c89048"), col2: rgb("#8a5a1c")); wl(1028, 628, "g")
  // h, i, j
  bowlPhoto(812, 656, 40, 68, col: rgb("#b8b4a0"), col2: rgb("#5a5848"), crack: true); wl(854, 734, "h")
  jarPhoto(902, 654, 34, 64, col: rgb("#c8a888"), col2: rgb("#8a6a48"), handle: true); wl(940, 730, "i")
  jarPhoto(1000, 672, 32, 62, col: rgb("#c8783c"), col2: rgb("#8a4a18")); wl(1036, 744, "j")
  // k（不规则残件）
  draw.line(P(790, 762), P(804, 744), P(826, 750), P(832, 774), P(820, 792), P(798, 790), close: true,
    fill: rgb("#c8c4b4"), stroke: (paint: rgb("#6a6a5c"), thickness: 0.7pt))
  draw.circle(P(816, 760), radius: 6 * u, fill: rgb("#8a9a8a"), stroke: none)
  wl(822, 814, "k")
  // l（红橙小碗）
  bowlPhoto(912, 760, 32, 44, col: rgb("#c86838"), col2: rgb("#8a3a14")); wl(946, 806, "l")
  // m（两竖向长片）、n（一小片）
  draw.line(P(1004, 750), P(1018, 744), P(1026, 770), P(1020, 804), P(1008, 812), P(1000, 790), close: true,
    fill: rgb("#d89848"), stroke: (paint: rgb("#8a5a1c"), thickness: 0.7pt))
  draw.line(P(1034, 754), P(1044, 750), P(1048, 772), P(1042, 796), P(1034, 800), close: true,
    fill: rgb("#c88838"), stroke: (paint: rgb("#8a5a1c"), thickness: 0.7pt))
  draw.line(P(1066, 764), P(1074, 760), P(1078, 776), P(1072, 790), P(1064, 788), close: true,
    fill: rgb("#c89048"), stroke: (paint: rgb("#8a5a1c"), thickness: 0.7pt))
  wl(1024, 824, "m"); wl(1066, 800, "n")
  // 白色比例尺（照片底部两段）
  for k in range(6) {
    draw.rect(P(912 + k * 14, 838), P(912 + (k + 1) * 14, 846),
      fill: if calc.even(k) { rgb("#f4f4f0") } else { rgb("#0c0c0b") }, stroke: (paint: rgb("#f4f4f0"), thickness: 0.4pt))
  }
  for k in range(6) {
    draw.rect(P(1000 + k * 12, 838), P(1000 + (k + 1) * 12, 846),
      fill: if calc.even(k) { rgb("#f4f4f0") } else { rgb("#0c0c0b") }, stroke: (paint: rgb("#f4f4f0"), thickness: 0.4pt))
  }
})
