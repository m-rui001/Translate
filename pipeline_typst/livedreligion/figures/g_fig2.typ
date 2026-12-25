// =====================================================================
// 图（第 11 章 图 2）—— 陶土还愿前臂与手（韦尔康图书馆 A 636831）
// 原图：pipeline_typst/livedreligion/figures/g_fig2.jpg（894×394）
// 矢量重绘：赭色陶臂（残断上臂 + 手掌 + 拇指 + 四指）与白色背景，
// 以多边形/圆角形状与明暗色块表现陶土体积；底部灰色编号签 A 636831。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 894
#set page(width: W * 1cm, height: 394 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let P(x, y) = (x * u, -y * u)
#let clay = rgb("#b88963")
#let clay_d = rgb("#9c6f4b")
#let clay_l = rgb("#cfa17a")
#let edge = rgb("#6e4c32")

#context canvas({
  draw.rect(P(0, 0), P(894, 394), fill: rgb("#f7f7f5"), stroke: none)
  // 阴影
  draw.line(P(120, 286), P(520, 300), P(700, 286), P(520, 322), P(160, 310), close: true, fill: rgb("#dcdcd6"), stroke: none)
  // 上臂断面（左上，斜切残口）
  draw.line(P(72, 176), P(96, 20), P(150, 16), P(228, 38), P(252, 100), P(120, 150), close: true, fill: clay_d, stroke: 1pt + edge)
  // 断口深色内壁
  draw.line(P(96, 20), P(150, 16), P(160, 66), P(114, 78), close: true, fill: rgb("#7a5a40"), stroke: 0.8pt + edge)
  // 臂身
  draw.line(P(72, 176), P(120, 150), P(252, 100), P(500, 112), P(548, 112), P(560, 210), P(500, 240), P(150, 240), P(100, 226), close: true, fill: clay, stroke: 1pt + edge)
  // 臂身明暗（上亮下暗）
  draw.line(P(130, 156), P(250, 110), P(496, 122), P(496, 150), P(250, 136), P(134, 182), close: true, fill: clay_l, stroke: none)
  draw.line(P(104, 222), P(500, 236), P(500, 220), P(104, 206), close: true, fill: clay_d, stroke: none)
  // 手腕 + 手掌
  draw.line(P(540, 120), P(640, 126), P(760, 112), P(830, 130), P(868, 170), P(862, 244), P(812, 264), P(700, 260), P(600, 232), P(552, 214), close: true, fill: clay, stroke: 1pt + edge)
  // 掌面高光与明暗
  draw.line(P(576, 132), P(660, 140), P(770, 128), P(800, 160), P(720, 190), P(590, 170), close: true, fill: clay_l, stroke: none)
  draw.line(P(580, 220), P(720, 250), P(830, 252), P(812, 264), P(700, 260), P(600, 232), close: true, fill: clay_d, stroke: none)
  // 拇指（右上翘）
  draw.line(P(770, 122), P(820, 84), P(858, 70), P(876, 88), P(862, 118), P(832, 144), close: true, fill: clay, stroke: 1pt + edge)
  draw.line(P(806, 88), P(850, 74), P(864, 88), P(834, 112), close: true, fill: clay_l, stroke: none)
  // 四指（右侧，略带弧度，指尖圆）
  draw.line(P(790, 130), P(860, 122), P(886, 140), P(886, 160), P(856, 166), P(790, 168), close: true, fill: clay, stroke: 1pt + edge)
  draw.line(P(790, 170), P(862, 168), P(888, 186), P(884, 206), P(854, 210), P(790, 206), close: true, fill: clay, stroke: 1pt + edge)
  draw.line(P(786, 208), P(856, 212), P(880, 232), P(868, 250), P(840, 250), P(786, 240), close: true, fill: clay, stroke: 1pt + edge)
  draw.line(P(782, 238), P(836, 252), P(858, 272), P(842, 288), P(806, 286), P(760, 264), close: true, fill: clay_d, stroke: 1pt + edge)
  // 指缝阴影
  draw.line(P(790, 168), P(856, 166), stroke: 1pt + edge)
  draw.line(P(790, 206), P(854, 210), stroke: 1pt + edge)
  // 陶土裂纹与斑点
  for (x1, y1, x2, y2) in ((160, 120, 190, 200), (300, 140, 330, 210), (450, 150, 470, 210), (620, 180, 650, 230), (200, 80, 230, 60), (500, 180, 540, 200)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: 0.6pt + rgb("#8a6446"))
  }
  // 标签 A 636831
  draw.rect(P(396, 350), P(516, 386), fill: rgb("#eeeeea"), stroke: 0.8pt + rgb("#888888"))
  draw.content(P(456, 368), text(font: "Courier New", size: 10pt, fill: rgb("#333333"))[A 636831], anchor: "center")
})
