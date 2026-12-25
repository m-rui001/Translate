// =====================================================================
// 图 7.42 —— 苏萨阿卡德时期建筑平面与陶土模型
// 原图：figures/fig_7.42.jpg（1086×450）
// 上方为灰色墙体平面（房间编号 1–21 及高程点），下方左侧为土坯
// 建筑模型的彩色照片（以矢量色块示意），右侧为指北针与 5m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1086
#let H = 450
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let wall = rgb("#7d7d7d")
#let room = rgb("#dedede")
#let edge = (paint: ink, thickness: 0.55pt)

#let poly(pts, fill: none, stroke: edge) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill, stroke: stroke, close: true)
#let wl(x1, y1, x2, y2, th: 7) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: wall, thickness: th * u * 1cm, cap: "butt"))
#let label(x, y, s, size: 7.2pt) = draw.content(P(x, y), text(size: size)[#s], anchor: "center")
#let elev(x, y, lab, up: true) = {
  draw.line(P(x - 3, y - 3), P(x + 3, y + 3), stroke: edge)
  draw.line(P(x - 3, y + 3), P(x + 3, y - 3), stroke: edge)
  let ty = if up { y - 12 } else { y + 12 }
  draw.content(P(x, ty), text(size: 7.6pt)[#lab], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上方平面图 =================
  // 大体量灰色墙体/发掘区
  poly(((8, 14), (510, 10), (750, 6), (1075, 16), (1078, 150), (760, 150), (740, 140), (500, 142), (300, 160), (8, 160)), fill: wall)
  // 房间 1 与 2（左侧）
  poly(((12, 28), (120, 28), (120, 158), (12, 158)), fill: room)
  label(50, 120, "1"); label(60, 100, "937.58", size: 7.4pt); elev(60, 115, "×")
  // 大房间 2（不规则内墙）
  poly(((130, 32), (260, 26), (330, 32), (336, 150), (130, 150)), fill: room)
  draw.line(P(132, 110), P(140, 70), P(160, 45), P(200, 34), P(250, 34), P(310, 40), P(325, 60), P(328, 100), P(332, 148), P(132, 148), close: true, stroke: edge)
  label(220, 105, "2"); label(215, 90, "937.58", size: 7.4pt); elev(215, 122, "×")
  // 房间 3,4,5,6,7
  poly(((270, 45), (355, 35), (360, 150), (275, 155)), fill: room)
  label(318, 115, "3")
  for (x, y, s) in ((362, 82, "4"), (362, 106, "5"), (362, 135, "6"), (420, 125, "7")) { label(x, y, s) }
  // 长条房间 9,10,11,12,13,14,15,17
  poly(((460, 62), (680, 52), (680, 145), (460, 145)), fill: room)
  wl(508, 68, 508, 138, th: 4); wl(590, 62, 590, 138, th: 4); wl(640, 62, 640, 140, th: 4)
  wl(550, 95, 550, 140, th: 4); wl(545, 95, 610, 95, th: 4)
  for (x, y, s) in ((480, 88, "9"), (540, 82, "11"), (515, 132, "10"), (604, 86, "17"), (625, 112, "14"), (612, 136, "13"), (670, 130, "15")) { label(x, y, s) }
  elev(488, 92, "×"); label(480, 112, "937.51", size: 6.8pt)
  label(545, 110, "937.54", size: 6.8pt); elev(545, 126, "×")
  label(603, 126, "937.60", size: 6.8pt); elev(603, 140, "×")
  label(662, 112, "937.53", size: 6.8pt); elev(655, 130, "×")
  // 顶部 17,18,19 与右侧 21、砖铺 20
  label(650, 42, "17"); label(850, 32, "18"); label(1000, 32, "19"); label(888, 80, "21")
  label(878, 58, "937.65", size: 6.8pt); elev(870, 72, "×")
  label(1002, 42, "937.65", size: 6.8pt); elev(995, 56, "×")
  // 砖铺房间 20
  draw.rect(P(905, 78), P(1070, 148), fill: white, stroke: edge)
  for i in range(0, 10) { draw.line(P(905 + i * 16.5, 78), P(905 + i * 16.5, 148), stroke: (paint: rgb("#555555"), thickness: 0.4pt)) }
  for j in range(0, 8) {
    draw.line(P(905, 78 + j * 9), P(1070, 78 + j * 9), stroke: (paint: rgb("#555555"), thickness: 0.4pt))
    if j < 7 { for i in range(0, 10) { let xx = 905 + i * 16.5 + if calc.rem(j, 2) == 0 { 8 } else { 0 }; if xx < 1068 { draw.line(P(xx, 78 + j * 9), P(xx, 78 + (j + 1) * 9), stroke: (paint: rgb("#555555"), thickness: 0.4pt)) } } }
  }
  label(990, 100, "20"); label(975, 122, "937.53", size: 6.8pt); elev(968, 134, "×")
  // 门道与灰墙分割线
  wl(340, 110, 460, 100, th: 14)
  wl(460, 100, 900, 100, th: 10)
  wl(900, 90, 900, 148, th: 8)
  wl(170, 0, 185, 50, th: 6)
  // 顶部高程/× 与引线
  for (x, y) in ((355, 30), (760, 40), (968, 40)) { draw.line(P(x, y), P(x, y + 12), stroke: edge); elev(x, y + 14, "×") }
  label(345, 24, "937.68", size: 7.2pt)
  label(742, 34, "937.65", size: 7.2pt)
  label(958, 34, "937.65", size: 7.2pt)
  label(50, 52, "937.58", size: 7.2pt); elev(50, 68, "×")

  // ================= 下方左侧：陶土建筑模型（矢量示意） =================
  // 底座阴影
  draw.line(P(150, 400), P(210, 430), P(300, 400), P(240, 380), close: true, fill: rgb("#4a3a55"), stroke: none)
  // 左侧棕墙
  draw.line(P(165, 390), P(170, 310), P(205, 295), P(215, 372), close: true, fill: rgb("#a66f3f"), stroke: (paint: rgb("#6b4424"), thickness: 0.5pt))
  // 正面棕墙
  draw.line(P(215, 372), P(160, 388), P(160, 425), P(215, 405), close: true, fill: rgb("#b77a45"), stroke: (paint: rgb("#6b4424"), thickness: 0.5pt))
  // 右侧墙
  draw.line(P(215, 372), P(292, 352), P(300, 392), P(215, 410), close: true, fill: rgb("#9c6537"), stroke: (paint: rgb("#6b4424"), thickness: 0.5pt))
  // 顶部黄色砂浆面
  draw.line(P(170, 310), P(205, 295), P(250, 288), P(292, 300), P(285, 320), P(292, 352), P(215, 372), P(160, 352), close: true, fill: rgb("#f1c85b"), stroke: (paint: rgb("#8a6b2e"), thickness: 0.5pt))
  // 顶面缺口（露出棕色土坯）
  draw.line(P(190, 316), P(210, 304), P(232, 300), P(238, 315), P(228, 330), P(235, 345), P(212, 352), P(190, 340), close: true, fill: rgb("#8f5c32"), stroke: (paint: rgb("#6b4424"), thickness: 0.5pt))
  // 正面门洞
  draw.line(P(175, 405), P(175, 388), P(188, 382), P(198, 390), P(198, 406), close: true, fill: rgb("#f4e6c8"), stroke: none)
  // 虚线轮廓（模型缺失部分）
  draw.line(P(170, 390), P(160, 388), stroke: (paint: rgb("#333333"), thickness: 0.5pt, dash: (3pt, 2pt)))
  draw.line(P(165, 390), P(170, 310), stroke: (paint: rgb("#333333"), thickness: 0.5pt, dash: (3pt, 2pt)))

  // 指北针
  draw.line(P(715, 330), P(752, 310), P(742, 340), P(734, 326), close: true, fill: ink, stroke: edge)
  draw.line(P(715, 330), P(734, 326), stroke: edge)

  // 比例尺
  draw.line(P(760, 400), P(1040, 400), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(760, 393), P(760, 407), stroke: edge)
  draw.line(P(1040, 393), P(1040, 407), stroke: edge)
  draw.content(P(1052, 400), text(size: 10pt)[5m], anchor: "west")
})