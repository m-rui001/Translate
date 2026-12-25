// =====================================================================
// 图 9.56 —— 竖穴墓平面及随葬品编号（1–62）
// 原图：figures/fig_9.56.jpg（770×608）
// 椭圆形墓坑，左上及左侧密集陶器/器物，右上为屈肢人骨，右中为
// 串珠/饰件，底部为四块土坯（墓底铺砖）。编号 1–62 对应器物。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 770
#let H = 608
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let fillgray = rgb("#d8d8d8")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 0.9pt)

// 圆形器物（带内圈）
#let vessel(x, y, r, inner: 0.55, col: fillgray) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: lw)
  if inner > 0 { draw.circle(P(x, y), radius: r * inner * u, fill: rgb("#fafafa"), stroke: thin) }
}
// 数字标签（白底小框避免压线）
#let num(x, y, s) = {
  draw.content(P(x, y), text(size: 6.6pt, weight: "bold")[#s], anchor: "center")
}
// 骨骼长骨
#let bone(x1, y1, x2, y2, w: 9) = {
  let dx = x2 - x1; let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len * w; let ny = dx / len * w
  draw.line(P(x1 + nx, y1 + ny), P(x2 + nx, y2 + ny), P(x2 - nx, y2 - ny), P(x1 - nx, y1 - ny), close: true, fill: rgb("#efefef"), stroke: lw)
  draw.circle(P(x1, y1), radius: 4 * u, fill: rgb("#efefef"), stroke: lw)
  draw.circle(P(x2, y2), radius: 4 * u, fill: rgb("#efefef"), stroke: lw)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 墓坑外轮廓（不规则椭圆）
  draw.line(P(120, 42), P(300, 14), P(520, 12), P(680, 48), P(742, 140), P(738, 260), P(700, 360), P(680, 420), P(640, 480), P(600, 520), P(560, 530), P(520, 525), P(480, 500), P(440, 500), P(360, 520), P(300, 510), P(240, 470), P(190, 430), P(130, 360), P(60, 280), P(18, 190), P(22, 120), P(60, 66), close: true, stroke: lw)

  // 底部四块土坯（田字排列）
  draw.rect(P(292, 500), P(432, 548), fill: rgb("#f2f2f2"), stroke: lw)
  draw.rect(P(440, 496), P(586, 544), fill: rgb("#f2f2f2"), stroke: lw)
  draw.rect(P(286, 552), P(428, 598), fill: rgb("#f2f2f2"), stroke: lw)
  draw.rect(P(436, 548), P(582, 596), fill: rgb("#f2f2f2"), stroke: lw)

  // ================= 左上器物群 =================
  vessel(230, 60, 42, inner: 0.62); num(230, 40, "2"); num(230, 76, "3")
  vessel(90, 125, 30, inner: 0); num(82, 106, "5")
  vessel(138, 130, 34, inner: 0.6); num(138, 120, "6"); num(150, 152, "7")
  // 小件 4, 9, 62
  draw.circle(P(258, 98), radius: 12 * u, stroke: lw); num(258, 98, "4")
  draw.line(P(70, 168), P(92, 180), P(102, 170), stroke: lw); num(64, 168, "9")
  vessel(305, 48, 18, inner: 0.5, col: rgb("#bdbdbd")); num(305, 30, "62")
  vessel(166, 208, 40, inner: 0.65); num(166, 204, "10")
  vessel(228, 222, 26, inner: 0.55); num(228, 220, "11")
  vessel(264, 222, 22, inner: 0.5, col: rgb("#bdbdbd")); num(264, 224, "12")
  // 13/14 双耳瓶
  draw.line(P(330, 200), P(320, 184), P(326, 168), P(344, 160), P(360, 168), P(364, 184), P(354, 200), close: true, fill: rgb("#f4f4f4"), stroke: lw)
  draw.line(P(348, 162), P(348, 196), stroke: thin)
  num(326, 174, "13"); num(356, 178, "14")
  // 15,16
  draw.circle(P(232, 270), radius: 12 * u, stroke: lw); num(232, 270, "15")
  vessel(240, 302, 28, inner: 0.6); num(240, 302, "16")
  // 59,60
  num(184, 276, "59"); num(202, 292, "60"); num(258, 302, "17"); num(252, 296, "18")
  // 31,32,33,29,30,28
  vessel(70, 260, 32, inner: 0.6); num(58, 240, "31")
  vessel(140, 286, 24, inner: 0.0, col: rgb("#f4f4f4")); draw.line(P(116, 280), P(164, 280), stroke: lw); num(140, 276, "33")
  vessel(90, 310, 32, inner: 0.6); num(90, 310, "29"); num(56, 320, "30")
  vessel(128, 330, 18, inner: 0.5); num(128, 330, "28")
  // 大型复合罐 17/18
  vessel(196, 342, 44, inner: 0.75); num(196, 336, "17"); num(196, 350, "18")
  // 27,24,25,23,22,26,53,52,58
  vessel(112, 376, 28, inner: 0.5); num(112, 376, "27")
  vessel(170, 398, 24, inner: 0.55); num(170, 398, "24")
  num(154, 366, "23"); num(204, 386, "25"); num(206, 400, "58"); num(140, 414, "53"); num(80, 400, "26")
  vessel(236, 386, 16, inner: 0.5); num(236, 386, "22")
  vessel(246, 332, 18, inner: 0.5); num(246, 332, "19"); num(250, 360, "20"); num(266, 366, "21")

  // ================= 右上：人骨（屈肢） =================
  // 头骨
  draw.circle(P(650, 120), radius: 34 * u, fill: rgb("#d8d8d8"), stroke: lw)
  draw.circle(P(638, 122), radius: 8 * u, stroke: lw); draw.circle(P(662, 116), radius: 8 * u, stroke: lw)
  draw.line(P(640, 146), P(660, 146), stroke: lw)
  // 脊柱与肋骨
  draw.line(P(610, 130), P(570, 146), P(520, 158), P(470, 172), P(430, 188), stroke: (paint: ink, thickness: 4pt))
  for i in range(0, 8) { draw.line(P(604 - i * 20, 134 + i * 6), P(590 - i * 20, 154 + i * 6), stroke: lw) }
  // 上肢
  bone(600, 112, 510, 72, w: 8); bone(590, 126, 482, 110, w: 8)
  // 下肢（屈向左侧）
  bone(470, 170, 430, 90, w: 10); bone(500, 160, 548, 76, w: 10)
  // 49, 50, 51, 54, 55, 56, 57, 48 饰件
  draw.line(P(526, 78), P(580, 82), P(600, 92), P(560, 98), close: true, stroke: lw); num(526, 64, "49")
  draw.rect(P(596, 86), P(618, 104), fill: rgb("#555555"), stroke: lw); num(606, 76, "57")
  // 串珠/饰板
  draw.line(P(588, 108), P(668, 128), P(664, 180), P(584, 160), close: true, fill: rgb("#f0f0f0"), stroke: lw)
  for i in range(5) { for j in range(4) { draw.circle(P(596 + i * 15, 118 + j * 14), radius: 4 * u, fill: rgb("#666666"), stroke: none) } }
  num(676, 128, "48"); num(700, 160, "50"); num(694, 190, "54"); num(728, 186, "56"); num(702, 216, "55")
  // 47, 46
  draw.line(P(560, 160), P(548, 196), P(562, 230), P(590, 226), P(600, 190), P(590, 160), close: true, fill: rgb("#e4e4e4"), stroke: lw); num(602, 200, "47")
  vessel(578, 260, 46, inner: 0.55); num(578, 270, "46")
  // 中部 40,41,42,43,44,45
  draw.circle(P(380, 230), radius: 11 * u, stroke: lw); num(380, 230, "40")
  draw.circle(P(432, 250), radius: 15 * u, stroke: lw); num(432, 250, "41")
  vessel(528, 296, 26, inner: 0.55); num(528, 296, "42")
  vessel(650, 294, 30, inner: 0.5); num(650, 294, "44")
  draw.line(P(680, 300), P(720, 314), P(714, 332), P(680, 322), close: true, fill: rgb("#f0f0f0"), stroke: lw); num(716, 302, "45")
  vessel(640, 342, 22, inner: 0.55); num(634, 342, "43")
  num(570, 404, "38")
  // 57 小件
  draw.circle(P(548, 402), radius: 8 * u, stroke: lw); num(548, 404, "37")
  // 61 小件
  draw.circle(P(428, 208), radius: 8 * u, stroke: lw); num(448, 208, "61")
  // 39, 34-36 小件
  draw.circle(P(600, 226), radius: 10 * u, stroke: lw); num(600, 226, "39")
  num(444, 160, "34"); num(454, 176, "35"); num(466, 190, "36")
})