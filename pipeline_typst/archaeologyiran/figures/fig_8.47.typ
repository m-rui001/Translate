// =====================================================================
// 图 8.47 —— 工具与墓葬平剖面
// 原图：figures/fig_8.47.jpg（751×382）
// 上半为凿、锤、锯、刀等工具与骨骼线图；右上为 Burial 10 平面；
// 右下为墓葬剖面及 Burial 6；附 0–6 cm 比例尺与方向箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 751
#let H = 382
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.0pt)

#let lab(x, y, s, sz: 7.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排工具 =================
  // 1: 宽刃凿（竖置）
  draw.line(P(50, 14), P(62, 14), P(64, 58), P(54, 74), P(46, 58), close: true, stroke: lw, fill: rgb("#f0f0f0"))
  draw.line(P(51, 20), P(60, 20), stroke: thin)
  lab(34, 42, "1")
  // 2: 锤/石锤
  draw.line(P(110, 16), P(148, 14), P(150, 38), P(112, 40), close: true, stroke: lw, fill: rgb("#e8e8e8"))
  draw.rect(P(120, 40), P(140, 44), stroke: thin)
  lab(128, 54, "2")
  // 3: 骨器/尖状器
  draw.line(P(185, 10), P(195, 16), P(202, 60), P(192, 66), P(186, 44), close: true, stroke: lw)
  lab(214, 36, "3")
  // 4: 锯/刀
  draw.line(P(232, 16), P(300, 22), P(302, 34), P(234, 30), close: true, stroke: lw)
  for x in range(0, 11) { draw.line(P(238 + x * 5.5, 30), P(238 + x * 5.5, 35), stroke: thin) }
  lab(268, 44, "4")
  // 5: 长刀
  draw.line(P(320, 18), P(350, 10), P(420, 16), P(422, 30), P(350, 34), P(322, 32), close: true, stroke: lw)
  lab(372, 44, "5")
  // 6: 骨锥
  draw.line(P(450, 12), P(458, 14), P(455, 44), P(446, 62), P(444, 44), close: true, stroke: lw)
  lab(462, 38, "6")
  // 7: 骨镞
  draw.line(P(500, 16), P(510, 40), P(504, 62), P(498, 40), close: true, stroke: lw)
  lab(516, 38, "7")
  // 8: 骨针/尖
  draw.line(P(548, 10), P(556, 14), P(552, 62), P(546, 66), P(544, 34), close: true, stroke: lw)
  lab(562, 38, "8")
  // 9: 小型骨片
  draw.line(P(590, 20), P(612, 16), P(620, 30), P(604, 42), P(588, 34), close: true, stroke: lw)
  lab(630, 30, "9")
  // 10: 骨片
  draw.line(P(660, 16), P(692, 12), P(698, 26), P(674, 38), P(658, 30), close: true, stroke: lw)
  lab(706, 24, "10")
  // 11: 骨器
  draw.line(P(710, 44), P(722, 42), P(724, 70), P(714, 74), close: true, stroke: lw)
  lab(696, 58, "11")
  // 工具说明与比例尺
  draw.content(P(400, 78), text(size: 7.2pt)[Tools], anchor: "center")
  for (i, s) in ((0, "0"), (1, "2"), (2, "4"), (3, "6")) {
    draw.rect(P(300 + i * 20, 92), P(320 + i * 20, 95), fill: if calc.even(i) { ink } else { white }, stroke: thin)
    draw.content(P(300 + i * 20, 88), text(size: 5.8pt)[#s], anchor: "center")
  }
  draw.content(P(372, 98), text(size: 6.2pt)[cm], anchor: "west")

  // ================= 右上：Burial 10 平面 =================
  // 墓坑轮廓（椭圆）
  draw.circle(P(610, 160), radius: (118 * u, 62 * u), stroke: lw)
  // 人骨：头骨在图右，脊柱向左下延伸
  draw.circle(P(708, 140), radius: 14 * u, stroke: lw, fill: rgb("#f4f4f4"))
  draw.line(P(696, 136), P(706, 146), stroke: thin); draw.line(P(706, 136), P(696, 146), stroke: thin)
  draw.circle(P(700, 138), radius: 3 * u, fill: ink, stroke: none)
  // 肋骨/脊柱
  draw.line(P(690, 150), P(650, 170), P(600, 182), stroke: lw)
  for i in range(0, 9) { draw.line(P(684 - i * 8, 150 + i * 3), P(676 - i * 8, 164 + i * 3), stroke: thin) }
  // 四肢长骨
  draw.line(P(650, 170), P(620, 150), P(590, 140), stroke: lw)
  draw.line(P(648, 176), P(616, 190), P(586, 200), stroke: lw)
  draw.line(P(600, 182), P(570, 164), P(548, 150), stroke: lw)
  draw.line(P(600, 188), P(568, 210), P(540, 214), stroke: lw)
  // 随葬品（圆形/罐）
  draw.circle(P(610, 100), radius: 14 * u, stroke: lw); draw.circle(P(610, 100), radius: 9 * u, stroke: thin)
  draw.circle(P(648, 110), radius: 10 * u, stroke: lw)
  draw.circle(P(540, 130), radius: 16 * u, stroke: lw)
  draw.circle(P(538, 132), radius: 10 * u, stroke: thin)
  draw.circle(P(568, 240), radius: 9 * u, stroke: lw)
  draw.circle(P(700, 220), radius: 12 * u, stroke: lw)
  draw.circle(P(705, 222), radius: 6 * u, stroke: thin)
  // 编号
  for (x, y, s) in ((610, 86, "1"), (640, 134, "2"), (544, 160, "3"), (580, 252, "4"), (712, 240, "5"), (694, 200, "6"), (666, 150, "7"), (720, 160, "8"), (646, 190, "9"), (590, 170, "10"), (558, 106, "11"), (668, 104, "12"), (566, 186, "13"), (622, 202, "14"), (590, 204, "15"), (530, 260, "16"), (484, 270, "17"), (500, 220, "18"), (604, 220, "19"), (554, 204, "20")) {
    lab(x, y, s, sz: 6.2pt)
  }
  // 平面标题与比例尺
  draw.content(P(610, 76), text(size: 7.2pt)[墓葬 10], anchor: "center")
  for (i, s) in ((0, "0"), (1, "2"), (2, "4"), (3, "6")) {
    draw.rect(P(520 + i * 20, 274), P(540 + i * 20, 277), fill: if calc.even(i) { ink } else { white }, stroke: thin)
    draw.content(P(520 + i * 20, 270), text(size: 5.6pt)[#s], anchor: "center")
  }
  draw.content(P(592, 279), text(size: 6.0pt)[cm], anchor: "west")

  // ================= 下方： Burial 6 与剖面 =================
  // 剖面层线
  draw.line(P(20, 318), P(270, 318), stroke: lw)
  draw.line(P(20, 362), P(300, 362), stroke: lw)
  draw.line(P(270, 318), P(280, 340), P(300, 362), stroke: thin)
  // 墓坑剖面：坑口、填土、人骨
  draw.line(P(20, 318), P(52, 330), P(88, 344), P(110, 356), P(110, 362), stroke: lw)
  draw.line(P(52, 330), P(60, 344), P(70, 362), stroke: thin)
  draw.line(P(88, 344), P(96, 352), stroke: thin)
  // Burial 6 文字与箭头
  draw.content(P(70, 304), text(size: 7.0pt)[墓葬 6], anchor: "center")
  // 方向箭头
  draw.line(P(200, 352), P(200, 324), stroke: lw)
  draw.line(P(200, 324), P(194, 336), P(200, 332), P(206, 336), close: true, fill: ink, stroke: thin)
  draw.content(P(200, 316), text(size: 6.6pt)[N], anchor: "center")
  draw.line(P(232, 340), P(232, 360), stroke: lw)
  draw.line(P(232, 360), P(226, 350), P(232, 354), P(238, 350), close: true, fill: ink, stroke: thin)
  draw.content(P(232, 372), text(size: 6.6pt)[S], anchor: "center")
})