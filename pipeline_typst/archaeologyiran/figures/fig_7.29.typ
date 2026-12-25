// =====================================================================
// 图 7.29 —— 五个遗址的彩陶对比（Tepe Yahya、Kunar Sandal、Tepe Bampur、
//             Kech-Makran、Shahr-i Sokhta，编号 1–15）
// 原图：figures/fig_7.29.jpg（1055×626）
// 说明：1–3 为 Tepe Yahya 残片线图（Yahya 1267、0430、1401）；4、5 为
//       Kunar Sandal 彩陶照片（红/褐/米黄 + 黑纹，矢量示意）；6–9 为
//       Tepe Bampur 线图；10–12 为 Kech-Makran 线图（12 为高大罐）；13–15 为
//       Shahr-i Sokhta 线图。线图均按原图剖面：左壁粗黑、右半绘纹样带
//       （三角、人字、菱格、斜线、拱形鳞纹等）；底部 0–5–10 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 626
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let red = rgb("#9a4a3c")
#let brown = rgb("#6e5a3a")
#let tan = rgb("#d8c29c")
#let ln = (paint: ink, thickness: 0.8pt)
#let med = (paint: ink, thickness: 1.3pt)
#let thick = (paint: ink, thickness: 2.4pt)
#let thin = (paint: ink, thickness: 0.5pt)

#let title(x, y, s) = draw.content(P(x, y), text(size: 10pt)[#s], anchor: "center")
#let num(x, y, s) = draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")

// 三角形纹带（交错三角，n 个）
#let tri_band(x0, x1, y0, y1, n: 5) = {
  for k in range(n) {
    let xa = x0 + (x1 - x0) * k / n
    let xb = x0 + (x1 - x0) * (k + 1) / n
    let xm = (xa + xb) / 2
    if calc.even(k) {
      draw.line(P(xa, y1), P(xm, y0), P(xb, y1), close: true, fill: ink, stroke: none)
    } else {
      draw.line(P(xa, y0), P(xm, y1), P(xb, y0), close: true, stroke: (paint: ink, thickness: 0.8pt))
    }
  }
}
// 人字/锯齿纹带
#let zig_band(x0, x1, y0, y1, n: 5, th: 1.6) = {
  let pts = ()
  for k in range(n * 2 + 1) {
    let x = x0 + (x1 - x0) * k / (n * 2)
    let y = if calc.even(k) { y0 } else { y1 }
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: th * 1pt))
}
// 竖条纹带
#let vert_band(x0, x1, y0, y1, n: 6, th: 1.2) = {
  for k in range(n) {
    let x = x0 + (x1 - x0) * (k + 0.5) / n
    draw.line(P(x, y0), P(x, y1), stroke: (paint: ink, thickness: th * 1pt))
  }
}
// 斜线带
#let hatch_band(x0, x1, y0, y1, n: 7, dir: 1) = {
  for k in range(n) {
    let t = (k + 0.5) / n
    let x = x0 + (x1 - x0) * t
    if dir > 0 {
      draw.line(P(x - (y1 - y0) * 0.4, y0), P(x, y1), stroke: (paint: ink, thickness: 0.9pt))
    } else {
      draw.line(P(x, y0), P(x - (y1 - y0) * 0.4, y1), stroke: (paint: ink, thickness: 0.9pt))
    }
  }
}
// 菱格纹带
#let diam_band(x0, x1, y0, y1, n: 4) = {
  for k in range(n) {
    let xm = x0 + (x1 - x0) * (k + 0.5) / n
    let hw = (x1 - x0) / n / 2
    let ym = (y0 + y1) / 2
    draw.line(P(xm - hw, ym), P(xm, y0), P(xm + hw, ym), P(xm, y1), close: true,
      stroke: (paint: ink, thickness: 1pt))
    draw.line(P(xm - hw * 0.5, ym), P(xm, y0 + (ym - y0) * 0.5), P(xm + hw * 0.5, ym),
      P(xm, y1 - (y1 - ym) * 0.5), close: true, fill: ink, stroke: none)
  }
}
// 拱形鳞纹带
#let arch_band(x0, x1, y0, y1, n: 4) = {
  for k in range(n) {
    let xm = x0 + (x1 - x0) * (k + 0.5) / n
    let hw = (x1 - x0) / n / 2
    draw.hobby(P(xm - hw, y1), P(xm - hw * 0.7, y0 + (y1 - y0) * 0.3), P(xm, y0),
      P(xm + hw * 0.7, y0 + (y1 - y0) * 0.3), P(xm + hw, y1), stroke: (paint: ink, thickness: 1.8pt))
    draw.hobby(P(xm - hw * 0.5, y1), P(xm, y0 + (y1 - y0) * 0.55), P(xm + hw * 0.5, y1),
      stroke: (paint: ink, thickness: 1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 栏标题 =================
  title(52, 16, "泰佩·叶海亚")
  title(232, 16, "Kunar sandal")
  title(420, 16, "泰佩·班普尔")
  title(602, 16, "Kech-Makran")
  title(880, 16, "沙赫里·索赫塔")

  // ================= 1：Yahya 1267（敞口碗残片） =================
  draw.line(P(18, 52), P(40, 48), P(70, 54), P(96, 62), P(104, 74), P(84, 80), P(54, 78),
    P(22, 72), close: true, fill: white, stroke: ln)
  zig_band(38, 96, 60, 68, n: 5, th: 1.4)
  // 左壁粗黑
  draw.line(P(18, 52), P(22, 72), P(32, 76), stroke: thick)
  num(68, 100, "1: Yahya 1267")

  // ================= 2：Yahya 0430（碗残片） =================
  draw.line(P(18, 146), P(48, 140), P(88, 148), P(122, 160), P(126, 178), P(94, 186),
    P(48, 184), P(20, 176), close: true, fill: white, stroke: ln)
  // 上带：交叉斜线
  hatch_band(54, 118, 148, 164, n: 8, dir: 1)
  hatch_band(54, 118, 148, 164, n: 8, dir: -1)
  // 下带：垂直支脚
  vert_band(60, 112, 168, 182, n: 6, th: 1.4)
  draw.line(P(18, 146), P(20, 176), P(40, 182), stroke: thick)
  num(84, 204, "2: Yahya 0430")

  // ================= 3：Yahya 1401（锥形杯残片） =================
  draw.line(P(24, 236), P(44, 244), P(66, 288), P(70, 306), P(52, 302), P(30, 280),
    P(18, 252), close: true, fill: white, stroke: ln)
  // 上三角 + 下黑竖带
  draw.line(P(34, 252), P(46, 268), P(54, 262), close: true, fill: ink, stroke: none)
  vert_band(40, 64, 272, 298, n: 4, th: 1.6)
  draw.line(P(24, 236), P(30, 280), stroke: thick)
  num(76, 322, "3: Yahya 1401")

  // ================= 4：Kunar Sandal 罐（照片示意） =================
  // 罐体：小口、圆肩、鼓腹、平底
  draw.line(P(206, 54), P(252, 50), P(258, 70), P(292, 86), P(304, 124), P(298, 170),
    P(272, 196), P(224, 200), P(190, 180), P(172, 136), P(180, 94), P(202, 72), close: true,
    fill: tan, stroke: rgb("#5a4a30"))
  // 口沿黑
  draw.line(P(206, 54), P(252, 50), P(258, 66), P(204, 70), close: true, fill: rgb("#2a2a2a"), stroke: none)
  // 肩部三角带（黑）
  tri_band(188, 292, 84, 104, n: 7)
  // 腹部人字/菱格带
  draw.line(P(176, 110), P(296, 110), stroke: (paint: ink, thickness: 2pt))
  zig_band(182, 292, 118, 136, n: 6, th: 2)
  diam_band(184, 288, 142, 168, n: 5)
  // 底部黑带
  draw.line(P(188, 184), P(212, 198), P(250, 200), P(278, 190), stroke: (paint: ink, thickness: 4pt))
  // 陶色渐变（红褐阴影）
  draw.line(P(180, 130), P(196, 176), P(220, 194), P(210, 150), close: true, fill: rgb("#8a5a3c"), stroke: none)
  num(228, 218, "4")

  // ================= 5：Kunar Sandal 钵（照片示意） =================
  draw.line(P(170, 254), P(224, 240), P(280, 246), P(306, 272), P(300, 330), P(272, 366),
    P(220, 380), P(178, 364), P(164, 320), close: true, fill: rgb("#c8a878"), stroke: rgb("#6a5a3a"))
  // 上方黑口沿
  draw.line(P(170, 254), P(224, 240), P(280, 246), P(306, 272), stroke: (paint: ink, thickness: 5pt))
  // 腹部交错迷宫纹（黑/红）
  for k in range(4) {
    let y = 282 + k * 18
    zig_band(176, 298, y, y + 14, n: 6, th: 2.4)
    zig_band(180, 294, y + 6, y + 18, n: 6, th: 1.6)
  }
  // 红褐竖斑
  for (bx, by) in ((196, 280), (244, 276), (276, 300), (210, 340), (260, 344)) {
    draw.line(P(bx, by), P(bx + 12, by + 4), P(bx + 6, by + 22), close: true, fill: rgb("#9a4a36"), stroke: none)
  }
  // 底部暗色
  draw.line(P(176, 356), P(220, 374), P(270, 362), P(296, 334), stroke: (paint: rgb("#4a3a24"), thickness: 5pt))
  num(234, 398, "5")

  // ================= 6：Tepe Bampur（小罐） =================
  draw.line(P(392, 62), P(420, 56), P(452, 58), P(464, 66), P(458, 82), P(470, 100),
    P(474, 146), P(456, 164), P(410, 166), P(394, 148), P(396, 102), P(388, 84), close: true,
    fill: white, stroke: ln)
  // 口沿黑带
  draw.rect(P(392, 60), P(462, 70), fill: ink, stroke: none)
  // 竖三角纹带
  tri_band(402, 462, 84, 108, n: 5)
  // 中横带与竖划
  draw.line(P(398, 118), P(470, 118), stroke: (paint: ink, thickness: 2pt))
  vert_band(404, 468, 124, 148, n: 7, th: 1.4)
  // 底部黑块
  draw.line(P(398, 150), P(414, 162), P(454, 162), P(472, 148), stroke: (paint: ink, thickness: 4pt))
  draw.line(P(392, 62), P(394, 148), stroke: thick)
  num(428, 180, "6")

  // ================= 7：Tepe Bampur（浅碗） =================
  draw.line(P(380, 198), P(420, 190), P(464, 194), P(492, 208), P(488, 232), P(462, 244),
    P(414, 244), P(386, 232), close: true, fill: white, stroke: ln)
  hatch_band(408, 482, 202, 220, n: 6, dir: 1)
  hatch_band(408, 482, 202, 220, n: 6, dir: -1)
  tri_band(414, 478, 224, 240, n: 5)
  draw.line(P(380, 198), P(384, 230), P(400, 240), stroke: thick)
  num(430, 262, "7")

  // ================= 8：Tepe Bampur（碗，黑底） =================
  draw.line(P(384, 290), P(420, 282), P(466, 286), P(494, 300), P(488, 330), P(456, 348),
    P(412, 348), P(390, 332), close: true, fill: white, stroke: ln)
  zig_band(406, 482, 300, 322, n: 6, th: 2.4)
  zig_band(410, 478, 310, 332, n: 6, th: 1.6)
  // 底部黑色厚带
  draw.line(P(390, 330), P(412, 344), P(456, 344), P(488, 328), stroke: (paint: ink, thickness: 9pt))
  draw.line(P(384, 290), P(388, 334), P(404, 346), stroke: thick)
  num(430, 368, "8")

  // ================= 9：Tepe Bampur（碗，大三角带） =================
  draw.line(P(384, 400), P(420, 392), P(466, 396), P(494, 408), P(488, 432), P(458, 444),
    P(412, 444), P(390, 432), close: true, fill: white, stroke: ln)
  tri_band(404, 480, 402, 434, n: 5)
  draw.line(P(390, 426), P(414, 440), P(458, 440), P(490, 426), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(384, 400), P(390, 432), P(404, 442), stroke: thick)
  num(430, 456, "9")

  // ================= 10：Kech-Makran（小罐） =================
  draw.line(P(566, 58), P(600, 54), P(632, 56), P(644, 64), P(638, 82), P(650, 100),
    P(654, 148), P(636, 166), P(588, 168), P(570, 150), P(574, 102), P(562, 82), close: true,
    fill: white, stroke: ln)
  draw.rect(P(566, 56), P(642, 66), fill: ink, stroke: none)
  // 菱形/人字带
  zig_band(576, 648, 76, 96, n: 5, th: 2.2)
  diam_band(580, 644, 100, 132, n: 3)
  vert_band(584, 640, 138, 156, n: 7, th: 1.4)
  draw.line(P(574, 154), P(592, 164), P(632, 164), P(650, 152), stroke: (paint: ink, thickness: 4pt))
  draw.line(P(566, 58), P(570, 150), stroke: thick)
  num(606, 184, "10")

  // ================= 11：Kech-Makran（中罐） =================
  draw.line(P(578, 196), P(612, 192), P(640, 196), P(648, 208), P(644, 224), P(660, 250),
    P(666, 310), P(648, 342), P(596, 346), P(574, 326), P(578, 260), P(564, 228), close: true,
    fill: white, stroke: ln)
  draw.rect(P(578, 194), P(646, 206), fill: ink, stroke: none)
  // 横带 + 斜线箭纹（中段）
  draw.line(P(572, 224), P(652, 224), stroke: (paint: ink, thickness: 3pt))
  hatch_band(586, 654, 232, 264, n: 5, dir: 1)
  // 大三角形纹块
  draw.line(P(590, 270), P(654, 270), P(610, 328), close: true, stroke: (paint: ink, thickness: 2pt))
  hatch_band(598, 646, 278, 316, n: 4, dir: -1)
  draw.line(P(590, 286), P(604, 330), stroke: (paint: ink, thickness: 3pt))
  // 尖角三角
  draw.line(P(642, 272), P(656, 290), P(648, 312), close: true, stroke: (paint: ink, thickness: 1.6pt))
  // 底部黑带
  draw.line(P(580, 330), P(600, 344), P(640, 340), P(660, 320), stroke: (paint: ink, thickness: 5pt))
  draw.line(P(578, 196), P(574, 326), P(590, 342), stroke: thick)
  num(604, 360, "11")

  // ================= 12：Kech-Makran（高大罐） =================
  draw.line(P(598, 380), P(636, 376), P(666, 380), P(674, 392), P(670, 410), P(690, 440),
    P(698, 520), P(680, 570), P(620, 580), P(588, 562), P(578, 500), P(584, 430), P(578, 410), close: true,
    fill: white, stroke: ln)
  // 口沿黑
  draw.rect(P(600, 378), P(672, 390), fill: ink, stroke: none)
  // 肩部：横向黑带 + 人字 + 圆点/竖划
  draw.line(P(592, 404), P(676, 404), stroke: (paint: ink, thickness: 3pt))
  zig_band(596, 686, 410, 424, n: 6, th: 2)
  draw.line(P(588, 430), P(690, 430), stroke: (paint: ink, thickness: 2pt))
  // 竖划带
  vert_band(596, 688, 436, 456, n: 10, th: 1.6)
  draw.line(P(592, 460), P(690, 460), stroke: (paint: ink, thickness: 2pt))
  // 菱格/交叉带
  diam_band(592, 690, 466, 496, n: 4)
  draw.line(P(586, 500), P(692, 500), stroke: (paint: ink, thickness: 2pt))
  // 三角带 + 底部横带
  tri_band(590, 692, 506, 532, n: 5)
  draw.line(P(586, 536), P(694, 536), stroke: (paint: ink, thickness: 2pt))
  zig_band(590, 692, 544, 562, n: 6, th: 2)
  // 底部黑厚重带
  draw.line(P(590, 562), P(618, 578), P(660, 576), P(690, 558), stroke: (paint: ink, thickness: 8pt))
  draw.line(P(598, 380), P(578, 410), P(578, 500), P(588, 562), stroke: thick)
  num(604, 596, "12")

  // ================= 13：Shahr-i Sokhta（罐） =================
  draw.line(P(826, 50), P(858, 46), P(886, 48), P(892, 58), P(886, 72), P(900, 96),
    P(906, 158), P(886, 180), P(838, 182), P(818, 162), P(816, 100), P(808, 74), close: true,
    fill: white, stroke: ln)
  draw.rect(P(826, 48), P(890, 58), fill: ink, stroke: none)
  // 肩部三角带
  tri_band(824, 898, 68, 90, n: 6)
  // 腹部：大三角 + 人字带 + 横带
  draw.line(P(820, 98), P(902, 98), stroke: (paint: ink, thickness: 2pt))
  tri_band(824, 900, 104, 134, n: 4)
  draw.line(P(820, 138), P(902, 138), stroke: (paint: ink, thickness: 2pt))
  zig_band(824, 898, 144, 160, n: 5, th: 2)
  // 底部黑带
  draw.line(P(822, 160), P(840, 180), P(884, 178), P(900, 160), stroke: (paint: ink, thickness: 5pt))
  draw.line(P(826, 50), P(808, 74), P(816, 100), stroke: thick)
  num(874, 194, "13")

  // ================= 14：Shahr-i Sokhta（宽浅碗） =================
  draw.line(P(800, 238), P(838, 230), P(894, 234), P(936, 250), P(930, 292), P(900, 314),
    P(848, 318), P(812, 304), close: true, fill: white, stroke: ln)
  // 口沿黑带
  draw.line(P(800, 238), P(838, 230), P(894, 234), P(936, 250), stroke: (paint: ink, thickness: 5pt))
  // 拱形鳞纹带
  arch_band(812, 930, 258, 286, n: 4)
  // 平行线带
  draw.line(P(812, 292), P(930, 292), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(816, 300), P(922, 300), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(800, 238), P(812, 304), P(832, 316), stroke: thick)
  num(866, 330, "14")

  // ================= 15：Shahr-i Sokhta（折腹碗） =================
  draw.line(P(800, 384), P(836, 376), P(888, 380), P(926, 396), P(920, 432), P(890, 452),
    P(840, 456), P(810, 440), close: true, fill: white, stroke: ln)
  // 口沿黑
  draw.line(P(800, 384), P(836, 376), P(888, 380), P(926, 396), stroke: (paint: ink, thickness: 4pt))
  // 大三角带（黑白交替）
  tri_band(816, 912, 396, 430, n: 6)
  draw.line(P(814, 434), P(842, 452), P(886, 450), P(918, 430), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(800, 384), P(810, 440), P(830, 454), stroke: thick)
  num(866, 472, "15")

  // ================= 比例尺 0–5–10 cm =================
  let sx0 = 196
  let sy = 524
  draw.line(P(sx0, sy), P(sx0 + 144, sy), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(sx0, sy - 6), P(sx0, sy + 6), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx0 + 72, sy - 5), P(sx0 + 72, sy + 5), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx0 + 144, sy - 6), P(sx0 + 144, sy + 6), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(sx0, sy - 16), text(size: 9pt)[0], anchor: "center")
  draw.content(P(sx0 + 72, sy - 16), text(size: 9pt)[5], anchor: "center")
  draw.content(P(sx0 + 144, sy - 16), text(size: 9pt)[10 cm], anchor: "center")
})
