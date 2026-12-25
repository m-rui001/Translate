// =====================================================================
// 图 7.6 —— 原始埃兰数字符号与进位制示意
// 原图：figures/fig_7.6.jpg（1041×330）
// 左框列出苏萨原始埃兰文献中的数字符号编号；右侧各行为不同进位制中
// 由大到小的数字符号与换算关系（箭头自右向左）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 330
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let pale = rgb("#f4f4f4")

// 实心圆（单位 1、10、60 等）
#let disc(x, y, r) = draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
// D 形符号：左直右弧
#let dshape(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
  draw.rect(P(x - r, y - r), P(x - 0.15 * r, y + r), fill: white, stroke: none)
  draw.line(P(x - 0.15 * r, y - r), P(x - 0.15 * r, y + r), stroke: (paint: ink, thickness: 0.6pt))
}
// 透镜形（60）
#let lens(x, y, w, h) = {
  draw.line(P(x - w / 2, y), P(x, y - h / 2), P(x + w / 2, y), P(x, y + h / 2), close: true, stroke: (paint: ink, thickness: 0.7pt), fill: white)
  draw.line(P(x - 0.12 * w, y - h / 2), P(x - 0.12 * w, y + h / 2), stroke: (paint: ink, thickness: 0.9pt))
}
// 半透镜（1/2）
#let halflens(x, y, w, h) = {
  draw.line(P(x - w / 2, y), P(x, y - h / 4), P(x + w / 2, y), P(x, y + h / 4), close: true, stroke: (paint: ink, thickness: 0.6pt), fill: ink)
}
// 杯形（1）
#let cup(x, y, w, h) = {
  draw.line(P(x - w / 2, y - h / 2), P(x - w / 2, y + h / 2), P(x + w / 2, y + h / 2), P(x + w / 2, y - h / 2), stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(x - w / 6, y + h / 4), radius: 1.8 * u, fill: ink, stroke: none)
}
// 线形数字符号：三横/竖线等
#let strokes(x, y, n, vertical: true, len: 9) = {
  for i in range(n) {
    let off = (i - (n - 1) / 2) * 3
    if vertical { draw.line(P(x + off, y - len / 2), P(x + off, y + len / 2), stroke: (paint: ink, thickness: 0.65pt)) }
    else { draw.line(P(x - len / 2, y + off), P(x + len / 2, y + off), stroke: (paint: ink, thickness: 0.65pt)) }
  }
}
// 左向换算箭头与数字
#let conv(x1, x2, y, lab) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: ink, thickness: 0.55pt))
  draw.line(P(x2, y), P(x2 + 5, y - 2.2), stroke: (paint: ink, thickness: 0.55pt))
  draw.line(P(x2, y), P(x2 + 5, y + 2.2), stroke: (paint: ink, thickness: 0.55pt))
  if lab != "" { draw.content(P((x1 + x2) / 2, y - 6), text(size: 5.8pt)[#lab], anchor: "center") }
}
// 带虚线框的符号（B# / C#）
#let dashbox(x, y, w: 32, h: 26) = draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), stroke: (paint: ink, thickness: 0.5pt, dash: (2.5pt, 2pt)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧数字符号表 =================
  draw.rect(P(14, 8), P(214, 322), stroke: (paint: ink, thickness: 0.7pt))
  let labs = (
    (1, "1N1"), (8, "1N8a"), (14, "1N14"), (23, "1N23"), (24, "1N24"),
    (30, "1N30c"), (30, "1N30d"), (34, "1N34"), (39, "1N39b"),
  )
  let left = (("1N1", 1), ("1N8a", 1), ("1N14", 14), ("1N23", 23), ("1N24", 24), ("1N30c", 30), ("1N30d", 30), ("1N34", 34), ("1N39b", 39))
  let right = (("1N39c", 39), ("1N45", 45), ("1N46", 46), ("1N48", 48), ("1N51", 51), ("1N51g", 51), ("1N54", 54), ("1N54g", 54))
  let names = ("1N1", "1N8a", "1N14", "1N23", "1N24", "1N30c", "1N30d", "1N34", "1N39b", "1N39c", "1N45", "1N46", "1N48", "1N51", "1N51g", "1N54", "1N54g")
  let coords = (
    (55, 22), (118, 20), (55, 66), (118, 66), (55, 112), (118, 112), (55, 156), (118, 156), (55, 202),
    (55, 248), (118, 248), (55, 292), (118, 292), (55, 322), (118, 322), (0, 0), (0, 0),
  )
  // 逐格绘制符号与编号
  let cell(i, name, x, y) = {
    draw.rect(P(x - 30, y - 21), P(x + 30, y + 21), stroke: (paint: pale, thickness: 0.4pt))
    draw.content(P(x, y - 15), text(size: 5.4pt)[#name], anchor: "center")
  }
  for i in range(0, 9) {
    let (x, y) = coords.at(i)
    cell(i, names.at(i), x, y)
  }
  // 第一列符号（近似形态）
  disc(55, 32, 9)                      // 1N1 圆形
  draw.circle(P(55, 75), radius: 8 * u, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(55, 67), P(55, 83), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(47, 75), P(63, 75), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(47, 121), P(47, 140), P(63, 140), P(63, 121), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(55, 140), P(55, 160), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(48, 167), P(48, 192), P(63, 192), P(63, 167), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(55, 178), P(55, 202), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(43, 248), P(43, 268), P(67, 268), P(67, 248), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(55, 268), P(55, 290), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(43, 298), P(43, 318), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(67, 298), P(67, 318), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(55, 298), P(55, 318), stroke: (paint: ink, thickness: 0.7pt))
  // 第二列符号
  disc(118, 32, 9)
  draw.line(P(105, 25), P(131, 25), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(105, 38), P(131, 38), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(107, 77), P(107, 100), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(118, 77), P(118, 100), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(129, 77), P(129, 100), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(108, 121), P(118, 132), P(128, 121), P(128, 148), P(108, 148), close: true, stroke: (paint: ink, thickness: 0.7pt))
  disc(118, 162, 8)
  draw.line(P(118, 170), P(118, 188), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(118, 248), P(118, 268), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(108, 268), P(128, 268), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(118, 292), P(118, 312), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(108, 312), P(128, 312), stroke: (paint: ink, thickness: 0.7pt))

  // ================= 右侧进位制 =================
  // --- 六十进制 S ---
  draw.content(P(250, 12), text(size: 7.2pt)[六十进制 系统 S], anchor: "west")
  disc(272, 43, 9); draw.content(P(272, 64), text(size: 6.6pt)["3,600"], anchor: "center")
  dshape(332, 43, 9); draw.content(P(332, 64), text(size: 6.6pt)["600"], anchor: "center")
  lens(402, 43, 26, 24); draw.content(P(402, 64), text(size: 6.6pt)["60"], anchor: "center")
  disc(462, 43, 8); draw.content(P(462, 64), text(size: 6.6pt)["10"], anchor: "center")
  cup(509, 43, 16, 14); draw.content(P(509, 64), text(size: 6.6pt)["1"], anchor: "center")
  halflens(548, 43, 14, 8); draw.content(P(548, 64), text(size: 6.6pt)["1/2"], anchor: "center")
  conv(300, 315, 43, "6"); conv(362, 380, 43, "10"); conv(428, 446, 43, "6"); conv(482, 495, 43, "10"); conv(526, 538, 43, "2")

  // --- 十进制 D ---
  draw.content(P(250, 96), text(size: 7.2pt)[十进制 系统 D], anchor: "west")
  // 10000: 三条横线 + 圆
  strokes(56, 160, 3, vertical: false, len: 20); disc(56, 160, 8)
  draw.content(P(260, 174), text(size: 6.6pt)["10,000"], anchor: "center")
  // 1000: 上下两个透镜
  strokes(280, 130, 3, vertical: false, len: 18)
  lens(280, 150, 22, 18); draw.content(P(280, 152), text(size: 5.2pt)[或], anchor: "center"); lens(280, 172, 22, 18)
  draw.content(P(280, 198), text(size: 6.6pt)["1,000"], anchor: "center")
  // 100、10、1
  cup(318, 160, 18, 14); draw.content(P(318, 183), text(size: 6.6pt)["100"], anchor: "center")
  disc(360, 160, 8); draw.content(P(360, 183), text(size: 6.6pt)["10"], anchor: "center")
  cup(398, 160, 16, 14); draw.content(P(398, 183), text(size: 6.6pt)["1"], anchor: "center")
  conv(306, 332, 160, "10"); conv(344, 366, 160, "10"); conv(378, 390, 160, "10")

  // --- 二进制（双六十进制） B ---
  draw.content(P(250, 224), text(size: 7.2pt)[混合六十进制 系统 B], anchor: "west")
  // 1200
  draw.circle(P(272, 270), radius: 8 * u, fill: ink, stroke: none)
  draw.line(P(260, 270), P(284, 270), stroke: (paint: white, thickness: 1.2pt))
  draw.content(P(272, 291), text(size: 6.6pt)["1,200"], anchor: "center")
  // 120
  disc(310, 270, 8); strokes(310, 282, 2, vertical: false, len: 16)
  draw.content(P(310, 291), text(size: 6.6pt)["120"], anchor: "center")
  lens(356, 270, 24, 20); draw.content(P(356, 291), text(size: 6.6pt)["60"], anchor: "center")
  disc(404, 270, 8); draw.content(P(404, 291), text(size: 6.6pt)["10"], anchor: "center")
  cup(448, 270, 16, 14); draw.content(P(448, 291), text(size: 6.6pt)["1"], anchor: "center")
  conv(294, 300, 270, "10"); conv(328, 340, 270, "2"); conv(378, 390, 270, "6"); conv(422, 436, 270, "10")

  // --- 带框 B# ---
  draw.content(P(250, 320), text(size: 7.2pt)[Bisexagesimal System B\#], anchor: "west")
  dashbox(268, 365, w: 28, h: 24); disc(268, 365, 7); draw.content(P(268, 388), text(size: 6.2pt)["1,200"], anchor: "center")
  dashbox(306, 365, w: 28, h: 24); disc(306, 365, 7); strokes(306, 377, 2, vertical: false, len: 14); draw.content(P(306, 388), text(size: 6.2pt)["120"], anchor: "center")
  dashbox(352, 365, w: 30, h: 24); lens(352, 365, 22, 18); draw.content(P(352, 388), text(size: 6.2pt)["60"], anchor: "center")
  dashbox(402, 365, w: 28, h: 24); disc(402, 365, 7); draw.content(P(402, 388), text(size: 6.2pt)["10"], anchor: "center")
  dashbox(448, 365, w: 28, h: 24); cup(448, 365, 14, 12); draw.content(P(448, 388), text(size: 6.2pt)["1"], anchor: "center")
  conv(288, 292, 365, "10"); conv(326, 336, 365, "2"); conv(372, 386, 365, "6"); conv(420, 436, 365, "10")

  // ================= 容量制 C / C# / C"（右半部） =================
  // --- Capacity System C ---
  draw.content(P(490, 80), text(size: 7.2pt)[容量 系统 C], anchor: "west")
  cup(516, 120, 16, 14)
  lens(570, 120, 22, 18)
  disc(622, 120, 9)
  disc(662, 120, 8)
  cup(700, 120, 14, 12)
  draw.line(P(738, 122), P(754, 118), stroke: (paint: ink, thickness: 0.7pt)); strokes(744, 127, 2, vertical: false, len: 12)
  disc(778, 116, 4); disc(778, 128, 4)
  // 梅花形（7 圆）
  for ang in range(0, 6) {
    let a = ang * 60deg
    disc(824 + 8 * calc.cos(a), 120 + 8 * calc.sin(a), 3.8)
  }
  disc(824, 120, 3.8)
  disc(866, 120, 3); draw.line(P(858, 112), P(874, 128), stroke: (paint: ink, thickness: 0.8pt)); draw.line(P(858, 128), P(874, 112), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(910, 120), P(928, 112), P(936, 124), P(918, 132), close: true, stroke: (paint: ink, thickness: 0.7pt))
  conv(546, 558, 120, "10"); conv(592, 604, 120, "3"); conv(640, 646, 120, "10"); conv(678, 686, 120, "6"); conv(714, 724, 120, "5"); conv(762, 770, 120, "2"); conv(796, 810, 120, "3"); conv(842, 850, 120, "2"); conv(880, 896, 120, "2")

  // --- Capacity System C# 带框 ---
  draw.content(P(490, 245), text(size: 7.2pt)[Capacity System C\#], anchor: "west")
  dashbox(512, 292); cup(512, 292, 14, 12)
  dashbox(565, 292); disc(565, 292, 8)
  dashbox(612, 292); disc(612, 292, 7)
  dashbox(652, 292); cup(652, 292, 12, 10)
  dashbox(696, 292); draw.line(P(682, 294), P(710, 294), stroke: (paint: ink, thickness: 1.2pt))
  dashbox(738, 292); disc(738, 284, 3.5); disc(738, 300, 3.5)
  dashbox(786, 292); for ang in range(0, 6) { let a = ang * 60deg; disc(786 + 7 * calc.cos(a), 292 + 7 * calc.sin(a), 3.2) }; disc(786, 292, 3.2)
  dashbox(840, 292); disc(840, 292, 3); draw.line(P(832, 284), P(848, 300), stroke: (paint: ink, thickness: 0.8pt))
  conv(538, 550, 292, "3"); conv(590, 598, 292, "10"); conv(636, 644, 292, "6"); conv(674, 682, 292, "5"); conv(718, 726, 292, "2"); conv(760, 772, 292, "3"); conv(812, 824, 292, "2")

  // --- Capacity System C″（斜线符号） ---
  draw.content(P(490, 390), text(size: 7.2pt)[容量 系统 C″], anchor: "west")
  disc(562, 410, 3.5); for i in range(3) { draw.line(P(556 + i * 5, 420), P(562 + i * 5, 402), stroke: (paint: ink, thickness: 0.6pt)) }
  draw.line(P(604, 410), P(618, 402), P(624, 410), P(610, 418), close: true, stroke: (paint: ink, thickness: 0.6pt)); for i in range(3) { draw.line(P(602 + i * 4, 420), P(608 + i * 4, 402), stroke: (paint: ink, thickness: 0.5pt)) }
  draw.line(P(654, 408), P(666, 404), stroke: (paint: ink, thickness: 1pt)); for i in range(3) { draw.line(P(650 + i * 4, 420), P(656 + i * 4, 402), stroke: (paint: ink, thickness: 0.5pt)) }
  disc(700, 402, 3); disc(700, 414, 3); for i in range(3) { draw.line(P(696 + i * 4, 424), P(702 + i * 4, 406), stroke: (paint: ink, thickness: 0.5pt)) }
  for ang in range(0, 6) { let a = ang * 60deg; disc(752 + 7 * calc.cos(a), 410 + 7 * calc.sin(a), 3.2) }; disc(752, 410, 3.2)
  disc(800, 410, 3); for i in range(3) { draw.line(P(796 + i * 4, 420), P(802 + i * 4, 402), stroke: (paint: ink, thickness: 0.6pt)) }
  conv(586, 594, 410, "6"); conv(640, 648, 410, "5"); conv(682, 690, 410, "2"); conv(724, 736, 410, "3"); conv(772, 782, 410, "2")
})