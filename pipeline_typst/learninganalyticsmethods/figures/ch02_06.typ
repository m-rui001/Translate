// ch02_06：四幅分布直方图 (a)–(d)（环境管理、信息求助管理、适应不良行为、时间管理的 z 分数）
// 原图 886×489 px；柱体坐标由原图像素量取，CeTZ 逐柱显式绘制。
#set page(width: 14cm, height: 14cm * 489 / 886, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, fill: rgb("#222222"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14cm / 886
#let P(x, y) = (x * u, -y * u)
#let teal = rgb("#6cd3c6")
#context canvas({
  draw.rect(P(0, 0), P(886, 489), fill: white, stroke: none)
  // 面板 (a)
  for (a, b, c) in ((73,96,166), (98,121,168), (124,147,158), (149,172,163), (175,198,141), (200,223,124), (226,249,97), (251,274,67), (277,300,16), (302,325,64), (328,351,153), (353,376,168)) {
    draw.rect(P(a, 169), P(b, c), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(50, 169), P(385, 169), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100, 150, 200)).enumerate() {
    let yy = 169 - j * 30
    if j > 0 { draw.line(P(46, yy), P(385, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(42, yy), anchor: "east", text(size: 6.4pt, str(lab)))
  }
  draw.content(P(12, 100), anchor: "center", rotate(-90deg, text(size: 7.2pt, "计数")))
  for (xx, lab) in ((74, "-4"), (174, "-2"), (274, "0"), (374, "2")) {
    draw.line(P(xx, 169), P(xx, 173), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 177), anchor: "north", text(size: 6.4pt, lab))
  }
  draw.content(P(218, 205), anchor: "center", text(size: 11pt, "(a)"))
  // 面板 (b)
  for (a, b, c) in ((557,580,169), (582,605,160), (608,631,149), (633,656,133), (659,682,107), (684,707,53), (710,733,16), (735,758,43), (761,784,70), (786,809,121), (812,834,158)) {
    draw.rect(P(a, 169), P(b, c), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(520, 169), P(865, 169), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100, 150)).enumerate() {
    let yy = 169 - j * 40
    if j > 0 { draw.line(P(516, yy), P(865, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(512, yy), anchor: "east", text(size: 6.4pt, str(lab)))
  }
  draw.content(P(482, 100), anchor: "center", rotate(-90deg, text(size: 7.2pt, "计数")))
  for (xx, lab) in ((570, "-4"), (670, "-2"), (770, "0"), (870, "2")) {
    draw.line(P(xx, 169), P(xx, 173), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 177), anchor: "north", text(size: 6.4pt, lab))
  }
  draw.content(P(692, 205), anchor: "center", text(size: 11pt, "(b)"))
  // 面板 (c)
  for (a, b, c) in ((73,96,396), (98,121,288), (124,147,262), (149,172,289), (175,198,333), (200,223,371), (226,249,389), (251,274,398), (277,300,407), (302,325,413), (328,350,415), (353,376,412)) {
    draw.rect(P(a, 415), P(b, c), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(50, 415), P(385, 415), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100, 150)).enumerate() {
    let yy = 415 - j * 41
    if j > 0 { draw.line(P(46, yy), P(385, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(42, yy), anchor: "east", text(size: 6.4pt, str(lab)))
  }
  draw.content(P(12, 505), anchor: "center", rotate(-90deg, text(size: 7.2pt, "计数")))
  for (xx, lab) in ((98, "-2"), (198, "0"), (298, "2"), (398, "4")) {
    draw.line(P(xx, 415), P(xx, 419), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 423), anchor: "north", text(size: 6.4pt, lab))
  }
  draw.content(P(218, 449), anchor: "center", text(size: 11pt, "(c)"))
  // 面板 (d)
  for (a, b, c) in ((532,559,409), (562,589,397), (592,619,356), (622,649,328), (652,679,277), (682,709,262), (712,740,285), (742,770,328), (772,800,348), (802,830,391)) {
    draw.rect(P(a, 415), P(b, c), fill: teal, stroke: 0.55pt + luma(70))
  }
  draw.line(P(510, 415), P(866, 415), stroke: 0.7pt + luma(70))
  for (j, lab) in ((0, 50, 100)).enumerate() {
    let yy = 415 - j * 55
    if j > 0 { draw.line(P(506, yy), P(866, yy), stroke: 0.45pt + rgb("#ebebeb")) }
    draw.content(P(502, yy), anchor: "east", text(size: 6.4pt, str(lab)))
  }
  draw.content(P(472, 505), anchor: "center", rotate(-90deg, text(size: 7.2pt, "计数")))
  for (xx, lab) in ((532, "-3"), (592, "-2"), (652, "-1"), (712, "0"), (772, "1"), (832, "2"), (892, "3")) {
    draw.line(P(xx, 415), P(xx, 419), stroke: 0.5pt + luma(80))
    draw.content(P(xx, 423), anchor: "north", text(size: 6.4pt, lab))
  }
  draw.content(P(688, 449), anchor: "center", text(size: 11pt, "(d)"))
})
