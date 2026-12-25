// =====================================================================
// 图 6.41 —— 苏萨阿克罗波尔：发掘位置示意图 + 2019 年 2D 剖面
// 原图：figures/fig_6.41.jpg（811×382）
// 说明：左为阿克罗波尔平面（等高线、Susa 各期台地范围、Morgan 探沟、
//       Massif funéraire 与 Sondage 位置）；右为 2019 年 Operation 2 (TT2)
//       2D 剖面：标高 60.64–65.64 m（ASL），黄线为地层界面，白框为墙体
//       与灰浆块，SU 编号以小黄框标注；右侧彩条为堆积类型（人工堆积、
//       灰岩、泥灰岩、盐层 B1–4）；底部 UNEXCAVATED，附 4 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 811
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let ln = (paint: ink, thickness: 0.5pt)
#let ln2 = (paint: ink, thickness: 0.35pt)
#let dash = (paint: ink, thickness: 0.5pt, dash: (3pt, 2.5pt))

#let t(x, y, s, sz: 5.2pt, anchor: "center") = draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)

// 旋转文字
#let vt(x, y, s, sz: 5.2pt) = draw.content(P(x, y), text(size: sz, rotate(-90deg, reflow: true)[#s]), anchor: "center")

// 等高线折线
#let contour(pts) = draw.hobby(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#777777"), thickness: 0.45pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左半：阿克罗波尔平面示意 =================
  // 等高线（左上外缘，呈弧形环绕）
  contour(((10, 20), (24, 50), (20, 100), (16, 150), (26, 200), (46, 250), (74, 292), (110, 330)))
  contour(((4, 36), (12, 76), (10, 126), (8, 176), (18, 224), (38, 270), (70, 312), (104, 350)))
  contour(((72, 20), (82, 60), (78, 110), (70, 160), (78, 220), (98, 270), (130, 318), (166, 356)))
  contour(((120, 14), (126, 54), (122, 100), (130, 150), (146, 200), (170, 254), (200, 310), (236, 352)))
  // 右下地形等高线
  contour(((196, 300), (240, 308), (290, 322), (338, 344)))
  contour(((210, 320), (250, 328), (296, 344), (336, 362)))

  // 台地矩形（倾斜）：Susa I/II/III
  let plat = ((84, 62), (222, 20), (288, 142), (150, 196))
  draw.line(..plat.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  let plat2 = ((102, 74), (212, 40), (268, 140), (150, 180))
  draw.line(..plat2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f6f6f6"), stroke: ln2)
  // 台地内建筑基址小格
  for k in range(3) {
    draw.rect(P(120 + k * 28, 66 + k * 8), P(146 + k * 28, 98 + k * 8), fill: white, stroke: ln)
    for j in range(3) { draw.line(P(124 + k * 28, 74 + k * 8 + j * 8), P(142 + k * 28, 72 + k * 8 + j * 8), stroke: ln2) }
  }
  draw.rect(P(196, 112), P(236, 150), fill: white, stroke: ln)
  for k in range(2) { for j in range(2) {
    draw.rect(P(202 + k * 15, 118 + j * 14), P(214 + k * 15, 130 + j * 14), fill: rgb("#e8e8e8"), stroke: ln2)
  } }
  // 文字（旋转）
  vt(160, 82, "苏萨 I/II/III", sz: 5pt)
  vt(46, 150, "边缘 的 卫城 土丘", sz: 5.4pt)
  vt(286, 90, "大约高度", sz: 5pt)
  vt(296, 82, "卫城台地", sz: 5pt)

  // Massif funéraire（中部矩形）
  let massif = ((176, 210), (262, 194), (276, 226), (190, 244))
  draw.line(..massif.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
  vt(226, 220, "Massif funéraire", sz: 5.2pt)

  // Sondage（椭圆）
  let son = ()
  for k in range(24) { let a = k * 15deg; son.push(P(202 + 42 * calc.cos(a), 268 + 26 * calc.sin(a))) }
  draw.line(..son, close: true, fill: white, stroke: ln)
  vt(204, 268, "探沟", sz: 5pt)

  // 虚线：Morgan 探沟范围
  draw.line(P(160, 190), P(286, 166), P(316, 240), P(332, 310), P(268, 342), P(250, 286), P(190, 296),
    P(160, 190), stroke: dash)
  draw.line(P(204, 306), P(286, 330), P(330, 330), stroke: dash)
  t(304, 306, "Extent 的 Morgan's", sz: 5pt, anchor: "start")
  t(304, 316, "探沟 into 苏萨 I", sz: 5pt, anchor: "start")
  t(304, 326, "levels 1900-1910", sz: 5pt, anchor: "start")

  // ================= 右半：2019 年 2D 剖面 =================
  // 标高轴
  draw.line(P(340, 14), P(340, 354), stroke: ln)
  t(335, 16, "Datum 2019", sz: 5pt, anchor: "end")
  t(335, 25, "(ASL)", sz: 5pt, anchor: "end")
  let elevs = ((38, "65.64m"), (104, "64.64m"), (170, "63.64m"), (236, "62.64m"), (302, "61.64m"), (368, "60.64m"))
  // 注意画布高 382，标高线 y 范围约 38–352
  for (y, s) in ((38, "65.64m"), (104, "64.64m"), (170, "63.64m"), (236, "62.64m"), (302, "61.64m"), (356, "60.64m")) {
    t(335, y, s, sz: 4.8pt, anchor: "end")
  }

  // 剖面主体（x 358..760）
  // 顶部：未发掘/现代堆积（浅色）
  draw.rect(P(358, 22), P(760, 60), fill: rgb("#e9e9e4"), stroke: none)
  // 剖面土层底色：分层带（自上而下）
  draw.rect(P(358, 60), P(760, 104), fill: rgb("#b8ad98"), stroke: none)
  draw.rect(P(358, 104), P(760, 150), fill: rgb("#9c9179"), stroke: none)
  draw.rect(P(358, 150), P(760, 200), fill: rgb("#ada08a"), stroke: none)
  draw.rect(P(358, 200), P(760, 250), fill: rgb("#8a7c62"), stroke: none)
  draw.rect(P(358, 250), P(760, 300), fill: rgb("#b2a58e"), stroke: none)
  // 剖面底部被切开（U形下凹）与 UNEXCAVATED
  draw.rect(P(358, 300), P(760, 372), fill: white, stroke: none)
  // 下部剖面轮廓（棕色层的底界呈 U 形）
  draw.line(P(358, 300), P(400, 320), P(470, 338), P(560, 344), P(650, 336), P(720, 318), P(760, 300),
    stroke: ln)
  // 再填充 U 形内土层
  draw.line(P(358, 300), P(400, 320), P(470, 338), P(560, 344), P(650, 336), P(720, 318), P(760, 300),
    P(760, 330), P(720, 350), P(650, 364), P(560, 370), P(470, 366), P(400, 350), P(358, 330), close: true,
    fill: rgb("#a99c84"), stroke: none)
  // 覆盖 U 形底下部的 UNEXCAVATED 文字（白底）
  draw.rect(P(400, 348), P(720, 372), fill: white, stroke: none)
  t(560, 360, "未发掘", sz: 7pt)
  // 纺锤面边界（剖面左侧/右侧斜切）
  draw.line(P(358, 60), P(352, 330), stroke: ln)
  draw.line(P(760, 60), P(760, 330), stroke: ln)

  // 顶部分区标注
  t(390, 10, "北", sz: 6pt); t(470, 10, "东", sz: 6pt)
  t(560, 10, "南", sz: 6pt); t(642, 10, "西", sz: 6pt)
  // 竖向分界虚线（North/East/South/West）
  for x in (414, 500, 600, 690) {
    draw.line(P(x, 18), P(x, 336), stroke: (paint: rgb("#555555"), thickness: 0.35pt, dash: (2pt, 2pt)))
  }

  // 黄色层界面线（原图多条黄线）
  let ylines = (
    ((360, 78), (420, 84), (480, 78), (540, 88), (600, 92), (660, 86), (720, 96), (758, 102)),
    ((360, 112), (420, 120), (470, 110), (530, 118), (590, 124), (650, 116), (710, 128), (758, 134)),
    ((360, 150), (410, 158), (460, 150), (520, 162), (580, 168), (640, 158), (700, 172), (758, 178)),
    ((360, 196), (420, 204), (480, 198), (540, 210), (600, 216), (660, 208), (720, 220), (758, 228)),
    ((360, 246), (420, 254), (480, 246), (540, 262), (600, 268), (660, 256), (710, 270), (758, 276)),
    ((364, 292), (430, 300), (500, 310), (560, 318), (630, 310), (700, 294), (758, 284)),
  )
  for pts in ylines {
    draw.hobby(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#e2cf3a"), thickness: 1.5pt))
  }
  // 竖向细柱（原图红褐色短柱）
  for x in (486, 590, 632) {
    draw.line(P(x, 86), P(x, 320), stroke: (paint: rgb("#7a3324"), thickness: 2pt))
  }

  // 白色墙体/灰浆块
  let blocks = (
    (390, 70, 430, 104), (438, 60, 468, 94), (520, 160, 556, 196), (566, 150, 600, 190),
    (610, 108, 640, 160), (650, 190, 690, 228), (700, 170, 736, 226), (380, 170, 412, 204),
    (470, 120, 500, 146), (540, 240, 580, 268), (624, 220, 660, 266), (676, 250, 712, 286),
  )
  for b in blocks {
    draw.rect(P(b.at(0), b.at(1)), P(b.at(2), b.at(3)), fill: rgb("#efece2"), stroke: (paint: rgb("#5a5445"), thickness: 0.5pt))
    // 内部斜线（石材/灰浆纹理）
    for k in range(3) {
      draw.line(P(b.at(0) + 4 + k * 10, b.at(1) + 4), P(b.at(0) + 10 + k * 10, b.at(3) - 4),
        stroke: (paint: rgb("#8a8474"), thickness: 0.3pt))
    }
  }

  // SU 小黄框标注
  let sus = (
    (372, 96, "SU 4"), (402, 140, "SU 6"), (452, 82, "SU 5"), (486, 108, "SU 1"),
    (466, 176, "SU 9"), (514, 138, "SU 10"), (546, 104, "SU 14"), (584, 136, "SU 15"),
    (606, 196, "SU 16"), (558, 210, "SU 17"), (508, 224, "SU 20"), (440, 230, "SU 22"),
    (388, 250, "SU 23"), (470, 270, "SU 30"), (540, 286, "SU 32"), (640, 274, "SU 34"),
    (700, 236, "SU 36"), (736, 198, "SU 37"), (420, 302, "SU 2"), (586, 300, "SU 40"),
    (328, 180, "SU 12"), (352, 250, "SU 13"),
  )
  for s in sus {
    draw.rect(P(s.at(0) - 10, s.at(1) - 5), P(s.at(0) + 10, s.at(1) + 5), fill: rgb("#f0e8b0"), stroke: (paint: rgb("#8a7a40"), thickness: 0.35pt))
    t(s.at(0), s.at(1), s.at(2), sz: 3.8pt)
  }
  // 小圆圈地层代号（"10" 等）
  for (x, y, s) in ((400, 214, "10"), (446, 168, "10"), (574, 258, "5"), (700, 300, "5"),
      (410, 326, "10"), (664, 322, "5"), (488, 190, "20"), (668, 152, "5")) {
    draw.circle(P(x, y), radius: 7 * u, fill: white, stroke: (paint: rgb("#555555"), thickness: 0.3pt))
    t(x, y, s, sz: 3.8pt)
  }

  // 右上方标题与比例尺
  t(700, 34, "苏萨，卫城", sz: 7pt)
  t(700, 46, "发掘区 2, TT2", sz: 6.4pt)
  t(700, 58, "Expanded 2D View", sz: 6.4pt)
  t(700, 70, "2019", sz: 6.4pt)
  t(700, 86, "苏萨考古项目", sz: 4.6pt)
  t(700, 94, "由: R. Yekta 与 L. Ahrtenesch", sz: 4.4pt)
  // 4 m 比例尺
  draw.line(P(658, 104), P(742, 104), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(658, 100), P(658, 108), stroke: ink)
  draw.line(P(700, 101), P(700, 107), stroke: ink)
  draw.line(P(742, 100), P(742, 108), stroke: ink)
  t(658, 114, "0", sz: 4.4pt); t(742, 114, "4m", sz: 4.4pt)

  // ================= 右侧彩条：堆积类型 =================
  // 竖直色带（自下而上：人工堆积、灰岩、泥灰岩、盐层 B1–4）
  let strip = (
    (14, 84, rgb("#e8d86a"), "层 盐 B 1-4"),
    (84, 150, rgb("#7fc46a"), "人为堆积"),
    (150, 214, rgb("#3f9a3a"), "石灰岩"),
    (214, 294, rgb("#a8c860"), "泥灰岩"),
    (294, 344, rgb("#cfd870"), "人为堆积"),
  )
  for s in strip {
    draw.rect(P(762, s.at(0)), P(774, s.at(1)), fill: s.at(2), stroke: ln)
    vt(782, (s.at(0) + s.at(1)) / 2, s.at(3), sz: 4.6pt)
  }
  // 右上角期别看板（斜向文字）
  for (y, s, col) in ((22, "苏萨 III A", rgb("#d8c8a8")), (40, "苏萨 II/III", rgb("#c8b888")),
      (58, "苏萨 I", rgb("#b8a868")), (76, "乌拜德", rgb("#a89858"))) {
    t(790, y, s, sz: 4.4pt)
  }
  // 彩条顶端小箭头/标记
  draw.line(P(766, 12), P(766, 20), stroke: ln)
  draw.line(P(766, 12), P(762, 18), P(770, 18), close: true, fill: ink, stroke: none)
})
