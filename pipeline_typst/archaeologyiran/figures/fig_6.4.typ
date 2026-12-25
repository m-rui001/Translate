// =====================================================================
// 图 6.4 —— 陶器与小型石/陶制品组合（1–11）
// 原图：figures/fig_6.4.jpg（682×758）
// 说明：左列 1–6、右列 7–11，每件含陶器线图（口沿/器壁剖面与纹带）、
//       实测照片（灰阶矢量示意）与黑块剖面线；各附 0–1–2 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 682
#let H = 758
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.45pt)

// 编号
#let no(x, y, s) = draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
// 每件下方小比例尺 0 1 2cm
#let mini(x, y) = {
  draw.line(P(x, y), P(x + 34, y), stroke: (paint: ink, thickness: 0.8pt))
  for k in range(3) {
    let xx = x + k * 17
    draw.line(P(xx, y), P(xx, y + 4), stroke: (paint: ink, thickness: 0.6pt))
    draw.content(P(xx, y + 10), text(size: 5pt)[#(k)], anchor: "center")
  }
  draw.content(P(x + 42, y + 10), text(size: 5pt)[cm], anchor: "west")
}
// 陶色照片块（不规则多边形灰/赭色）
#let photo(pts, tone: rgb("#cdbfa8")) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: (paint: rgb("#7a7264"), thickness: 0.5pt))
  // 内部斑驳
  let cx = pts.map(p => p.at(0)).sum() / pts.len()
  let cy = pts.map(p => p.at(1)).sum() / pts.len()
  for k in range(6) {
    let a = k * 60deg
    draw.circle(P(cx + 18 * calc.cos(a) * 0.6, cy + 20 * calc.sin(a) * 0.8), radius: 5 * u,
      fill: rgb("#b7a88d"), stroke: none)
  }
}
// 黑块剖面（器壁截面的黑带）
#let blackslab(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1：折腹碗，网格+黑带 =================
  // 线图
  draw.line(P(14, 34), P(112, 32), P(114, 44), P(96, 66), P(86, 92), P(82, 122),
    P(64, 130), P(46, 122), P(40, 90), P(28, 62), P(14, 46), close: true, stroke: ln)
  draw.line(P(96, 40), P(114, 34), P(120, 44), P(108, 64), P(100, 96), stroke: ln)
  // 网格纹（口沿下）
  for k in range(7) {
    draw.line(P(66 + k * 4, 40), P(66 + k * 4 + 6, 64), stroke: ln2)
    draw.line(P(72 + k * 4, 40), P(66 + k * 4, 64), stroke: ln2)
  }
  // 两道黑带
  draw.rect(P(64, 64), P(100, 72), fill: ink, stroke: none)
  draw.rect(P(66, 78), P(99, 86), fill: ink, stroke: none)
  draw.line(P(60, 36), P(104, 34), stroke: ln)
  mini(10, 136); no(110, 122, "1")
  // 照片
  photo(((200, 40), (232, 34), (240, 62), (236, 104), (218, 118), (200, 108), (194, 72)))
  for k in range(3) { draw.line(P(200, 54 + k * 10), P(238, 52 + k * 10), stroke: (paint: rgb("#5a4e3c"), thickness: 2pt)) }
  // 黑剖面
  blackslab(((262, 42), (268, 34), (276, 56), (270, 108), (262, 120), (258, 100), (262, 70)))

  // ================= 2：碗，三角网格 + 黑带 =================
  draw.line(P(14, 152), P(112, 150), P(114, 164), P(94, 194), P(88, 228), P(84, 254),
    P(62, 262), P(40, 254), P(34, 224), P(24, 190), P(14, 168), close: true, stroke: ln)
  // 三角网格
  for k in range(6) {
    draw.line(P(58 + k * 5, 160), P(62 + k * 5, 198), stroke: ln2)
    draw.line(P(64 + k * 5, 160), P(58 + k * 5, 198), stroke: ln2)
  }
  draw.rect(P(56, 200), P(96, 210), fill: ink, stroke: none)
  draw.rect(P(58, 218), P(94, 228), fill: ink, stroke: none)
  draw.line(P(56, 152), P(106, 150), stroke: ln)
  mini(10, 270); no(112, 256, "2")
  photo(((190, 170), (224, 162), (238, 190), (236, 246), (218, 262), (196, 250), (188, 206)))
  for k in range(4) { draw.line(P(192, 186 + k * 14), P(234, 184 + k * 14), stroke: (paint: rgb("#6a5c46"), thickness: 2.4pt)) }
  blackslab(((268, 168), (276, 160), (282, 196), (278, 256), (268, 264), (262, 240), (266, 196)))

  // ================= 3：无纹碗残片（弧口沿） =================
  draw.line(P(14, 282), P(30, 278), P(52, 286), P(70, 308), P(80, 338), P(78, 360),
    P(56, 364), P(34, 348), P(22, 316), close: true, stroke: ln)
  draw.line(P(52, 280), P(90, 290), P(98, 320), P(96, 366), stroke: ln)
  mini(10, 378); no(112, 372, "3")
  photo(((176, 300), (212, 290), (236, 308), (240, 352), (224, 386), (186, 376), (172, 342)))
  blackslab(((268, 288), (278, 280), (292, 316), (296, 360), (282, 372), (270, 344), (266, 310)))

  // ================= 4：小残片 =================
  draw.line(P(14, 398), P(90, 396), P(88, 410), P(66, 448), P(52, 472), P(34, 466), P(20, 430), close: true, stroke: ln)
  draw.line(P(90, 396), P(96, 446), P(72, 476), stroke: ln)
  mini(10, 484); no(112, 476, "4")
  photo(((182, 410), (212, 402), (232, 428), (234, 462), (216, 478), (190, 466), (180, 438)), tone: rgb("#b9ad9c"))
  blackslab(((262, 404), (272, 398), (278, 440), (272, 474), (262, 480), (258, 452), (260, 424)))

  // ================= 5：扁片（斑驳） =================
  draw.line(P(14, 500), P(98, 498), P(100, 512), P(88, 546), P(74, 578), P(50, 584),
    P(28, 570), P(16, 534), close: true, stroke: ln)
  draw.line(P(98, 498), P(104, 548), P(82, 584), stroke: ln)
  mini(10, 594); no(112, 584, "5")
  photo(((170, 520), (210, 512), (256, 526), (270, 552), (250, 578), (198, 580), (168, 560)),
    tone: rgb("#b79a7c"))
  for k in range(3) { draw.line(P(186, 534 + k * 12), P(250, 530 + k * 12), stroke: (paint: rgb("#7a5c44"), thickness: 1.6pt)) }
  blackslab(((278, 512), (288, 504), (294, 544), (286, 580), (276, 584), (270, 560), (274, 530)))

  // ================= 6：灰陶片 =================
  draw.line(P(14, 600), P(86, 598), P(88, 612), P(74, 652), P(62, 682), P(42, 684),
    P(26, 662), P(16, 628), close: true, stroke: ln)
  draw.line(P(86, 598), P(92, 646), P(72, 686), stroke: ln)
  mini(10, 692); no(98, 684, "6")
  photo(((168, 610), (198, 600), (232, 614), (244, 650), (232, 686), (196, 696), (164, 670)),
    tone: rgb("#8e8c86"))
  blackslab(((258, 602), (270, 594), (278, 646), (270, 688), (258, 692), (252, 660), (254, 626)))

  // ================= 7：带流器口沿 + 照片 + 黑环 =================
  draw.line(P(330, 40), P(450, 38), P(452, 50), P(432, 54), P(420, 66), P(402, 72),
    P(374, 62), P(350, 54), P(330, 54), close: true, stroke: ln)
  draw.line(P(450, 38), P(458, 88), P(448, 96), stroke: ln)
  draw.line(P(374, 62), P(370, 92), P(398, 96), P(402, 72), stroke: ln)
  mini(360, 102); no(430, 98, "7")
  photo(((486, 40), (522, 34), (546, 52), (548, 88), (524, 100), (494, 92)), tone: rgb("#c2a48a"))
  // 黑色环
  draw.circle(P(568, 58), radius: 26 * u, fill: none, stroke: (paint: ink, thickness: 4.5pt))
  draw.line(P(548, 76), P(590, 44), stroke: (paint: ink, thickness: 2.4pt))

  // ================= 8：长条石/陶器 + 剖面 =================
  // 照片：长条形
  photo(((420, 196), (470, 186), (540, 190), (580, 202), (586, 220), (560, 236),
    (500, 242), (446, 234), (424, 218)), tone: rgb("#b99f7e"))
  for k in range(3) { draw.line(P(436, 204 + k * 10), P(572, 202 + k * 10), stroke: (paint: rgb("#7c6548"), thickness: 1.4pt)) }
  // 剖面：长条剖面（黑色斜切端）
  draw.line(P(386, 196), P(408, 190), P(420, 200), P(424, 216), P(408, 224), P(388, 218), close: true, stroke: ln)
  draw.line(P(420, 200), P(560, 194), P(600, 196), P(600, 222), P(560, 226), P(424, 220), stroke: ln)
  draw.line(P(444, 210), P(540, 208), stroke: (paint: ink, thickness: 0.4pt, dash: (4pt, 2pt)))
  blackslab(((552, 224), (606, 204), (614, 212), (592, 232), (560, 244)))
  mini(390, 248); no(590, 260, "8")

  // ================= 9：带齿小件（线图 + 照片） =================
  draw.line(P(360, 370), P(430, 364), P(432, 380), P(424, 424), P(396, 440), P(364, 428),
    P(352, 398), close: true, stroke: ln)
  // 齿状（倒 U 形）
  for k in range(4) { draw.line(P(372 + k * 12, 388), P(372 + k * 12, 404), stroke: (paint: ink, thickness: 2pt)) }
  draw.line(P(432, 364), P(452, 404), P(436, 444), stroke: ln2)
  blackslab(((492, 360), (512, 348), (522, 376), (508, 430), (492, 438), (482, 410), (486, 380)))
  photo(((560, 368), (596, 360), (630, 376), (638, 408), (620, 428), (584, 424), (558, 404)),
    tone: rgb("#c2a184"))
  mini(370, 448); no(444, 466, "9")

  // ================= 10：小牙状器 =================
  draw.line(P(370, 470), P(404, 468), P(424, 482), P(432, 504), P(412, 518), P(386, 512),
    P(370, 494), close: true, stroke: ln)
  for k in range(3) { draw.line(P(392 + k * 8, 498), P(396 + k * 8, 510), stroke: ln2) }
  blackslab(((450, 472), (464, 464), (472, 488), (462, 514), (448, 512), (444, 492)))
  photo(((500, 478), (530, 472), (552, 488), (556, 508), (536, 522), (508, 516)), tone: rgb("#bca58a"))
  mini(350, 530); no(520, 534, "10")

  // ================= 11：大型三角器（石/陶斧） =================
  photo(((408, 600), (440, 580), (480, 590), (512, 630), (526, 676), (500, 720), (452, 730),
    (414, 704), (398, 660)), tone: rgb("#c9a98c"))
  for k in range(4) { draw.line(P(420 + k * 14, 620 + k * 8), P(474 + k * 8, 690 + k * 4), stroke: (paint: rgb("#8a6c50"), thickness: 1.4pt)) }
  // 剖面长条 + 黑端
  draw.line(P(370, 620), P(392, 602), P(410, 620), P(430, 660), P(470, 690), P(540, 694),
    P(602, 676), P(612, 696), P(560, 716), P(470, 716), P(416, 690), P(384, 650), close: true, stroke: ln)
  blackslab(((568, 678), (612, 668), (618, 686), (586, 710), (560, 714)))
  mini(360, 734); no(560, 724, "11")
})
