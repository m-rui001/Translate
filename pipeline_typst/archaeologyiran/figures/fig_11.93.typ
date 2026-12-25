// =====================================================================
// 图 11.93 —— 建筑遗址平面图：a）Phase II:2（棕色粗墙，房间 1–52）；
//             b）Phase II:1（浅灰轮廓，仅 3–9、40、44、45 号房间着色）
// 原图：figures/fig_11.93.jpg（723×758）
// 说明：按原图房间分布与编号近似重绘：a 图以棕色粗带表示墙体与隔墙，
//       大房间内的小圆点为柱础/柱洞；b 图为同一建筑轮廓的早期阶段，
//       以浅灰线条勾勒，着色部分为 Phase II:1 沿用/新建的房间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 723
#let H = 758
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let brown = rgb("#9d7b66")
#let brown-dk = rgb("#7c5f4e")
#let gray-line = rgb("#9a9a9a")
#let gray-fill = rgb("#e7e7e7")

// 房间矩形（白底棕墙）
#let room(x1, y1, x2, y2, th: 2.6pt, fill: white, col: brown) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: col, thickness: th, join: "miter"))
}
// 多边形房间
#let proom(pts, th: 2.6pt, fill: white, col: brown) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, close: true, fill: fill, stroke: (paint: col, thickness: th, join: "miter"))
}
// 房间编号
#let num(x, y, s, s1: 6.4pt) = {
  draw.content(P(x, y), text(size: s1)[#s], anchor: "center")
}
// 柱洞小点
#let cols(xs, ys, r: 1.6) = {
  for x in xs {
    for y in ys {
      draw.circle(P(x, y), radius: r * u, fill: rgb("#555555"), stroke: none)
    }
  }
}
// 比例尺
#let scalebar(x, y, lab: "第 II 期：2") = {
  // 图例方块
  draw.rect(P(x - 95, y - 6), P(x - 83, y + 6), fill: brown, stroke: none)
  draw.content(P(x - 78, y), text(size: 6.2pt)[#lab], anchor: "west")
  // 0–20 m 比例尺
  draw.line(P(x, y), P(x + 82, y), stroke: (paint: black, thickness: 0.6pt))
  for i in range(0, 3) {
    let xx = x + i * 41
    draw.line(P(xx, y - 4), P(xx, y + 4), stroke: (paint: black, thickness: 0.5pt))
  }
  draw.content(P(x, y + 12), text(size: 5.6pt)[0], anchor: "center")
  draw.content(P(x + 41, y + 12), text(size: 5.6pt)[10], anchor: "center")
  draw.content(P(x + 82, y + 12), text(size: 5.6pt)[20m], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部地形线（细黑线）
  draw.line(P(18, 30), P(40, 16), P(60, 22), P(90, 28), P(120, 54), P(170, 66), P(230, 78), P(300, 92), P(370, 104), P(430, 118), P(500, 128), P(560, 136), P(640, 140), P(690, 138), P(723, 132), stroke: (paint: black, thickness: 0.5pt))
  draw.content(P(704, 24), text(size: 10pt, weight: "bold")[a], anchor: "center")

  // ================= Phase II:2 =================
  // ---- 左翼（15/14/13/16/9/10/52/11/50）----
  proom(((30, 70), (60, 45), (95, 52), (95, 78), (140, 86), (175, 82), (215, 92), (240, 100), (245, 135), (290, 145), (300, 310), (262, 300), (258, 352), (32, 292), (20, 210)), th: 2.8pt)
  // 15, 14, 13 上部小房间
  room(78, 56, 110, 76, th: 2.0pt)
  room(112, 68, 155, 86, th: 2.0pt)
  room(166, 82, 206, 104, th: 2.0pt)
  // 16 号大房间（内含柱洞）
  proom(((52, 92), (120, 80), (132, 232), (66, 238)), th: 2.2pt)
  // 9 号大房间
  proom(((132, 108), (238, 138), (230, 288), (120, 256)), th: 2.2pt)
  // 10 / 52 / 11
  room(88, 232, 132, 252, th: 2.2pt)
  room(32, 248, 86, 282, th: 2.2pt)
  room(82, 282, 258, 338, th: 2.2pt)
  // 50 号房间（右下突出块）
  room(258, 300, 296, 342, th: 2.4pt)

  // ---- 中部：5 / 2 / 1 / 6 / 48 / 47 / 45 / 49 / 46 / 44 / 42 / 41 / 40 / 34 ----
  room(315, 104, 352, 130, th: 2.4pt)
  room(352, 132, 420, 158, th: 2.4pt)
  room(420, 138, 478, 162, th: 2.4pt)
  // 6 号大厅
  room(302, 160, 420, 224, th: 2.6pt)
  // 48 / 47 / 45 / 49 一排
  room(286, 226, 334, 256, th: 2.0pt)
  room(334, 230, 364, 260, th: 2.0pt)
  room(364, 238, 416, 282, th: 2.2pt)
  room(272, 250, 300, 280, th: 2.0pt)
  // 46（带弧形炉/灰坑）
  room(318, 290, 370, 334, th: 2.2pt)
  // 44（灰色铺面）
  room(416, 230, 476, 260, th: 2.2pt, fill: rgb("#dcdcdc"))
  // 42
  room(476, 250, 522, 292, th: 2.2pt)
  // 41 / 40 / 34
  room(398, 286, 442, 336, th: 2.2pt)
  room(450, 292, 506, 334, th: 2.2pt)
  room(506, 292, 532, 332, th: 2.0pt)

  // ---- 右翼：19–24 一排小室 + 26 走廊 + 27–32 一排 ----
  room(478, 172, 645, 220, th: 2.6pt)
  // 竖向隔墙（19–24）
  for i in range(1, 6) {
    let xx = 478 + i * (645 - 478) / 6.0
    draw.line(P(xx, 172), P(xx, 220), stroke: (paint: brown, thickness: 2.0pt))
  }
  // 26 号走廊
  room(488, 222, 660, 244, th: 2.2pt)
  // 27–32 一排小室
  room(482, 246, 672, 292, th: 2.6pt)
  for i in range(1, 6) {
    let xx = 482 + i * (672 - 482) / 6.0
    draw.line(P(xx, 246), P(xx, 292), stroke: (paint: brown, thickness: 2.0pt))
  }
  // 33 / 35–38
  room(662, 228, 702, 268, th: 2.2pt)
  room(524, 328, 560, 372, th: 2.2pt)
  room(560, 318, 596, 366, th: 2.2pt)
  room(596, 318, 632, 366, th: 2.2pt)
  room(650, 314, 672, 348, th: 2.0pt)
  // 17 / 18 / 25
  room(596, 122, 624, 152, th: 2.2pt)
  room(640, 130, 706, 146, th: 2.0pt)
  room(672, 166, 700, 202, th: 2.0pt)

  // 柱洞（16、9、6 号房间内的规则点阵）
  cols((70, 88, 106), (108, 128, 148, 168, 188, 208, 224), r: 1.5)
  cols((148, 168, 188, 208, 224), (128, 148, 168, 188, 208, 228, 248, 268), r: 1.5)
  cols((322, 344, 366, 388, 404), (176, 192, 208), r: 1.5)

  // 编号标注
  num(90, 67, "15", s1: 5.0pt)
  num(134, 78, "14", s1: 5.4pt)
  num(184, 94, "13", s1: 5.4pt)
  num(86, 166, "16", s1: 6.4pt)
  num(198, 192, "9", s1: 6.4pt)
  num(109, 242, "10", s1: 5.6pt)
  num(56, 264, "52", s1: 5.6pt)
  num(170, 308, "11", s1: 6.4pt)
  num(340, 118, "5", s1: 5.6pt)
  num(386, 144, "2", s1: 5.6pt)
  num(527, 152, "1", s1: 5.6pt)
  num(608, 138, "17", s1: 5.6pt)
  num(664, 138, "18", s1: 5.6pt)
  num(678, 184, "25", s1: 5.4pt)
  num(500, 196, "19", s1: 5.2pt)
  num(524, 196, "20", s1: 5.2pt)
  num(550, 196, "21", s1: 5.2pt)
  num(578, 196, "22", s1: 5.2pt)
  num(606, 196, "23", s1: 5.2pt)
  num(636, 196, "24", s1: 5.2pt)
  num(560, 232, "26", s1: 5.4pt)
  num(384, 190, "6", s1: 6.4pt)
  num(322, 242, "48", s1: 5.2pt)
  num(352, 246, "47", s1: 5.2pt)
  num(388, 262, "45", s1: 5.2pt)
  num(285, 266, "49", s1: 5.2pt)
  num(278, 322, "50", s1: 5.6pt)
  num(344, 312, "46", s1: 5.6pt)
  num(444, 246, "44", s1: 5.2pt)
  num(500, 272, "42", s1: 5.2pt)
  num(422, 312, "41", s1: 5.2pt)
  num(478, 314, "40", s1: 5.2pt)
  num(518, 312, "34", s1: 5.2pt)
  num(500, 270, "27", s1: 5.2pt)
  num(532, 270, "28", s1: 5.2pt)
  num(566, 270, "29", s1: 5.2pt)
  num(598, 270, "30", s1: 5.2pt)
  num(634, 270, "31", s1: 5.2pt)
  num(666, 270, "32", s1: 5.2pt)
  num(682, 248, "33", s1: 5.2pt)
  num(540, 352, "35", s1: 5.4pt)
  num(578, 344, "36", s1: 5.4pt)
  num(612, 344, "37", s1: 5.4pt)
  num(662, 334, "38", s1: 5.4pt)

  // 顶部墙外小台阶/门道短线
  for i in range(0, 4) {
    draw.line(P(152 + i * 8, 82), P(152 + i * 8, 74), stroke: (paint: brown-dk, thickness: 1.6pt))
  }
  // 入口箭头（示意门道）
  let arrowin(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: brown-dk, thickness: 1.4pt))
    draw.line(P(x2, y2), P(x2 - 5, y2 - 1), stroke: (paint: brown-dk, thickness: 1.2pt))
    draw.line(P(x2, y2), P(x2 - 1, y2 + 5), stroke: (paint: brown-dk, thickness: 1.2pt))
  }
  arrowin(520, 168, 520, 184)
  arrowin(540, 200, 548, 186)

  // 图例与比例尺
  scalebar(610, 386, lab: "第 II 期：2")

  // ================= Phase II:1（下） =================
  draw.content(P(704, 412), text(size: 10pt, weight: "bold")[b], anchor: "center")
  // 地形线（下）
  draw.line(P(12, 440), P(45, 426), P(110, 444), P(180, 456), P(260, 474), P(360, 492), P(460, 500), P(560, 506), P(640, 510), P(723, 506), stroke: (paint: black, thickness: 0.5pt))

  // 整座遗址的浅灰外轮廓（早期阶段）
  proom(((24, 526), (54, 498), (90, 506), (150, 512), (210, 520), (300, 536), (420, 548), (560, 556), (680, 560), (694, 610), (650, 640), (500, 650), (360, 664), (250, 676), (60, 650), (22, 600)), th: 1.1pt, fill: white, col: gray-line)
  // 内部浅灰隔墙示意（与上图对应）
  draw.line(P(130, 512), P(120, 640), stroke: (paint: gray-line, thickness: 0.8pt))
  draw.line(P(230, 528), P(220, 664), stroke: (paint: gray-line, thickness: 0.8pt))
  draw.line(P(90, 556), P(560, 590), stroke: (paint: gray-line, thickness: 0.8pt))
  for i in range(0, 6) {
    draw.line(P(470 + i * 30, 560), P(470 + i * 30, 620), stroke: (paint: gray-line, thickness: 0.7pt))
  }
  // 未着色房间的小柱点
  cols((70, 90, 110, 130), (540, 560, 580, 600, 620), r: 1.4)
  cols((160, 180, 200, 220), (560, 580, 600, 620, 640), r: 1.4)

  // Phase II:1 着色房间（棕色/灰墙）：3,4,5,6,7,8,9,40,44,45
  // 5、4、3 号小室
  room(300, 534, 336, 558, th: 2.2pt)
  room(430, 540, 462, 566, th: 2.2pt)
  room(452, 566, 488, 600, th: 2.2pt)
  // 7、8、6 号房间
  room(290, 560, 330, 596, th: 2.2pt)
  room(280, 596, 330, 626, th: 2.2pt)
  room(330, 570, 448, 612, th: 2.4pt)
  // 9 号房间（含柱点）
  proom(((288, 628), (350, 624), (356, 664), (300, 672)), th: 2.2pt)
  // 45、44、40
  room(382, 592, 418, 616, th: 2.0pt)
  room(418, 590, 448, 620, th: 2.0pt)
  room(428, 626, 470, 668, th: 2.2pt)

  // 编号
  num(316, 548, "5", s1: 5.2pt)
  num(446, 554, "4", s1: 5.2pt)
  num(468, 584, "3", s1: 5.2pt)
  num(306, 578, "7", s1: 5.0pt)
  num(304, 612, "8", s1: 5.2pt)
  num(388, 592, "6", s1: 6.0pt)
  num(320, 648, "9", s1: 6.0pt)
  num(400, 604, "45", s1: 4.8pt)
  num(434, 606, "44", s1: 4.8pt)
  num(450, 646, "40", s1: 5.2pt)

  scalebar(610, 690, lab: "第 II 期：1")
})