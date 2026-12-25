// =====================================================================
// 图 6.52 —— 季节性层状堆积剖面、图例与出土陶片（a–l）
// 原图：figures/fig_6.52.jpg（828×382）
// 说明：左为剖面：波状薄层堆积交替标注 Winter / Summer（冬/夏季），
//       圆号 1–19 标出层位；中层为沉积相图例（风化粉砂、泥砖碎块、卵石、
//       炭与灰、带石膏晶粉砂、水成粉砂、烧红粉砂、建筑烧块、陶片、斜口碗）；
//       右为 12 件刻划纹陶片线图 a–l 与 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 828
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#141414")
#let ln = (paint: ink, thickness: 0.6pt)
#let ln2 = (paint: ink, thickness: 0.4pt)

// 层位圆号
#let numcircle(x, y, s) = {
  draw.circle(P(x, y), radius: 9 * u, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(x, y), text(size: 6.5pt)[#s], anchor: "center")
}
// 季节标注 + 引线
#let season(x, y, s) = {
  draw.content(P(x, y), text(size: 8pt)[#s], anchor: "west")
}
// 图例框：按图案编号绘制
#let legbox(x, y, pat, label) = {
  draw.rect(P(x, y), P(x + 22, y + 20), fill: white, stroke: ln)
  if pat == 1 {
    for k in range(4) { draw.line(P(x + 5 + k * 4, y + 4), P(x + 4 + k * 4, y + 17), stroke: ln2) }
  } else if pat == 2 {
    for k in range(3) {
      draw.circle(P(x + 5 + k * 6, y + 6), radius: 1.8 * u, fill: white, stroke: ln2)
      draw.line(P(x + 3 + k * 6, y + 12), P(x + 8 + k * 6, y + 16), stroke: ln2)
    }
  } else if pat == 3 {
    for k in range(5) { draw.circle(P(x + 4 + calc.rem(k * 5, 15), y + 5 + k * 3), radius: 1.5 * u, fill: white, stroke: ln2) }
  } else if pat == 4 {
    draw.line(P(x + 5, y + 7), P(x + 10, y + 4), P(x + 14, y + 10), P(x + 17, y + 6), stroke: (paint: ink, thickness: 2pt))
    draw.line(P(x + 6, y + 15), P(x + 12, y + 13), P(x + 16, y + 16), stroke: (paint: ink, thickness: 1.6pt))
  } else if pat == 5 {
    draw.line(P(x + 5, y + 6), P(x + 9, y + 4), P(x + 12, y + 9), P(x + 16, y + 6), stroke: ln2)
    draw.line(P(x + 6, y + 15), P(x + 11, y + 12), P(x + 16, y + 16), stroke: ln2)
  } else if pat == 6 {
    for k in range(6) { draw.line(P(x + 4 + k * 3, y + 6 + calc.rem(k, 2) * 7), P(x + 6 + k * 3, y + 9 + calc.rem(k, 2) * 6), stroke: ln2) }
  } else if pat == 7 {
    draw.line(P(x + 3, y + 6), P(x + 10, y + 4), P(x + 18, y + 7), stroke: ln2)
    draw.line(P(x + 3, y + 11), P(x + 12, y + 9), P(x + 19, y + 12), stroke: ln2)
    draw.line(P(x + 3, y + 16), P(x + 10, y + 14), P(x + 18, y + 16), stroke: ln2)
  } else if pat == 8 {
    draw.rect(P(x + 4, y + 6), P(x + 10, y + 12), fill: rgb("#cfcfcf"), stroke: none)
    draw.line(P(x + 12, y + 4), P(x + 18, y + 10), stroke: ln2)
    draw.line(P(x + 6, y + 16), P(x + 14, y + 14), stroke: ln2)
  } else if pat == 9 {
    draw.line(P(x + 4, y + 8), P(x + 10, y + 5), P(x + 13, y + 12), P(x + 8, y + 16), close: true, stroke: ln2)
    draw.line(P(x + 14, y + 10), P(x + 18, y + 12), P(x + 15, y + 16), close: true, stroke: ln2)
  } else if pat == 10 {
    for k in range(3) { draw.line(P(x + 4 + k * 6, y + 7), P(x + 7 + k * 6, y + 8), P(x + 5 + k * 6, y + 14), close: true, stroke: ln2) }
  } else {
    // 斜口碗
    draw.line(P(x + 5, y + 6), P(x + 17, y + 5), P(x + 14, y + 15), P(x + 7, y + 16), close: true, stroke: ln)
  }
  draw.content(P(x + 28, y + 10), text(size: 6.6pt)[#label], anchor: "west")
}

// 陶片残片（竖向刻划纹）
#let sherd(x0, y0, x1, y1, lines: 4, curve: 0) = {
  draw.line(P(x0, y0 + 2), P(x1, y0), P(x1 - 1, y1), P(x0 + 2, y1 - 2), close: true,
    fill: white, stroke: ln)
  for k in range(lines) {
    let t = (k + 0.5) / lines
    let xx = x0 + (x1 - x0) * t
    let c = curve * (t - 0.5)
    draw.line(P(xx + c, y0 + 4), P(xx + c * 2, (y0 + y1) / 2), P(xx + c, y1 - 4), stroke: ln2)
  }
}
#let lab(x, y, s) = draw.content(P(x, y), text(size: 7pt)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：季节性层状堆积剖面 =================
  // 剖面外形（左缘陡直、右缘缓坡，顶部波状）
  let section = ((10, 30), (50, 16), (100, 22), (150, 12), (210, 20), (240, 26),
    (246, 120), (238, 220), (226, 320), (180, 332), (120, 336), (60, 330), (12, 322), (8, 200))
  draw.line(..section.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#f6f6f4"), stroke: ln)
  // 各波状层界
  let layers = (
    ((10, 46), (60, 34), (120, 40), (170, 28), (240, 36)),
    ((10, 66), (64, 56), (120, 66), (180, 52), (242, 62)),
    ((10, 88), (70, 78), (126, 90), (186, 74), (244, 86)),
    ((10, 112), (72, 104), (128, 116), (190, 100), (244, 112)),
    ((10, 138), (76, 130), (132, 144), (194, 126), (242, 140)),
    ((10, 164), (78, 156), (134, 170), (192, 152), (238, 168)),
    ((10, 190), (80, 182), (136, 196), (190, 178), (234, 194)),
    ((10, 214), (82, 206), (138, 220), (190, 202), (230, 220)),
    ((10, 238), (84, 230), (140, 244), (188, 228), (226, 246)),
    ((10, 262), (86, 254), (142, 268), (186, 252), (222, 270)),
    ((12, 286), (88, 278), (144, 292), (186, 276), (216, 294)),
    ((12, 308), (90, 300), (146, 314), (186, 300), (212, 314)),
  )
  for l in layers {
    draw.hobby(..l.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 0.45pt))
  }
  // 层内纹理：点、短线、卵石、深色炭块（每层不同）
  for k in range(46) {
    let fx = calc.fract(k * 0.6180339 + 0.11)
    let fy = calc.fract(k * 0.7548776 + 0.29)
    let x = 18 + fx * 200
    let y = 34 + fy * 288
    if calc.even(k) {
      draw.circle(P(x, y), radius: 1.3 * u, fill: white, stroke: ln2)
    } else {
      draw.line(P(x, y), P(x + 5, y + 2), stroke: ln2)
    }
  }
  // 深色炭块（中下部较密）
  for (cx, cy, w) in ((34, 192, 12), (70, 232, 16), (104, 250, 12), (150, 202, 14),
      (168, 290, 12), (52, 120, 10), (110, 156, 12), (190, 130, 10), (86, 62, 8), (146, 58, 10)) {
    draw.line(P(cx, cy), P(cx + w * 0.5, cy - 3), P(cx + w, cy + 1), P(cx + w * 0.6, cy + 4), close: true,
      fill: ink, stroke: none)
  }
  // 雨滴/落水符号（细竖线带小横）
  for (rx, ry) in ((66, 48), (150, 44), (86, 106), (168, 96), (56, 224), (132, 214), (188, 208)) {
    draw.line(P(rx, ry), P(rx, ry + 12), stroke: ln2)
    draw.line(P(rx - 3, ry + 4), P(rx + 3, ry + 4), stroke: ln2)
  }
  // 层位编号圆 1–19
  for (x, y, s) in ((96, 22, "1"), (160, 22, "2"), (62, 48, "3"), (172, 42, "4"),
      (36, 68, "5"), (118, 78, "6"), (44, 100, "7"), (84, 120, "8"), (150, 116, "9"),
      (198, 106, "10"), (34, 158, "11"), (96, 164, "12"), (180, 156, "13"),
      (56, 198, "14"), (132, 186, "15"), (176, 228, "16"), (68, 252, "17"),
      (136, 286, "18"), (190, 268, "19")) {
    numcircle(x, y, s)
  }
  // 剖面尺度/周期标注
  season(250, 52, "冬季")
  season(250, 112, "夏季")
  season(250, 184, "冬季")
  season(250, 248, "夏季")
  season(250, 304, "冬季")
  // 季节性界线（右侧短横）
  for y in (82, 152, 216, 280) { draw.line(P(244, y), P(288, y), stroke: (paint: ink, thickness: 0.5pt)) }

  // 比例尺 0–1 metre
  let sx0 = 84
  let sy = 342
  for k in range(4) {
    draw.rect(P(sx0 + k * 26, sy), P(sx0 + (k + 1) * 26, sy + 5),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(sx0 - 2, sy - 8), text(size: 5.5pt)[0], anchor: "center")
  draw.content(P(sx0 + 104, sy + 14), text(size: 6pt)[1 米], anchor: "center")

  // ================= 中：图例 =================
  legbox(286, 16, 1, "风化粉砂")
  legbox(286, 46, 2, "泥砖碎块")
  legbox(286, 76, 3, "砾石")
  legbox(286, 104, 4, "木炭与灰烬")
  legbox(286, 132, 5, "灰绿色粉砂")
  legbox(286, 160, 6, "含石膏晶体粉砂")
  legbox(286, 190, 7, "水成粉砂")
  legbox(286, 220, 8, "烧灼红色粉砂")
  legbox(286, 250, 9, "烧灼建筑碎块")
  legbox(286, 280, 10, "陶片")
  legbox(286, 312, 11, "斜口碗")

  // ================= 右：陶片线图（a–l） =================
  // 第一行：a、b、c、d
  // a：高杯残片（竖刻纹）
  draw.line(P(480, 22), P(504, 18), P(512, 26), P(510, 100), P(488, 104), P(478, 92), close: true,
    fill: white, stroke: ln)
  for k in range(4) { draw.line(P(486 + k * 5, 26), P(486 + k * 5, 98), stroke: ln2) }
  lab(496, 116, "a")
  // b：长条形残片（刻划）
  draw.line(P(536, 20), P(566, 18), P(572, 118), P(540, 122), close: true, fill: white, stroke: ln)
  draw.line(P(552, 20), P(554, 120), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 2pt)))
  for k in range(5) { draw.line(P(542 + k * 5, 26), P(542 + k * 5, 114), stroke: ln2) }
  lab(556, 138, "b")
  // c：两块小残片
  draw.line(P(612, 24), P(640, 22), P(644, 70), P(616, 74), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(620 + k * 6, 28), P(620 + k * 6, 68), stroke: ln2) }
  draw.line(P(650, 30), P(690, 26), P(694, 74), P(654, 78), close: true, fill: white, stroke: ln)
  for k in range(2) { draw.line(P(664 + k * 14, 34), P(664 + k * 14, 34), stroke: ln2) }
  draw.line(P(662, 54), P(688, 50), stroke: ln2)
  lab(654, 90, "c")
  // d：两片带锯齿边残片
  draw.line(P(706, 30), P(726, 22), P(732, 76), P(712, 80), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(712 + k * 5, 32), P(712 + k * 5, 74), stroke: ln2) }
  draw.line(P(742, 22), P(766, 30), P(772, 76), P(748, 78), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(750 + k * 6, 32), P(750 + k * 6, 72), stroke: ln2) }
  lab(742, 92, "d")

  // 第二行：e、f、g、h
  draw.line(P(468, 130), P(486, 124), P(496, 134), P(490, 172), P(476, 178), P(466, 164), close: true,
    fill: white, stroke: ln)
  draw.line(P(480, 132), P(482, 168), stroke: ln2)
  lab(480, 190, "e")
  // f：两片尖底残片
  draw.line(P(562, 106), P(584, 100), P(588, 160), P(568, 176), P(558, 160), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(568 + k * 5, 110), P(566 + k * 5, 164), stroke: ln2) }
  draw.line(P(600, 102), P(622, 108), P(624, 166), P(606, 178), P(596, 160), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(606 + k * 4, 112), P(604 + k * 4, 164), stroke: ln2) }
  lab(590, 192, "f")
  // g：小碗残片（刻纹）
  draw.line(P(688, 132), P(726, 132), P(718, 156), P(696, 156), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(698 + k * 7, 136), P(700 + k * 7, 152), stroke: ln2) }
  lab(706, 172, "g")
  // h：浅碗残片
  draw.line(P(742, 132), P(784, 134), P(776, 156), P(750, 156), close: true, fill: white, stroke: ln)
  for k in range(4) { draw.line(P(752 + k * 7, 136), P(754 + k * 7, 152), stroke: ln2) }
  lab(764, 172, "h")
  // 比例尺 0–5 cm
  let sx1 = 704
  let sy1 = 186
  draw.line(P(sx1, sy1), P(sx1 + 64, sy1), stroke: (paint: ink, thickness: 1pt))
  draw.line(P(sx1, sy1 - 4), P(sx1, sy1 + 4), stroke: ink)
  draw.line(P(sx1 + 32, sy1 - 3), P(sx1 + 32, sy1 + 3), stroke: ink)
  draw.line(P(sx1 + 64, sy1 - 4), P(sx1 + 64, sy1 + 4), stroke: ink)
  draw.content(P(sx1, sy1 - 10), text(size: 5.5pt)[0], anchor: "center")
  draw.content(P(sx1 + 32, sy1 - 10), text(size: 5.5pt)[cm], anchor: "center")
  draw.content(P(sx1 + 64, sy1 - 10), text(size: 5.5pt)[5], anchor: "center")

  // 第三行：i、j、k、l
  draw.line(P(470, 214), P(508, 208), P(520, 222), P(516, 304), P(486, 316), P(468, 296), close: true,
    fill: white, stroke: ln)
  for k in range(4) { draw.line(P(480 + k * 9, 218), P(480 + k * 9, 308), stroke: ln2) }
  lab(494, 328, "i")
  // j：两片长残片
  draw.line(P(540, 216), P(580, 212), P(586, 280), P(548, 286), close: true, fill: white, stroke: ln)
  draw.line(P(560, 214), P(562, 284), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 2pt)))
  for k in range(3) { draw.line(P(550 + k * 8, 220), P(552 + k * 8, 278), stroke: ln2) }
  draw.line(P(594, 214), P(630, 212), P(640, 292), P(606, 304), P(594, 284), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(606 + k * 9, 220), P(610 + k * 9, 294), stroke: ln2) }
  lab(588, 318, "j")
  // k：小残片
  draw.line(P(654, 232), P(680, 228), P(686, 278), P(660, 284), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(662 + k * 6, 236), P(664 + k * 6, 278), stroke: ln2) }
  lab(670, 296, "k")
  // l：两片长残片
  draw.line(P(724, 220), P(748, 216), P(754, 304), P(730, 310), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(732 + k * 5, 226), P(734 + k * 5, 300), stroke: ln2) }
  draw.line(P(764, 220), P(792, 222), P(798, 302), P(772, 310), P(764, 288), close: true, fill: white, stroke: ln)
  for k in range(3) { draw.line(P(774 + k * 6, 226), P(776 + k * 6, 300), stroke: ln2) }
  lab(758, 322, "l")
})
