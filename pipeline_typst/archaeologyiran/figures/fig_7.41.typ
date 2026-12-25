// =====================================================================
// 图 7.41 —— 小件器物与印痕（1–11）
// 原图：figures/fig_7.41.jpg（1124×751）
// 说明：1 绿色釉陶双卷纹饰板；2 刻线浅黄石片；3 带穿孔灰绿石/陶块；
//       4 刻网格土黄块；5 四孔深色石片；6 三孔深褐块；7 三角形土黄块；
//       8 两件橘红/土黄碎块；9 柱形印章（左）与长条印痕（右，三角与
//       折线纹）；10 带一排乳突的小土块；11 包裹三枚石子的泥团。
//       各件下附 5 段式比例尺（无数字标注）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1124
#let H = 751
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let ln = (paint: rgb("#2e2a22"), thickness: 0.6pt)

#let no(x, y, s) = draw.content(P(x, y), text(size: 11pt)[#s], anchor: "center")
// 5 段式比例尺（黑线 + 6 刻度）
#let sbar(x0, x1, y, n: 5) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 1.2pt))
  for k in range(n + 1) {
    let xx = x0 + (x1 - x0) * k / n
    draw.line(P(xx, y - 7), P(xx, y + 2), stroke: (paint: ink, thickness: 1pt))
  }
}
// 表面斑驳
#let mottle(x0, y0, x1, y1, n: 40, col: rgb("#8a8068")) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.37)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy),
      radius: (1 + 1.6 * calc.fract(i * 0.41)) * u, fill: col, stroke: none)
  }
}
// 带孔（黑圆孔 + 亮边）
#let hole(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#2a261e"), stroke: rgb("#4a4436"))
  draw.line(P(cx - r * 0.5, cy - r * 0.3), P(cx - r * 0.1, cy - r * 0.6), stroke: (paint: rgb("#8a8474"), thickness: 1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1：绿色釉陶饰板（双卷纹） =================
  let s1 = ((14, 40), (34, 22), (78, 16), (104, 28), (108, 66), (100, 100), (78, 112),
    (36, 110), (14, 94), (8, 66))
  draw.line(..s1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a8b06a"), stroke: rgb("#5a6034"))
  // 高光（浅黄绿）
  draw.line(P(26, 42), P(44, 30), P(80, 24), P(96, 34), P(86, 52), P(50, 54), P(28, 60), close: true,
    fill: rgb("#c8cc8e"), stroke: none)
  // 双卷纹（两条 S 形刻槽，深绿）
  draw.hobby(P(34, 74), P(44, 50), P(66, 48), P(76, 66), P(68, 88), P(46, 92), P(34, 74),
    stroke: (paint: rgb("#5a6a34"), thickness: 4pt))
  draw.hobby(P(54, 78), P(60, 62), P(74, 62), P(80, 78), P(72, 92), stroke: (paint: rgb("#6a7a3c"), thickness: 2.4pt))
  draw.hobby(P(86, 50), P(94, 74), P(88, 98), stroke: (paint: rgb("#5a6a34"), thickness: 3pt))
  mottle(18, 28, 102, 106, n: 20, col: rgb("#909a58"))
  sbar(16, 86, 128)
  no(116, 128, "1")

  // ================= 2：刻线浅黄石片 =================
  let s2 = ((126, 70), (146, 40), (188, 26), (230, 24), (252, 40), (250, 66), (226, 88),
    (190, 104), (150, 104), (130, 92))
  draw.line(..s2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d6b882"), stroke: (paint: rgb("#5a4826"), thickness: 0.6pt))
  draw.line(P(146, 52), P(186, 36), P(228, 34), P(240, 46), P(214, 64), P(174, 62), P(146, 68), close: true,
    fill: rgb("#ecd49e"), stroke: none)
  // 刻线：上部斜条带 + 下部平行曲线
  for k in range(4) { draw.line(P(148 + k * 8, 48 + k * 4), P(210 + k * 6, 40 + k * 4), stroke: (paint: rgb("#7a6438"), thickness: 2.4pt)) }
  for k in range(4) { draw.hobby(P(140, 76 + k * 7), P(178, 68 + k * 7), P(224, 74 + k * 7), stroke: (paint: rgb("#7a6438"), thickness: 1.6pt)) }
  mottle(130, 30, 248, 100, n: 26, col: rgb("#b89c62"))
  sbar(132, 212, 128)
  no(232, 128, "2")

  // ================= 3：带穿孔灰绿块 =================
  let s3 = ((262, 76), (284, 42), (326, 22), (374, 26), (404, 52), (418, 88), (408, 120),
    (378, 140), (332, 146), (290, 136), (266, 108))
  draw.line(..s3.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c2bca0"), stroke: (paint: rgb("#5a5440"), thickness: 0.6pt))
  draw.line(P(288, 50), P(326, 32), P(370, 36), P(394, 58), P(364, 76), P(316, 70), P(286, 82), close: true,
    fill: rgb("#dcd6b8"), stroke: none)
  // 孔（右侧）
  hole(378, 96, 12)
  // 模糊刻线
  for k in range(3) { draw.hobby(P(300, 96 + k * 10), P(330, 90 + k * 10), P(356, 100 + k * 10), stroke: (paint: rgb("#8a8468"), thickness: 1.4pt)) }
  draw.hobby(P(320, 112), P(344, 120), P(366, 116), stroke: (paint: rgb("#8a8468"), thickness: 1.4pt))
  mottle(270, 28, 410, 142, n: 40, col: rgb("#a09a7c"))
  sbar(328, 402, 164)
  no(360, 172, "3")

  // ================= 4：刻网格土黄块 =================
  let s4 = ((426, 60), (450, 30), (492, 26), (522, 46), (536, 88), (530, 128), (506, 150),
    (470, 142), (440, 118), (424, 88))
  draw.line(..s4.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d2bc90"), stroke: (paint: rgb("#5a4a2c"), thickness: 0.6pt))
  draw.line(P(450, 46), P(488, 34), P(516, 52), P(520, 88), P(490, 102), P(452, 92), close: true,
    fill: rgb("#e8d6ac"), stroke: none)
  // 网格刻纹（斜交）
  for k in range(5) {
    draw.line(P(452 + k * 12, 46 + k * 2), P(462 + k * 12, 104 + k * 2), stroke: (paint: rgb("#7a6034"), thickness: 2pt))
    draw.line(P(450 + k * 12, 92 - k * 2), P(498 + k * 8, 62 + k * 4), stroke: (paint: rgb("#7a6034"), thickness: 1.6pt))
  }
  hole(508, 132, 8)
  mottle(432, 34, 528, 142, n: 26, col: rgb("#b09660"))
  sbar(468, 536, 172)
  no(536, 158, "4")

  // ================= 5：四孔深色石片 =================
  let s5 = ((16, 182), (40, 164), (80, 158), (112, 172), (126, 196), (120, 222), (96, 238),
    (54, 240), (24, 226), (10, 206))
  draw.line(..s5.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8a8a7c"), stroke: (paint: rgb("#3a3a30"), thickness: 0.6pt))
  draw.line(P(30, 180), P(76, 166), P(106, 178), P(110, 198), P(74, 208), P(32, 202), close: true,
    fill: rgb("#b0b0a0"), stroke: none)
  // 四孔
  hole(52, 194, 9); hole(74, 186, 8); hole(94, 202, 9); hole(70, 212, 8)
  mottle(20, 166, 116, 232, n: 30, col: rgb("#6a6a5c"))
  sbar(134, 206, 246)
  no(90, 266, "5")

  // ================= 6：三孔深褐块 =================
  let s6 = ((142, 188), (160, 172), (204, 164), (236, 180), (246, 212), (240, 242), (212, 262),
    (174, 258), (152, 236), (138, 212))
  draw.line(..s6.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#7a7060"), stroke: (paint: rgb("#3a3026"), thickness: 0.6pt))
  draw.line(P(156, 190), P(196, 174), P(230, 190), P(236, 216), P(206, 228), P(166, 220), close: true,
    fill: rgb("#9a9080"), stroke: none)
  hole(188, 230, 9); hole(208, 238, 8); hole(222, 218, 9)
  mottle(146, 170, 240, 256, n: 26, col: rgb("#5e5444"))
  no(210, 284, "6")

  // ================= 7：三角形土黄块 =================
  let s7 = ((640, 60), (668, 26), (700, 24), (726, 44), (740, 86), (726, 116), (684, 124),
    (650, 106), (632, 82))
  draw.line(..s7.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#ccb488"), stroke: (paint: rgb("#5a4a2c"), thickness: 0.6pt))
  draw.line(P(660, 56), P(676, 34), P(702, 34), P(720, 54), P(704, 72), P(676, 78), P(656, 70), close: true,
    fill: rgb("#e6d2a8"), stroke: none)
  // 裂缝/凹槽
  draw.line(P(684, 26), P(690, 70), P(678, 120), stroke: (paint: rgb("#6a5430"), thickness: 2.6pt))
  draw.line(P(700, 60), P(724, 80), stroke: (paint: rgb("#6a5430"), thickness: 2pt))
  mottle(640, 30, 736, 120, n: 26, col: rgb("#aa8e5c"))
  sbar(690, 758, 136)
  no(752, 140, "7")

  // ================= 8：两件橘红/土黄碎块 =================
  // 上块
  let s8a = ((648, 206), (672, 182), (708, 170), (742, 184), (754, 216), (740, 250), (706, 266),
    (668, 258), (644, 234))
  draw.line(..s8a.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#d08a50"), stroke: (paint: rgb("#6a3e1c"), thickness: 0.6pt))
  draw.line(P(668, 202), P(700, 180), P(736, 194), P(744, 222), P(716, 236), P(680, 228), close: true,
    fill: rgb("#e6a86a"), stroke: none)
  // 灰斑
  draw.line(P(650, 210), P(674, 196), P(696, 208), P(680, 232), P(654, 230), close: true,
    fill: rgb("#8a8272"), stroke: none)
  // 下块
  let s8b = ((644, 286), (668, 268), (706, 264), (738, 278), (754, 308), (744, 342), (712, 358),
    (672, 354), (646, 330))
  draw.line(..s8b.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#cc8a52"), stroke: (paint: rgb("#6a3e1c"), thickness: 0.6pt))
  draw.line(P(664, 284), P(702, 272), P(734, 288), P(738, 316), P(704, 330), P(672, 322), close: true,
    fill: rgb("#e4ac74"), stroke: none)
  draw.line(P(688, 268), P(700, 312), P(690, 352), stroke: (paint: rgb("#6a3e1c"), thickness: 2.2pt))
  mottle(650, 176, 750, 350, n: 40, col: rgb("#a86a38"))
  sbar(680, 750, 374)
  no(760, 376, "8")

  // ================= 9：柱形印章 + 印痕 =================
  // 柱形印章（左，灰白）
  draw.line(P(300, 176), P(318, 170), P(334, 176), P(338, 200), P(336, 252), P(322, 264),
    P(304, 258), P(296, 230), P(296, 196), close: true, fill: rgb("#d2d2cc"), stroke: (paint: rgb("#5a5a52"), thickness: 0.6pt))
  for k in range(4) {
    draw.line(P(302 + k * 6, 196), P(316 + k * 6, 190), P(330 + k * 6, 198), stroke: (paint: rgb("#6a6a62"), thickness: 1.6pt))
    draw.line(P(300 + k * 6, 222 + k * 6), P(332 + k * 6, 214 + k * 6), stroke: (paint: rgb("#6a6a62"), thickness: 1.6pt))
  }
  // 印痕（右，灰底浅色纹）
  draw.rect(P(350, 150), P(560, 240), fill: rgb("#c8c8c2"), stroke: (paint: rgb("#6a6a62"), thickness: 1.6pt))
  // 上带：连续三角（人字）
  for k in range(8) {
    let x = 358 + k * 24
    draw.line(P(x, 192), P(x + 12, 162), P(x + 24, 192), stroke: (paint: rgb("#e2e2dc"), thickness: 2.6pt))
    draw.line(P(x + 6, 186), P(x + 12, 172), P(x + 18, 186), stroke: (paint: rgb("#e2e2dc"), thickness: 1.6pt))
  }
  draw.line(P(354, 198), P(556, 198), stroke: (paint: rgb("#e2e2dc"), thickness: 2pt))
  // 下带：交错三角/折线 + 螺旋
  for k in range(6) {
    let x = 364 + k * 32
    draw.line(P(x, 228), P(x + 16, 206), P(x + 32, 228), stroke: (paint: rgb("#e2e2dc"), thickness: 2.4pt))
  }
  // 底部中央螺旋
  let sp = ()
  for k in range(36) { let a = k * 0.5; let r = 2 + k * 0.5; sp.push(P(454 + r * calc.cos(a), 222 + r * calc.sin(a) * 0.6)) }
  draw.line(..sp, stroke: (paint: rgb("#d8d8d2"), thickness: 1.8pt))
  // 右端竖纹
  for k in range(3) { draw.line(P(540 + k * 5, 160), P(540 + k * 5, 232), stroke: (paint: rgb("#e2e2dc"), thickness: 2pt)) }
  sbar(424, 494, 262)
  no(506, 272, "9")

  // ================= 10：带乳突的小土块 =================
  let s10 = ((126, 372), (150, 350), (196, 342), (240, 350), (264, 372), (258, 408), (232, 436),
    (192, 450), (148, 444), (124, 416))
  draw.line(..s10.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c8b488"), stroke: (paint: rgb("#5a4a2c"), thickness: 0.6pt))
  draw.line(P(150, 366), P(190, 352), P(232, 360), P(248, 380), P(220, 396), P(180, 394), P(150, 388), close: true,
    fill: rgb("#e2d2a8"), stroke: none)
  // 一排乳突出（4 个）
  for k in range(4) {
    let x = 176 + k * 20
    draw.circle(P(x, 386), radius: 11 * u, fill: rgb("#e6d8b4"), stroke: (paint: rgb("#8a7850"), thickness: 1.4pt))
    draw.circle(P(x - 2, 382), radius: 4 * u, fill: rgb("#f4ecd4"), stroke: none)
  }
  mottle(134, 350, 256, 442, n: 30, col: rgb("#a89260"))
  sbar(262, 342, 466)
  no(176, 492, "10")

  // ================= 11：泥团包裹三枚石子 =================
  let s11 = ((282, 386), (294, 350), (326, 334), (362, 330), (404, 342), (432, 372), (442, 410),
    (436, 448), (414, 478), (374, 494), (334, 492), (302, 470), (284, 432))
  draw.line(..s11.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b4a888"), stroke: (paint: rgb("#4e4630"), thickness: 0.6pt))
  draw.line(P(304, 360), P(330, 342), P(366, 340), P(398, 352), P(412, 378), P(382, 394), P(340, 386), P(308, 384), close: true,
    fill: rgb("#d0c4a0"), stroke: none)
  // 中央凹窝（暗）
  draw.line(P(332, 384), P(360, 366), P(396, 374), P(410, 408), P(396, 448), P(360, 462), P(332, 448), P(320, 416), close: true,
    fill: rgb("#6a603e"), stroke: (paint: rgb("#3e3622"), thickness: 0.6pt))
  // 三枚石子（左、上右、下）
  for (cx, cy, rx, ry, col) in ((354, 408, 20, 18, rgb("#b8b09a")), (382, 384, 17, 15, rgb("#c8c0a8")),
      (380, 436, 15, 17, rgb("#a8a088"))) {
    let pts = ()
    for k in range(12) { let a = k * 30deg; pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))) }
    draw.line(..pts, close: true, fill: col, stroke: (paint: rgb("#4e4630"), thickness: 0.6pt))
    draw.line(P(cx - rx * 0.4, cy - ry * 0.2), P(cx - rx * 0.1, cy - ry * 0.5), P(cx + rx * 0.2, cy - ry * 0.3),
      stroke: (paint: rgb("#e2dcc8"), thickness: 1.4pt))
  }
  mottle(290, 340, 438, 488, n: 40, col: rgb("#8a8064"))
  no(362, 516, "11")
})
