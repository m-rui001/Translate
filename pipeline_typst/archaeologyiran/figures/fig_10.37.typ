// =====================================================================
// 图 10.37 —— 某遗址（Ozbaki? / 磁法勘探）地球物理磁测图与遗迹解释图
// 原图：figures/fig_10.37.jpg（949×382）
// 说明：左图为磁测异常灰度/点描图（方格网 100 m，坐标 800–1300 m E、
//       1000–1200 m N；测区呈阶梯状块体，密集点斑表示异常区；中央灰色圆斑为
//       强异常，右上有线状异常），带指北针；
//       右图为同一方格网上的磁测遗迹解释图：墙线、矩形房址、灰色圆斑、
//       斜向条带、虚线围栏与字母标记 C–K，附指北针与 0–100 m 比例尺。
//       点斑与墙线以确定性伪随机/简化线条示意，方格、标注、比例尺与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 949
#let H = 382
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let gridc = rgb("#b9b9b9")
#let speck = rgb("#3c3c3c")
#let speck2 = rgb("#6e6e6e")
#let grayfill = rgb("#c4c4c4")
#let lav = rgb("#b9b4d8")
#let mag = rgb("#d7a6d0")

// 左图网格（x0,y0 为左上，nx×ny 单元，cell 为边长）
#let gridline(x0, y0, nx, ny, cell) = {
  for i in range(nx + 1) {
    draw.line(P(x0 + i * cell, y0), P(x0 + i * cell, y0 + ny * cell), stroke: (paint: gridc, thickness: 0.5pt))
  }
  for j in range(ny + 1) {
    draw.line(P(x0, y0 + j * cell), P(x0 + nx * cell, y0 + j * cell), stroke: (paint: gridc, thickness: 0.5pt))
  }
}
// 确定性伪随机（整数哈希，避免线性相关）
#let rnd(a, b, c) = {
  let h = a * 2654435 + b * 40503 + c * 83492791
  h = calc.rem(h * 16807 + a * a * 97 + b * b * 13, 1000003)
  h / 1000003
}
// 单元格内的磁异常点描（灰底 + 大量小点与短划，模拟密集磁异常纹理）
// 用线性同余发生器逐点产生互不相关的坐标
#let speckcell(x0, y0, cell, seed) = {
  draw.rect(P(x0, y0), P(x0 + cell, y0 + cell), fill: rgb("#d6d6d6"), stroke: none)
  let st = 12345 + seed * 7919
  for k in range(120) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fr = st / 2147483
    let rr = 1.1 + fr * 1.6
    draw.circle(P(x0 + fx * cell, y0 + fy * cell), radius: rr * L,
      fill: if calc.even(k) { speck } else { speck2 }, stroke: none)
  }
  for k in range(18) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    let px = x0 + fx * (cell - 10)
    let py = y0 + fy * cell
    draw.line(P(px, py), P(px + 4, py + 3), stroke: (paint: speck, thickness: 0.9pt))
  }
}
// 磁异常较淡的块（浅灰底）
#let graycell(x0, y0, cell) = {
  draw.rect(P(x0, y0), P(x0 + cell, y0 + cell), fill: rgb("#e9e9e9"), stroke: none)
}
// 右图线条 helper
#let ln(x1, y1, x2, y2, col: ink, th: 0.9pt, dash: none) = {
  if dash == none {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th))
  } else {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th, dash: dash))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左图：磁测异常图 ====================
  // 外框
  draw.rect(P(8, 8), P(470, 372), fill: none, stroke: (paint: ink, thickness: 0.9pt))
  let gx = 10
  let gy = 10
  let cell = 51.5
  gridline(gx, gy, 9, 7, cell)
  // 测区覆盖的单元（阶梯状）
  let cov = (
    (3, 1), (4, 1),
    (2, 2), (3, 2), (4, 2), (5, 2), (6, 2),
    (0, 3), (1, 3), (2, 3), (3, 3), (4, 3), (5, 3), (6, 3),
    (0, 4), (1, 4), (2, 4), (3, 4), (4, 4), (5, 4), (6, 4), (7, 4),
    (4, 5), (5, 5), (6, 5), (7, 5), (8, 5),
    (4, 6), (5, 6), (6, 6), (7, 6), (8, 6),
  )
  // 灰度较淡的单元（边缘与南部）
  let lightcells = ((0, 3), (1, 3), (0, 4), (1, 4), (2, 4), (3, 4), (4, 4), (4, 5), (5, 5), (6, 5), (7, 5), (4, 6), (5, 6), (6, 6), (7, 6), (8, 6), (8, 5))
  for (cx, cy) in lightcells {
    graycell(gx + cx * cell, gy + cy * cell, cell)
  }
  // 点描（暗块）
  let sd = 1
  for (cx, cy) in cov {
    if not lightcells.contains((cx, cy)) {
      speckcell(gx + cx * cell, gy + cy * cell, cell, sd)
    }
    sd += 1
  }
  // 浅灰块上补少量细点
  for (cx, cy) in lightcells {
    let st = 4421 + (cx * 31 + cy * 17) * 101
    for k in range(24) {
      st = calc.rem(st * 1103515 + 12345, 2147483)
      let fx = st / 2147483
      st = calc.rem(st * 1103515 + 12345, 2147483)
      let fy = st / 2147483
      draw.circle(P(gx + cx * cell + fx * cell, gy + cy * cell + fy * cell),
        radius: (0.9 + fy * 1.2) * L, fill: speck2, stroke: none)
    }
  }
  // 顶部独立小簇（遗迹轮廓）
  draw.rect(P(282, 20), P(316, 52), fill: rgb("#efefef"), stroke: (paint: ink, thickness: 0.7pt))
  for k in range(10) {
    draw.circle(P(288 + rnd(k, 5, 1) * 26, 24 + rnd(k, 5, 2) * 24), radius: 1.3 * L, fill: speck, stroke: none)
  }
  // 白色缺块（E 区）与白色方块（发掘区）
  draw.rect(P(180, 212), P(230, 266), fill: white, stroke: none)
  draw.rect(P(202, 212), P(228, 262), fill: rgb("#f4f4f4"), stroke: (paint: rgb("#c0c0c0"), thickness: 0.5pt))
  // 中央强异常灰斑
  draw.circle(P(335, 152), radius: 18 * L, fill: grayfill, stroke: (paint: rgb("#9a9a9a"), thickness: 0.6pt))
  // 强异常旁的斜向线状异常（紫/洋红/灰）
  ln(306, 130, 336, 120, col: rgb("#8a7fb8"), th: 2.2pt)
  ln(310, 142, 352, 132, col: rgb("#8a7fb8"), th: 1.8pt)
  ln(300, 160, 330, 150, col: rgb("#8a7fb8"), th: 1.8pt)
  ln(320, 180, 360, 160, col: rgb("#a9a4c8"), th: 1.6pt)
  ln(322, 196, 356, 176, col: rgb("#a9a4c8"), th: 1.6pt)
  ln(330, 206, 368, 186, col: rgb("#a9a4c8"), th: 1.6pt)
  ln(336, 120, 352, 108, col: mag, th: 2.0pt)
  // 右上线性异常（红/灰线）
  ln(280, 36, 320, 28, col: rgb("#c98a84"), th: 1.4pt)
  ln(286, 44, 330, 34, col: rgb("#b0b0b0"), th: 1.2pt)
  ln(292, 52, 322, 44, col: rgb("#c98a84"), th: 1.0pt)
  // 散布的粗线状异常（建筑）
  ln(100, 152, 150, 140, col: speck, th: 2.0pt)
  ln(120, 180, 130, 222, col: speck, th: 2.0pt)
  ln(176, 128, 206, 126, col: speck, th: 1.8pt)
  ln(256, 190, 300, 178, col: speck, th: 2.0pt)
  ln(360, 200, 400, 208, col: speck, th: 2.0pt)
  ln(350, 240, 400, 250, col: speck, th: 1.8pt)
  ln(250, 272, 300, 262, col: speck, th: 2.0pt)
  // 指北针（左）
  draw.line(close: true, P(90, 88), P(97, 112), P(90, 105), fill: black, stroke: none)
  draw.line(close: true, P(90, 88), P(83, 112), P(90, 105), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 左图坐标标签
  let ylab = ((63, "1200"), (75, "m N"), (118, "1100"), (208, "1000"))
  // 1200 / m N 两行、1100、1000
  draw.content(P(18, 64), text(size: 7.6pt)[1200], anchor: "center")
  draw.content(P(18, 76), text(size: 7.6pt)[m N], anchor: "center")
  draw.content(P(22, 124), text(size: 7.6pt)[1100], anchor: "center")
  draw.content(P(22, 214), text(size: 7.6pt)[1000], anchor: "center")
  draw.content(P(37, 300), text(size: 7.6pt)[800], anchor: "center")
  draw.content(P(101, 300), text(size: 7.6pt)[900], anchor: "center")
  draw.content(P(212, 344), text(size: 7.6pt)[1000], anchor: "center")
  draw.content(P(290, 344), text(size: 7.6pt)[1100], anchor: "center")
  draw.content(P(368, 344), text(size: 7.6pt)[1200], anchor: "center")
  draw.content(P(438, 344), text(size: 7.6pt)[1300 m E], anchor: "center")

  // ==================== 右图：遗迹解释图 ====================
  draw.rect(P(478, 8), P(940, 372), fill: none, stroke: (paint: ink, thickness: 0.9pt))
  let hx = 480
  let hy = 10
  gridline(hx, hy, 9, 7, cell)
  // ---- 顶部小遗迹群 ----
  ln(650, 42, 700, 36, th: 1.0pt)
  ln(660, 48, 712, 60, th: 0.8pt)
  ln(668, 38, 678, 70, th: 0.8pt)
  ln(684, 40, 696, 74, th: 0.8pt)
  draw.rect(P(656, 52), P(690, 74), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  ln(690, 62, 704, 78, th: 0.7pt)
  // 北部散线
  ln(650, 120, 700, 96, th: 0.7pt)
  ln(660, 130, 712, 104, th: 0.7pt)
  ln(628, 86, 640, 96, th: 0.7pt)
  // ---- 左侧散布遗迹 ----
  ln(525, 140, 540, 136, th: 0.8pt)
  ln(540, 136, 546, 150, th: 0.8pt)
  ln(546, 150, 530, 154, th: 0.8pt)
  draw.rect(P(532, 162), P(546, 178), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  ln(515, 190, 530, 184, th: 0.8pt)
  ln(520, 200, 536, 208, th: 0.8pt)
  ln(560, 152, 600, 148, th: 0.8pt)
  ln(560, 152, 564, 168, th: 0.8pt)
  // 左下 L 形与排线块
  draw.rect(P(520, 225), P(566, 252), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  ln(536, 225, 536, 252, th: 0.7pt)
  ln(552, 225, 552, 252, th: 0.7pt)
  ln(528, 236, 562, 240, th: 0.7pt)
  for i in range(5) {
    ln(536 + i * 6, 256, 534 + i * 6, 270, th: 0.7pt)
  }
  ln(550, 262, 580, 258, th: 0.7pt)
  draw.rect(P(566, 244), P(596, 272), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  ln(574, 244, 574, 272, th: 0.6pt)
  ln(584, 244, 584, 272, th: 0.6pt)
  // ---- 中央大型建筑围垣 ----
  ln(646, 112, 786, 122, th: 1.4pt)
  ln(648, 112, 660, 246, th: 1.4pt)
  ln(786, 122, 792, 232, th: 1.4pt)
  ln(660, 246, 774, 266, th: 1.4pt)
  ln(792, 232, 808, 302, th: 1.4pt)
  // 内部房址
  draw.rect(P(676, 130), P(704, 148), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  draw.rect(P(716, 126), P(746, 144), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  ln(690, 148, 690, 172, th: 0.8pt)
  ln(712, 148, 712, 180, th: 0.8pt)
  ln(728, 144, 728, 190, th: 0.8pt)
  ln(748, 144, 750, 178, th: 0.8pt)
  // 填色小矩形（探方）
  draw.rect(P(702, 168), P(730, 196), fill: rgb("#e2e2e2"), stroke: (paint: ink, thickness: 0.8pt))
  // 中央灰圆
  draw.circle(P(742, 154), radius: 18 * L, fill: grayfill, stroke: (paint: rgb("#9a9a9a"), thickness: 0.6pt))
  // 斜向淡紫条带
  for i in range(4) {
    ln(750 + i * 6, 160 + i * 4, 770 + i * 6, 186 + i * 4, col: lav, th: 2.6pt)
  }
  for i in range(3) {
    ln(752 + i * 7, 188 + i * 4, 772 + i * 7, 214 + i * 4, col: lav, th: 2.2pt)
  }
  // 深色短条带
  for i in range(4) {
    ln(798, 204 + i * 7, 812, 204 + i * 7, col: rgb("#2a2a2a"), th: 1.6pt)
  }
  // 南部延伸墙线与斜向虚线围栏
  ln(660, 246, 630, 280, th: 1.2pt)
  ln(630, 280, 780, 310, th: 1.2pt)
  ln(744, 200, 776, 244, th: 1.0pt)
  ln(776, 244, 752, 288, th: 0.9pt)
  ln(650, 128, 900, 330, col: rgb("#9a9a9a"), th: 0.7pt, dash: (3pt, 2.5pt))
  ln(620, 165, 645, 340, col: rgb("#9a9a9a"), th: 0.7pt, dash: (3pt, 2.5pt))
  ln(800, 300, 900, 330, th: 1.0pt)
  ln(806, 290, 846, 320, th: 1.0pt)
  ln(820, 282, 860, 312, th: 1.0pt)
  draw.rect(P(760, 268), P(816, 304), fill: none, stroke: (paint: ink, thickness: 1.0pt))
  // 东北与东侧遗迹
  ln(704, 84, 720, 80, th: 0.8pt)
  ln(728, 98, 760, 92, th: 0.8pt)
  ln(760, 92, 766, 106, th: 0.8pt)
  ln(820, 136, 850, 132, th: 0.8pt)
  ln(850, 132, 856, 146, th: 0.8pt)
  ln(846, 148, 880, 160, th: 0.8pt)
  ln(836, 124, 900, 326, col: rgb("#9a9a9a"), th: 0.7pt, dash: (3pt, 2.5pt))
  // 东南小方块/海量小遗迹
  for (x, y) in ((878, 290), (890, 300), (900, 306), (872, 300), (860, 306), (880, 316), (868, 292)) {
    ln(x, y, x + 8, y + 4, th: 0.9pt)
  }
  ln(866, 262, 900, 274, th: 0.9pt)
  ln(880, 270, 890, 286, th: 0.9pt)
  // ---- 字母标注 ----
  draw.content(P(636, 79), text(size: 7.6pt, style: "italic")[G], anchor: "center")
  draw.content(P(700, 90), text(size: 7.6pt, style: "italic")[F], anchor: "center")
  draw.content(P(588, 108), text(size: 7.6pt, style: "italic")[K], anchor: "center")
  draw.content(P(698, 155), text(size: 7.6pt, style: "italic")[C], anchor: "center")
  draw.content(P(748, 206), text(size: 7.6pt, style: "italic")[D], anchor: "center")
  draw.content(P(814, 100), text(size: 7.6pt, style: "italic")[H], anchor: "center")
  draw.content(P(818, 306), text(size: 7.6pt, style: "italic")[E], anchor: "center")
  draw.content(P(860, 286), text(size: 7.6pt, style: "italic")[I], anchor: "center")
  draw.content(P(886, 104), text(size: 7.6pt, style: "italic")[J], anchor: "center")
  // ---- 指北针与比例尺 ----
  draw.line(close: true, P(562, 268), P(570, 296), P(562, 288), fill: black, stroke: none)
  draw.line(close: true, P(562, 268), P(554, 296), P(562, 288), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(545, 330), P(640, 338), fill: black, stroke: none)
  draw.content(P(545, 320), text(size: 7.6pt)[0], anchor: "center")
  draw.content(P(632, 320), text(size: 7.6pt)[100 m], anchor: "center")
})
