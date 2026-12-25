// ch02_04：成绩分布与学科成绩堆叠（原图 925×439 px，CeTZ 重绘）
// 上半：按学科与成绩等级划分的学生人数水平条形图；下半：(a)(b)(c) 三幅分布直方图。
#set page(width: 14cm, height: 14cm * 439 / 925, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, fill: rgb("#222222"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14cm / 925
#let P(x, y) = (x * u, -y * u)
#let pal = (rgb("#1f78b4"), rgb("#92c4dd"), rgb("#ffffff"), rgb("#f2a583"), rgb("#c71a26"))
#let teal = rgb("#6cd3c6")
#context canvas({
  draw.rect(P(0, 0), P(925, 439), fill: white, stroke: none)
  // ---- 上半：水平条形图（x 轴 0–400，每 100 一格）----
  for (x, lab) in ((609, "0"), (676.5, "100"), (744, "200"), (811.5, "300"), (879, "400")) {
    draw.line(P(x, 25), P(x, 170), stroke: 0.5pt + rgb("#ebebeb"))
    draw.content(P(x, 170), anchor: "north", text(size: 7.2pt, lab))
  }
  // 每项：(计数, 条带中心 y, 颜色索引 1–5)
  let esp = ((30, 38, 5), (78, 50, 4), (140, 63, 3), (400, 76, 2), (168, 89, 1))
  let mat = ((45, 107, 5), (95, 119, 4), (118, 131, 3), (310, 143, 2), (170, 155, 1))
  for (cnt, yc, ci) in esp + mat {
    draw.rect(P(609, yc - 5), P(609 + cnt * 0.6765, yc + 5), fill: pal.at(ci - 1), stroke: 0.5pt + luma(90))
  }
  draw.line(P(609, 25), P(609, 165), stroke: 0.7pt + luma(80))
  draw.content(P(603, 65), anchor: "east", text(size: 8.0pt, "西班牙语"))
  draw.content(P(603, 132), anchor: "east", text(size: 8.0pt, "数学"))
  draw.content(P(512, 95), anchor: "center", rotate(-90deg, text(size: 8.6pt, "学科")))
  draw.content(P(744, 196), anchor: "north", text(size: 8.6pt, "学生人数"))
  // 图例（成绩 5→1）
  draw.content(P(872, 6), anchor: "north", text(size: 9pt, "成绩"))
  for i in range(5) {
    draw.rect(P(864, 34 + i * 19), P(880, 49 + i * 19), fill: pal.at(4 - i), stroke: 0.7pt + luma(80))
    draw.content(P(886, 41.5 + i * 19), anchor: "west", text(size: 8.2pt, str(5 - i)))
  }
  // ---- 下半：(a)(b)(c) 直方图 ----
  // 面板 (a)：柱体坐标由原图像素量取（x0, x1, 柱顶 y；基线 y=375）
  for (x0, x1, yt) in ((44,63,374), (65,83,367), (86,104,358), (107,125,337), (128,146,322), (148,166,290), (169,187,267), (190,208,262), (211,229,280), (231,250,340), (252,270,369)) {
    draw.rect(P(x0, 375), P(x1, yt), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(38, 375), P(279, 375), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100, 150)).enumerate() {
    let yy = 375 - j * 32
    if j > 0 { draw.line(P(37, yy), P(279, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(33, yy), anchor: "east", text(size: 6.8pt, str(lab)))
  }
  draw.content(P(2, 330), anchor: "center", rotate(-90deg, text(size: 7.4pt, "计数")))
  for (xx, lab) in ((96, "-2"), (169, "0"), (242, "2")) {
    draw.line(P(xx, 375), P(xx, 380), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 386), anchor: "north", text(size: 6.8pt, lab))
  }
  draw.content(P(160, 417), anchor: "center", text(size: 11pt, "(a)"))
  // 面板 (b)：柱体坐标由原图像素量取（x0, x1, 柱顶 y；基线 y=375）
  for (x0, x1, yt) in ((373,393,365), (395,415,329), (418,438,299), (441,461,291), (463,483,262), (486,506,294), (509,529,309), (531,551,342), (554,574,360), (577,597,369)) {
    draw.rect(P(x0, 375), P(x1, yt), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(364, 375), P(604, 375), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100, 150)).enumerate() {
    let yy = 375 - j * 32
    if j > 0 { draw.line(P(363, yy), P(604, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(359, yy), anchor: "east", text(size: 6.8pt, str(lab)))
  }
  draw.content(P(328, 330), anchor: "center", rotate(-90deg, text(size: 7.4pt, "计数")))
  for (xx, lab) in ((373, "-3"), (410, "-2"), (448, "-1"), (485, "0"), (522, "1"), (560, "2"), (597, "3")) {
    draw.line(P(xx, 375), P(xx, 380), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 386), anchor: "north", text(size: 6.8pt, lab))
  }
  draw.content(P(485, 417), anchor: "center", text(size: 11pt, "(b)"))
  // 面板 (c)：柱体坐标由原图像素量取（x0, x1, 柱顶 y；基线 y=375）
  for (x0, x1, yt) in ((691,706,375), (709,724,374), (727,742,372), (745,760,357), (762,778,354), (780,795,327), (798,813,292), (816,831,277), (834,849,262), (852,867,288), (869,885,340), (887,902,374)) {
    draw.rect(P(x0, 375), P(x1, yt), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(682, 375), P(909, 375), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100, 150)).enumerate() {
    let yy = 375 - j * 32
    if j > 0 { draw.line(P(681, yy), P(909, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(677, yy), anchor: "east", text(size: 6.8pt, str(lab)))
  }
  draw.content(P(646, 330), anchor: "center", rotate(-90deg, text(size: 7.4pt, "计数")))
  for (xx, lab) in ((698, "-5.0"), (758, "-2.5"), (818, "0.0"), (878, "2.5")) {
    draw.line(P(xx, 375), P(xx, 380), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 386), anchor: "north", text(size: 6.8pt, lab))
  }
  draw.content(P(796, 417), anchor: "center", text(size: 11pt, "(c)"))
})
