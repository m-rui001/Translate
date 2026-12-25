// =====================================================================
// 图 9.16 —— 乌尔第三王朝王室铭文中的符号组合（Ur / E'edin / Nippur / Uruk）
// 原图：figures/fig_9.19.jpg 对应 9.16：figures/fig_9.16.jpg（780×382）
// 中央为复合符号（ligature）主图，四角为 Ur、Nippur、Uruk 变体与
// E'edin 图形文字，箭头指示组合来源，底部 1 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 780
#let H = 382
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.9pt)
#let lw = (paint: ink, thickness: 1.8pt)

#let cap(x, y, a, b: "", sz: 7.2pt) = {
  draw.content(P(x, y), text(size: sz)[#a], anchor: "center")
  if b != "" { draw.content(P(x, y + 14), text(size: 6.4pt)[#b], anchor: "center") }
}
#let arrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.2pt))
  let ang = calc.atan2(-(y2 - y1), x2 - x1)
  draw.line(P(x2, y2), P(x2 + 10 * calc.cos(ang + 150deg), y2 - 10 * calc.sin(ang + 150deg)), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(x2, y2), P(x2 + 10 * calc.cos(ang - 150deg), y2 - 10 * calc.sin(ang - 150deg)), stroke: (paint: ink, thickness: 1.2pt))
}
// 三角框内符号（Ur）
#let ur_sign(cx, cy) = {
  draw.line(P(cx, cy - 40), P(cx - 22, cy + 30), P(cx + 22, cy + 30), close: true, stroke: thin)
  draw.line(P(cx - 12, cy + 16), P(cx + 12, cy + 16), stroke: thin)
  draw.line(P(cx - 4, cy - 8), P(cx + 4, cy - 8), stroke: thin)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 中央主图 =================
  // 三角 + 竖线组合
  draw.line(P(300, 100), P(258, 150), P(346, 146), close: true, stroke: lw)
  draw.line(P(280, 160), P(330, 156), stroke: thin)
  // 中央高竖笔（大楔）
  draw.line(P(410, 60), P(470, 70), P(500, 100), P(506, 190), P(476, 224), P(420, 220), P(404, 180), P(400, 100), close: true, stroke: lw)
  draw.line(P(424, 84), P(462, 96), P(474, 150), P(456, 190), stroke: thin)
  // 左侧小杯/网格
  draw.line(P(320, 220), P(360, 210), P(390, 226), P(376, 258), P(336, 258), close: true, stroke: lw)
  for i in range(2) { for j in range(2) { draw.rect(P(332 + i * 18, 226 + j * 14), P(346 + i * 18, 238 + j * 14), stroke: thin) } }
  // 上方 T 形/鸟形
  draw.line(P(388, 38), P(430, 34), P(450, 44), P(438, 56), P(398, 54), close: true, stroke: lw)
  draw.line(P(420, 56), P(420, 86), stroke: thin)
  // 右侧四竖格
  draw.line(P(510, 62), P(570, 58), P(582, 80), stroke: lw)
  for i in range(4) { draw.rect(P(514 + i * 14, 66), P(526 + i * 14, 94), stroke: thin) }
  // 右侧波浪/山形
  draw.line(P(516, 116), P(556, 108), P(596, 120), P(604, 142), P(580, 150), P(544, 144), P(520, 148), close: true, stroke: lw)
  draw.line(P(534, 118), P(552, 128), P(570, 114), stroke: thin)
  // 右中长条
  draw.line(P(520, 164), P(590, 156), P(614, 170), P(606, 194), P(552, 196), P(520, 188), close: true, stroke: lw)
  // 右下菱形交叉
  draw.line(P(500, 232), P(536, 210), P(572, 232), P(536, 254), close: true, stroke: lw)
  draw.line(P(506, 226), P(566, 248), stroke: thin); draw.line(P(506, 248), P(566, 226), stroke: thin)
  // 底部爪形/折线
  draw.line(P(410, 264), P(426, 244), P(448, 252), P(454, 276), P(472, 286), P(470, 312), P(440, 318), stroke: lw)
  draw.line(P(430, 290), P(462, 296), stroke: thin)
  // 左中部三角/竖条
  draw.line(P(252, 120), P(232, 170), P(272, 166), close: true, stroke: lw)
  draw.line(P(240, 150), P(260, 146), stroke: thin)
  draw.line(P(246, 176), P(242, 226), stroke: lw)
  draw.line(P(258, 173), P(254, 224), stroke: lw)
  // 主图左侧虚线小符号
  draw.line(P(214, 128), P(228, 140), P(222, 158), stroke: (paint: ink, thickness: 1.2pt, dash: (4pt, 3pt)))

  // ================= 四角变体与标注 =================
  // 左上：Ur
  ur_sign(130, 76)
  draw.line(P(140, 40), P(150, 52), P(136, 60), P(148, 68), stroke: (paint: ink, thickness: 1.1pt))
  arrow(168, 92, 236, 118)
  cap(126, 128, "乌尔", sz: 7.6pt)
  draw.content(P(100, 150), text(size: 6.4pt)[(ligature 的 URI3 + AB)], anchor: "center")

  // 左下：E'edin
  let st = 7
  for i in range(7) { for j in range(5) { st = calc.rem(st * 1103515245 + 12345, 2147483648); let fx = calc.rem(st, 100) / 100; draw.line(P(40 + i * 15, 282 + j * 12 + fx * 8), P(52 + i * 15, 282 + j * 12 + fx * 8), stroke: thin) } }
  draw.line(P(40, 300), P(120, 300), stroke: thin)
  arrow(160, 292, 232, 268)
  cap(90, 358, "E'edin", sz: 7.6pt)

  // 右上：Nippur
  draw.rect(P(598, 20), P(672, 74), stroke: lw)
  for j in range(3) { for i in range(3) { draw.rect(P(606 + i * 18, 26 + j * 14), P(620 + i * 18, 36 + j * 14), stroke: thin) } }
  draw.line(P(606, 58), P(660, 58), stroke: thin); draw.line(P(606, 66), P(660, 66), stroke: thin)
  arrow(540, 96, 596, 80)
  cap(634, 92, "Nippur", sz: 7.6pt)
  draw.content(P(634, 108), text(size: 6.4pt)[(底 half 的 KiDa?)], anchor: "center")

  // 右下：Uruk
  draw.line(P(686, 230), P(696, 204), P(720, 200), P(736, 226), P(734, 290), P(704, 292), close: true, stroke: lw)
  draw.line(P(700, 214), P(724, 210), stroke: thin); draw.line(P(700, 278), P(724, 276), stroke: thin)
  arrow(694, 292, 620, 312)
  cap(710, 314, "乌鲁克", sz: 7.6pt)
  draw.content(P(710, 330), text(size: 6.4pt)[(下 part 的 upside down UNUG?)], anchor: "center")

  // 比例尺 1 cm
  draw.line(P(330, 360), P(430, 360), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(330, 352), P(330, 368), stroke: thin); draw.line(P(430, 352), P(430, 368), stroke: thin)
  draw.content(P(380, 372), text(size: 8.0pt)[1cm], anchor: "center")
})