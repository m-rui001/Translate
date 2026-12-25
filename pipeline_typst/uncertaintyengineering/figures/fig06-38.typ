// =====================================================================
// 图 6.38 —— 泵-水箱-阀门-传感器试验台架示意图
// 原图：figures/fig06-38.png（871×495）
// 说明：控制柜/显示器/泵/水箱(1)(2)/控制阀(1)(2)/温度与压力传感器、
//       525 mm 高度尺寸；以灰度色块与黑色线框示意原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 495
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let line2(a, b, t: 1pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let rect(x0, y0, x1, y1, fill: white, t: 1pt, paint: black) = draw.rect(
  P(x0, y0), P(x1, y1), fill: fill, stroke: st(t, paint),
)
#let pipe(a, b, t: 4pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, rgb("#b8b8b8")))
#let pipe2(a, b, c, t: 4pt) = draw.line(P(..a), P(..b), P(..c), stroke: st(t, rgb("#b8b8b8")))
#let leader(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(1pt, black))
#let gray = rgb("#9a9a9a")
#let dgray = rgb("#6f6f6f")
#let lgray = rgb("#c8c8c8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 地面 ============
  draw.line(P(20, 470), P(860, 470), stroke: st(1.5pt, black))

  // ============ 左侧工作台 + 显示器 ============
  // 桌腿
  for x0 in (48, 178) {
    rect(x0, 265, x0 + 10, 470, fill: rgb("#e8e8e8"), t: 1pt)
  }
  rect(48, 255, 188, 268, fill: white, t: 1.2pt)
  // 显示器
  rect(108, 230, 212, 258, fill: rgb("#d8d8d8"), t: 1.2pt)
  rect(120, 234, 200, 254, fill: rgb("#a8a8a8"), t: 0.8pt)
  rect(150, 258, 172, 268, fill: rgb("#888888"), t: 1pt)
  // 台下黑色机箱
  rect(68, 320, 138, 378, fill: rgb("#222222"), t: 1pt)
  // 柜下灰色挡板
  rect(62, 385, 176, 470, fill: gray, t: 1pt)

  // ============ 控制柜（立式灰色机柜） ============
  rect(193, 160, 258, 350, fill: rgb("#d8d8d8"), t: 1.2pt)
  rect(246, 175, 252, 230, fill: rgb("#b0b0b0"), t: 0.8pt)
  line2((193, 350), (193, 470), t: 1.2pt)
  line2((258, 350), (258, 470), t: 1.2pt)
  rect(205, 350, 246, 360, fill: rgb("#cccccc"), t: 1pt)
  // 柜内引出的细线
  draw.line(P(220, 290), P(190, 360), P(160, 360), stroke: st(1pt, black))
  line2((260, 360), (300, 360), t: 1.5pt, paint: rgb("#888888"))

  // ============ 泵（地面小装置，中部偏左） ============
  rect(288, 448, 398, 466, fill: rgb("#c0c0c0"), t: 1pt)
  rect(330, 436, 366, 448, fill: dgray, t: 1pt)
  rect(300, 440, 326, 450, fill: gray, t: 0.8pt)
  for k in range(3) {
    draw.circle(P(378 + k * 8, 456), radius: 3 * u, fill: white, stroke: st(0.8pt, black))
  }
  // 泵到中部管路的细管
  draw.line(P(398, 450), P(430, 450), P(430, 360), P(455, 360), stroke: st(1.5pt, rgb("#999999")))

  // ============ 中部框架与水箱(1) ============
  // 主管道（顶部水平，灰色粗管）
  pipe((425, 272), (800, 272), t: 6pt)
  // 立柱
  for x0 in (430, 560, 690, 780) {
    rect(x0, 280, x0 + 8, 470, fill: rgb("#e0e0e0"), t: 1pt)
  }
  rect(425, 280, 562, 288, fill: white, t: 1pt)
  rect(425, 432, 845, 442, fill: white, t: 1pt)
  // 水箱 1（左大箱，底部深色）
  rect(434, 300, 560, 432, fill: rgb("#efefef"), t: 1pt)
  rect(440, 392, 548, 432, fill: rgb("#444444"), t: 1pt)
  rect(450, 300, 452, 392, fill: rgb("#cccccc"), t: 0.6pt)
  // 水箱 1 上的细管
  draw.line(P(480, 300), P(480, 250), P(560, 250), P(560, 272), stroke: st(2pt, rgb("#b0b0b0")))
  // 水箱 1 右侧的泵/阀小件
  rect(640, 388, 680, 432, fill: rgb("#3a3a3a"), t: 1pt)
  // 左侧竖直管连回泵
  pipe((440, 360), (440, 450), t: 4pt)
  pipe((440, 450), (398, 450), t: 4pt)

  // ============ 控制阀 (1) ============
  rect(492, 248, 516, 270, fill: rgb("#ececec"), t: 1.2pt)
  rect(498, 232, 510, 248, fill: rgb("#d0d0d0"), t: 1pt)
  rect(490, 228, 518, 234, fill: dgray, t: 1pt)
  draw.circle(P(504, 259), radius: 8 * u, fill: white, stroke: st(1pt, black))

  // ============ 控制阀 (2) ============
  rect(652, 250, 672, 270, fill: rgb("#ececec"), t: 1.2pt)
  rect(657, 236, 667, 250, fill: rgb("#d0d0d0"), t: 1pt)
  rect(650, 232, 674, 238, fill: dgray, t: 1pt)
  draw.circle(P(662, 260), radius: 6 * u, fill: white, stroke: st(1pt, black))

  // ============ 温度传感器（水箱1 左侧接口处） ============
  rect(455, 282, 468, 300, fill: rgb("#cccccc"), t: 1pt)
  draw.circle(P(461, 291), radius: 4 * u, fill: white, stroke: st(0.9pt, black))

  // ============ 水箱 (2)（右侧高塔） ============
  rect(760, 62, 818, 272, fill: rgb("#d8d8d8"), t: 1.2pt)
  rect(768, 75, 810, 255, fill: rgb("#c0c0c0"), t: 0.8pt)
  // 顶部弯管
  draw.line(P(785, 62), P(785, 42), P(800, 42), P(800, 62), stroke: st(3pt, rgb("#aaaaaa")))
  // 底部连接与细管
  pipe((818, 250), (840, 250), t: 4pt)
  draw.line(P(818, 250), P(840, 250), P(840, 360), P(800, 360), stroke: st(2pt, rgb("#999999")))
  line2((818, 240), (845, 240), t: 2pt, paint: rgb("#888888"))

  // ============ 压力传感器（两表） ============
  for cx in (786, 812) {
    draw.circle(P(cx, 232), radius: 11 * u, fill: white, stroke: st(1.2pt, black))
    draw.circle(P(cx, 232), radius: 7 * u, fill: rgb("#e8e8e8"), stroke: st(0.8pt, black))
    draw.line(P(cx, 232), P(cx + 5, 226), stroke: st(0.9pt, black))
  }
  draw.line(P(786, 243), P(786, 268), stroke: st(1.5pt, black))
  draw.line(P(812, 243), P(812, 268), stroke: st(1.5pt, black))
  rect(790, 262, 808, 272, fill: dgray, t: 0.8pt)

  // ============ 525 mm 尺寸标注 ============
  draw.line(P(28, 275), P(28, 470), stroke: st(1pt, black),
    mark: (start: "stealth", end: "stealth", fill: black, scale: 0.45))
  draw.line(P(24, 275), P(48, 275), stroke: st(0.8pt, black))
  draw.line(P(24, 470), P(48, 470), stroke: st(0.8pt, black))
  draw.content(P(16, 372), text(size: 14pt, rotate(-90deg, reflow: true)[525 mm]), anchor: "center", padding: 0pt)

  // ============ 文字标签与引线 ============
  txt(192, 58, [控制柜], size: 15pt)
  leader((200, 66), (230, 210))

  txt(422, 58, [控制], size: 15pt)
  txt(422, 86, [阀], size: 15pt)
  txt(464, 86, [（1）], size: 15pt)
  leader((444, 96), (488, 244))

  txt(648, 80, [水], size: 15pt)
  txt(648, 108, [水箱], size: 15pt)
  txt(706, 108, [（1）], size: 15pt)
  leader((676, 116), (560, 286))

  txt(700, 214, [控制], size: 15pt)
  txt(700, 242, [阀（2）], size: 15pt)
  leader((708, 228), (664, 240))

  txt(408, 202, [温度], size: 15pt)
  txt(408, 230, [传感器], size: 15pt)
  leader((444, 238), (462, 288))

  txt(318, 298, [泵], size: 15pt)
  leader((332, 304), (340, 432))

  txt(672, 18, [水], size: 15pt)
  txt(672, 46, [水箱], size: 15pt)
  txt(736, 46, [（2）], size: 15pt)
  leader((790, 54), (760, 108))

  txt(810, 12, [压力], size: 15pt)
  txt(810, 40, [传感器], size: 15pt)
  leader((814, 48), (812, 218))
})
