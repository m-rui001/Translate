// =====================================================================
// 图 8.17 —— 戈丁遗址 IV 期 1a2 建筑群平面（Godin IV: 1a2）
// 原图：figures/fig_8.17.jpg（636×758）
// 棕色为土坯墙，浅棕为地面/台基；建筑 3（房间 7、8）、建筑 10
// （房间 30、29）、平台 28、建筑 9（33、34）与建筑 8（24–27）；
// 附 0–10 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 636
#let H = 758
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let wall = rgb("#a9825f")
#let floor = rgb("#d8bd8d")
#let plat = rgb("#98745a")
#let thin = (paint: ink, thickness: 0.5pt)

#let poly(pts, fill: wall, stroke: thin) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill, stroke: stroke, close: true)
#let lab(x, y, s, sz: 8.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let label(x, y, s, sz: 7.2pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 圆角/异形台基
#let blob(pts, fill: rgb("#eadbc2")) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill, stroke: thin, close: true)
// 门口缺口（白色）
#let gap(x1, y1, x2, y2, th: 9) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: white, thickness: th * u * 1cm, cap: "butt"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外围发掘区轮廓（浅灰细线）
  draw.line(P(40, 130), P(120, 80), P(300, 16), P(490, 14), P(610, 30), P(622, 90), P(626, 700), P(4, 700), P(4, 200), close: true, stroke: (paint: rgb("#bbbbbb"), thickness: 0.6pt))

  // ================= 建筑 3（左侧大院落） =================
  // 外圈
  poly(((8, 165), (44, 150), (44, 310), (58, 308), (58, 176), (196, 160), (196, 182), (56, 202), (56, 300), (220, 280), (220, 188), (252, 180), (262, 367), (262, 520), (228, 526), (228, 400), (70, 430), (70, 520), (46, 524), (44, 430), (8, 430)), fill: wall)
  // 内部地面
  blob(((52, 200), (196, 180), (196, 395), (50, 420)))
  blob(((58, 432), (226, 400), (226, 512), (58, 520)))
  // 墙细节/中隔墙
  poly(((148, 334), (176, 330), (178, 462), (150, 466)), fill: floor)
  for y in (350, 380, 410, 440) { draw.line(P(152, y), P(176, y + 2), stroke: thin) }
  // 门道
  gap(148, 398, 178, 396, th: 8)
  // 小壁龛/器物
  draw.rect(P(62, 398), P(82, 420), fill: rgb("#e8e8e8"), stroke: thin); draw.rect(P(70, 404), P(78, 416), fill: rgb("#555555"), stroke: none)
  draw.rect(P(168, 178), P(192, 196), fill: rgb("#f0f0f0"), stroke: thin)
  // 编号与标签
  lab(130, 274, "8"); lab(134, 462, "7")
  label(140, 548, "建筑 3")
  // 箭头（南北）
  draw.line(P(150, 330), P(150, 474), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(150, 330), P(144, 342), P(150, 338), P(156, 342), close: true, fill: ink, stroke: thin)
  draw.line(P(150, 474), P(144, 462), P(150, 466), P(156, 462), close: true, fill: ink, stroke: thin)

  // ================= 建筑 10（上部） =================
  poly(((282, 62), (298, 56), (298, 96), (330, 96), (330, 44), (348, 44), (348, 96), (468, 96), (468, 120), (486, 120), (486, 180), (470, 180), (470, 120), (348, 120), (348, 76), (330, 76), (330, 120), (298, 120), (298, 140), (278, 140), (278, 90)), fill: wall)
  // 灰色地面
  blob(((288, 76), (328, 76), (328, 126), (288, 126)), fill: floor)
  for i in range(4) { draw.line(P(292, 88 + i * 9), P(324, 88 + i * 9), stroke: thin) }
  // 圆圈虚线（柱/树）
  draw.circle(P(366, 116), radius: 18 * u, stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  draw.circle(P(342, 146), radius: 14 * u, stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  label(430, 156, "30")
  label(370, 184, "建筑 10")
  // 小器物
  draw.circle(P(366, 104), radius: 6 * u, fill: rgb("#666666"), stroke: thin)
  draw.circle(P(342, 158), radius: 5 * u, fill: rgb("#dddddd"), stroke: thin)

  // ================= 房间 29 / floor =================
  draw.rect(P(270, 154), P(336, 190), fill: rgb("#f4f4f4"), stroke: thin)
  label(302, 172, "地面")
  label(266, 204, "29", sz: 8.0pt)
  // 两个小器座/罐
  draw.line(P(310, 200), P(314, 216), P(326, 216), P(330, 200), close: true, stroke: thin, fill: rgb("#e8e8e8"))
  draw.line(P(338, 198), P(342, 214), P(354, 214), P(358, 198), close: true, stroke: thin, fill: rgb("#e8e8e8"))

  // ================= 平台 28 =================
  poly(((268, 228), (318, 228), (486, 240), (504, 360), (464, 410), (430, 404), (280, 344), (268, 300), (290, 300), (290, 270), (268, 270)), fill: plat)
  label(360, 320, "平台 28")
  // 台阶/小方块在平台西侧
  for i in range(3) { draw.rect(P(272 + i * 10, 234 + i * 2), P(300 + i * 10, 252 + i * 2), fill: rgb("#f0e0c8"), stroke: thin) }

  // ================= 建筑 9（右侧） =================
  // 33/34 房间
  poly(((510, 160), (612, 160), (612, 190), (530, 190), (530, 224), (612, 224), (612, 252), (510, 252), (500, 248), (500, 174)), fill: wall)
  blob(((516, 174), (530, 174), (530, 190), (610, 190), (610, 224), (530, 224), (530, 246), (516, 246)))
  label(560, 178, "33"); label(560, 242, "34")
  // 小器物
  for (x, y, w, h) in ((538, 186, 22, 36), (566, 196, 16, 12), (590, 186, 14, 12), (580, 204, 22, 10)) { draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#e8e8e8"), stroke: thin) }
  // 下方另一段墙
  poly(((512, 300), (620, 300), (620, 316), (532, 316), (532, 344), (612, 344), (612, 360), (512, 360), (500, 350), (500, 310)), fill: wall)
  label(560, 390, "建筑 9")
  draw.circle(P(520, 320), radius: 7 * u, fill: rgb("#666666"), stroke: thin)

  // ================= 建筑 8（右下） =================
  // 24、25、26、27 房间
  poly(((264, 380), (362, 380), (448, 420), (470, 450), (458, 470), (466, 500), (446, 526), (420, 524), (410, 500), (346, 460), (300, 500), (292, 530), (270, 540), (248, 520), (238, 486), (250, 448), (264, 418)), fill: wall)
  blob(((278, 392), (358, 392), (430, 426), (452, 452), (444, 464), (450, 492), (436, 510), (424, 504), (410, 478), (332, 438), (282, 470), (268, 500), (262, 486), (266, 430)))
  // 内部隔墙
  draw.line(P(310, 400), P(326, 460), stroke: (paint: wall, thickness: 3.2pt))
  draw.line(P(360, 408), P(378, 480), stroke: (paint: wall, thickness: 3.2pt))
  label(315, 418, "25"); label(390, 452, "26"); label(430, 424, "27"); label(350, 492, "24")
  label(340, 556, "建筑 8")
  // 左侧小台阶
  for i in range(4) { draw.rect(P(256, 500 + i * 10), P(280, 508 + i * 10), fill: rgb("#f0e0c8"), stroke: thin) }
  // 小器物
  for (x, y) in ((250, 492), (262, 504), (246, 512)) { draw.rect(P(x, y), P(x + 9, y + 7), fill: rgb("#555555"), stroke: none) }

  // ================= 标题与比例尺 =================
  draw.content(P(70, 676), text(size: 17pt)[Godin IV: 1a2], anchor: "west")
  // 比例尺 0 5 10 m
  draw.line(P(370, 750), P(590, 750), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(370, 744), P(370, 756), stroke: thin); draw.line(P(480, 744), P(480, 756), stroke: thin); draw.line(P(590, 744), P(590, 756), stroke: thin)
  draw.content(P(370, 740), text(size: 6.2pt)[0], anchor: "center")
  draw.content(P(480, 740), text(size: 6.2pt)[5], anchor: "center")
  draw.content(P(590, 740), text(size: 6.2pt)[10 m], anchor: "center")
})