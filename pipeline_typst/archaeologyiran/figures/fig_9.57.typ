// =====================================================================
// 图 9.57 —— 石室墓平面与出土器物
// 原图：figures/fig_9.57.jpg（1103×753）
// 左侧虚线轮廓为墓圹范围，右侧实线为石室；中部为四块巨石封门，
// 下方叠置陶器（1–17）；右上为石/骨器（a、b、c）与圆形饰件；
// 左下指北针与 0–1 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1103
#let H = 753
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#d0d0d0")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.0pt)

#let n(x, y, s) = draw.content(P(x, y), text(size: 6.2pt)[#s], anchor: "center")
#let lab(x, y, s, sz: 8.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 墓圹虚线轮廓 =================
  draw.line(P(40, 410), P(120, 300), P(250, 130), P(390, 20), P(500, 12), P(560, 60), P(600, 160), P(640, 300), P(620, 430), P(560, 560), P(420, 640), P(260, 660), P(120, 600), P(50, 500), close: true, stroke: (paint: ink, thickness: 0.9pt, dash: (7pt, 5pt)))
  // 内实线轮廓
  draw.line(P(380, 16), P(500, 10), P(560, 60), P(600, 160), P(640, 300), P(620, 430), P(540, 560), P(420, 630), P(260, 650), P(130, 590), P(80, 500), P(140, 420), P(230, 320), P(290, 200), P(330, 100), close: true, stroke: lw)

  // ================= 中部四块巨石（封门石） =================
  // 上石
  draw.line(P(330, 230), P(392, 190), P(430, 196), P(432, 270), P(420, 330), P(370, 320), P(340, 296), close: true, fill: gray, stroke: lw)
  // 右上石
  draw.line(P(340, 300), P(430, 320), P(420, 390), P(380, 400), P(336, 370), close: true, fill: gray, stroke: lw)
  // 左上石
  draw.line(P(250, 290), P(298, 250), P(330, 270), P(336, 340), P(304, 380), P(260, 356), close: true, fill: gray, stroke: lw)
  // 下石
  draw.line(P(280, 390), P(350, 356), P(410, 388), P(398, 430), P(320, 440), close: true, fill: gray, stroke: lw)
  // 石缝深色阴影
  draw.line(P(340, 300), P(392, 330), stroke: (paint: ink, thickness: 4pt))
  draw.line(P(330, 230), P(380, 260), stroke: (paint: ink, thickness: 3pt))
  // 石块编号/尺寸
  n(390, 250, "1"); n(390, 360, "2"); n(290, 320, "3"); n(350, 410, "4")

  // ================= 右半：骨架 =================
  // 头骨
  draw.circle(P(560, 86), radius: 30 * u, fill: rgb("#e8e8e8"), stroke: lw)
  draw.circle(P(552, 88), radius: 8 * u, stroke: thin); draw.circle(P(570, 84), radius: 8 * u, stroke: thin)
  draw.line(P(550, 108), P(568, 108), stroke: lw)
  // 脊柱/肋骨
  draw.line(P(540, 112), P(530, 170), P(530, 230), P(520, 300), P(510, 360), stroke: (paint: ink, thickness: 5pt))
  for i in range(9) { draw.line(P(526 - i * 1.5, 124 + i * 10), P(498, 120 + i * 11), P(474, 130 + i * 11), stroke: lw) }
  // 上肢
  draw.line(P(520, 116), P(490, 90), P(458, 74), stroke: lw); draw.line(P(548, 124), P(510, 150), P(470, 168), stroke: lw)
  // 骨盆
  draw.line(P(500, 310), P(540, 330), P(530, 380), P(480, 370), close: true, stroke: lw, fill: rgb("#efefef"))
  // 下肢（屈肢）
  draw.line(P(490, 370), P(450, 330), P(396, 310), stroke: lw); draw.line(P(480, 380), P(440, 400), P(390, 420), stroke: lw)
  draw.line(P(450, 330), P(430, 390), stroke: lw); draw.line(P(420, 400), P(420, 440), stroke: lw)
  // 脚骨
  for i in range(5) { draw.line(P(388, 306 + i * 3), P(370, 300 + i * 4), stroke: thin) }
  // 随葬品在空中/头侧
  for (x, y, r, s) in ((490, 60, 14, "5"), (475, 90, 12, "6"), (462, 116, 15, "7"), (498, 140, 11, "8"), (470, 156, 10, "9"), (520, 42, 10, "10"), (540, 30, 12, "11")) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#f2f2f2"), stroke: thin); n(x, y, s)
  }
  // 木板/石板
  draw.line(P(450, 350), P(470, 420), P(520, 460), stroke: (paint: ink, thickness: 3pt))
  // 中下小碗
  for (x, y, r, s) in ((500, 430, 13, "12"), (530, 446, 15, "13"), (560, 460, 16, "14"), (490, 466, 12, "15"), (520, 478, 10, "16"), (542, 480, 9, "17")) {
    draw.circle(P(x, y), radius: r * u, fill: gray, stroke: thin); n(x, y, s)
  }

  // ================= 左下：叠置陶器群 =================
  for (x, y, r, s) in ((266, 520, 22, "1"), (300, 500, 20, "2"), (330, 520, 22, "3"), (360, 510, 24, "4"), (290, 560, 18, "5"), (322, 560, 22, "6"), (356, 556, 18, "7"), (384, 540, 16, "8"), (280, 600, 20, "9"), (316, 604, 24, "10"), (352, 600, 20, "11"), (384, 590, 16, "12")) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#f4f4f4"), stroke: lw); n(x, y, s)
    draw.circle(P(x, y), radius: (r - 6) * u, stroke: thin)
  }
  // 一块倾倒的罐
  draw.line(P(300, 584), P(330, 580), P(336, 610), P(306, 616), close: true, fill: gray, stroke: lw)

  // ================= 右上小件 =================
  // a：圆形石/骨器（灰褐）
  draw.circle(P(760, 90), radius: 28 * u, fill: rgb("#9a7b66"), stroke: lw)
  for i in range(8) { let a = i * 45deg; draw.line(P(760 + 6 * calc.cos(a), 90 + 6 * calc.sin(a)), P(760 + 24 * calc.cos(a), 90 + 24 * calc.sin(a)), stroke: thin) }
  lab(760, 136, "a", sz: 7.4pt)
  // c：圆形石片
  draw.circle(P(760, 190), radius: 26 * u, fill: rgb("#7f8791"), stroke: lw)
  draw.circle(P(760, 190), radius: 16 * u, stroke: thin); draw.circle(P(760, 190), radius: 6 * u, fill: ink, stroke: none)
  lab(760, 236, "c", sz: 7.4pt)
  // b：小照片（骨器/铜器）——灰褐矩形 + 横条
  draw.rect(P(880, 70), P(986, 176), fill: rgb("#b3a58c"), stroke: lw)
  draw.rect(P(892, 110), P(984, 160), fill: rgb("#e8e0c8"), stroke: thin)
  draw.line(P(902, 120), P(960, 124), stroke: (paint: ink, thickness: 3pt))
  lab(920, 84, "b", sz: 7.4pt)

  // 右侧圆形饰件摹本
  // 黑半圆
  draw.line(P(660, 300), P(684, 286), P(698, 302), P(692, 328), P(666, 330), close: true, fill: ink, stroke: none)
  // 立体三角/叶纹圆
  draw.circle(P(742, 310), radius: 24 * u, fill: rgb("#f2f2f2"), stroke: lw)
  for i in range(6) { draw.line(P(742, 310), P(742 + 22 * calc.cos(i * 60deg), 310 + 22 * calc.sin(i * 60deg)), stroke: thin) }
  draw.circle(P(742, 310), radius: 8 * u, stroke: thin)
  // 网格圆
  draw.circle(P(816, 310), radius: 28 * u, fill: rgb("#f8f8f8"), stroke: lw)
  for i in range(3) { draw.circle(P(816, 310), radius: (8 + i * 8) * u, stroke: thin) }
  for i in range(8) { let a = i * 45deg; draw.line(P(816, 310), P(816 + 27 * calc.cos(a), 310 + 27 * calc.sin(a)), stroke: thin) }
  // 小方格纹圆
  draw.circle(P(892, 310), radius: 26 * u, fill: rgb("#f8f8f8"), stroke: lw)
  for i in range(4) { for j in range(4) { draw.rect(P(876 + i * 9, 294 + j * 9), P(884 + i * 9, 302 + j * 9), stroke: thin) } }
  draw.circle(P(892, 310), radius: 6 * u, stroke: thin)
  // 比例短线 5mm
  draw.line(P(820, 346), P(900, 346), stroke: lw)
  lab(900, 360, "5mm", sz: 6.0pt)

  // 底部照片示意（右半）
  draw.rect(P(640, 530), P(1088, 730), fill: rgb("#c2b7a5"), stroke: lw)
  // 三个大罐口沿/颈部
  for (x, y, w, h) in ((700, 590, 110, 80), (800, 630, 130, 70), (900, 570, 90, 100)) {
    draw.circle(P(x, y), radius: (w * 0.5 * u, h * 0.35 * u), fill: rgb("#8d7f6a"), stroke: lw)
    draw.circle(P(x, y), radius: (w * 0.38 * u, h * 0.22 * u), fill: rgb("#b3a58c"), stroke: thin)
  }
  // 人骨/头骨
  draw.circle(P(880, 660), radius: 32 * u, fill: rgb("#d8c8a8"), stroke: lw)
  draw.circle(P(868, 660), radius: 8 * u, fill: ink, stroke: none); draw.circle(P(894, 656), radius: 8 * u, fill: ink, stroke: none)
  draw.line(P(860, 690), P(900, 700), stroke: lw)

  // 左下指北针与 0–1 m 比例尺
  draw.line(P(30, 640), P(30, 700), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(30, 640), P(22, 660), P(30, 656), P(38, 660), close: true, fill: ink, stroke: thin)
  lab(34, 626, "N", sz: 7.2pt)
  draw.line(P(60, 680), P(210, 680), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(60, 675), P(60, 685), stroke: thin); draw.line(P(210, 675), P(210, 685), stroke: thin)
  draw.content(P(60, 670), text(size: 5.8pt)[0], anchor: "center")
  draw.content(P(210, 670), text(size: 5.8pt)[1m], anchor: "center")
})