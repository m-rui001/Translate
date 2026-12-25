// =====================================================================
// 图 6.21 —— 刻纹石片/骨片与滚筒印章印痕
// 原图：figures/fig_6.21.jpg（907×757）
// 说明：左侧与中部为带刻纹的残片、椭圆形印面与长方体刻板（动物、点纹）；
//       右侧为四幅长方形印章印痕：牵手人形列、山羊与点群、双眼纹、飞鸟与点群。
//       以黑白线描示意，保留各对象的形制、排列与纹样语义。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 907
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let ln = (paint: ink, thickness: 0.9pt)
#let ln2 = (paint: ink, thickness: 0.6pt)

// 残片外轮廓
#let shape(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
// 小圆点
#let dot(x, y, r: 4.2) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: ln)
// 实心点
#let sdot(x, y, r: 3.2) = draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)

// 简笔山羊（侧视，朝右）：body 中心 cx,cy，s 为尺度
#let goat(cx, cy, s: 1, flip: false) = {
  let f = if flip { -1 } else { 1 }
  draw.line(P(cx - 22 * s * f, cy - 4 * s), P(cx, cy - 10 * s), P(cx + 20 * s * f, cy - 6 * s),
    P(cx + 26 * s * f, cy + 2 * s), P(cx + 18 * s * f, cy + 4 * s), P(cx, cy + 2 * s),
    P(cx - 20 * s * f, cy + 2 * s), close: true, fill: white, stroke: ln)
  // 腿
  for dx in (-16, -6, 8, 18) {
    draw.line(P(cx + dx * s * f, cy + 2 * s), P(cx + (dx - 2) * s * f, cy + 22 * s), stroke: ln)
  }
  // 头与角
  draw.line(P(cx + 26 * s * f, cy + 2 * s), P(cx + 36 * s * f, cy - 2 * s), P(cx + 40 * s * f, cy - 10 * s), stroke: ln)
  draw.line(P(cx + 34 * s * f, cy - 4 * s), P(cx + 32 * s * f, cy - 20 * s), P(cx + 24 * s * f, cy - 26 * s), stroke: ln)
  draw.line(P(cx + 32 * s * f, cy - 16 * s), P(cx + 22 * s * f, cy - 24 * s), stroke: ln)
  sdot(cx + 34 * s * f, cy - 6 * s, r: 1.4)
}

// 简笔人形（举起双臂）
#let person(cx, cy, s: 1) = {
  draw.circle(P(cx, cy - 20 * s), radius: 8 * s * u, fill: white, stroke: ln)
  draw.line(P(cx, cy - 12 * s), P(cx, cy + 16 * s), stroke: ln)
  draw.line(P(cx, cy - 4 * s), P(cx - 12 * s, cy + 6 * s), stroke: ln)
  draw.line(P(cx, cy - 4 * s), P(cx + 12 * s, cy + 6 * s), stroke: ln)
  draw.line(P(cx, cy + 16 * s), P(cx - 7 * s, cy + 30 * s), stroke: ln)
  draw.line(P(cx, cy + 16 * s), P(cx + 7 * s, cy + 30 * s), stroke: ln)
}

// 简笔飞鸟
#let bird(cx, cy, s: 1) = {
  draw.line(P(cx - 14 * s, cy), P(cx, cy - 6 * s), P(cx + 14 * s, cy), P(cx, cy + 4 * s), close: true,
    fill: white, stroke: ln)
  draw.line(P(cx + 12 * s, cy - 2 * s), P(cx + 22 * s, cy + 2 * s), P(cx + 20 * s, cy + 6 * s), stroke: ln)
  draw.line(P(cx - 6 * s, cy + 4 * s), P(cx - 10 * s, cy + 18 * s), stroke: ln)
  draw.line(P(cx + 2 * s, cy + 4 * s), P(cx + 4 * s, cy + 18 * s), stroke: ln)
  draw.line(P(cx - 6 * s, cy - 2 * s), P(cx - 16 * s, cy - 16 * s), stroke: ln)
}

// 点群（成簇分布）
#let dotscluster(cx, cy, n: 12, rr: 34) = {
  for k in range(n) {
    let a = k * 137.5deg
    let r = rr * calc.sqrt((k + 0.5) / n)
    sdot(cx + r * calc.cos(a), cy + r * calc.sin(a), r: 2.6)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：点纹与兽纹残片 + 侧视图 =================
  shape(((22, 42), (60, 34), (130, 40), (196, 60), (186, 100), (160, 144), (128, 138),
    (112, 120), (78, 132), (52, 122), (24, 100)))
  // 点群
  for (dx, dy) in ((78, 72), (92, 68), (108, 74), (84, 86), (100, 84), (118, 86),
      (70, 84), (94, 96), (112, 98), (126, 92)) { dot(dx, dy, r: 4.4) }
  // 兽形与内线
  draw.line(P(36, 108), P(66, 112), P(90, 104), P(122, 112), P(150, 106), P(176, 114), stroke: ln)
  draw.line(P(120, 74), P(150, 72), P(160, 86), stroke: ln2)
  draw.line(P(130, 116), P(140, 132), stroke: ln2)
  draw.line(P(56, 54), P(66, 90), stroke: ln2)
  draw.line(P(104, 56), P(112, 100), stroke: ln2)
  // 侧视细长条
  shape(((250, 56), (260, 52), (272, 58), (270, 144), (260, 148), (252, 140)))
  for k in range(8) { draw.line(P(256, 66 + k * 10), P(266, 64 + k * 10), stroke: ln2) }

  // ================= 左中：小卵石、点纹小片、椭圆印面 =================
  // 小卵石
  shape(((14, 212), (48, 198), (94, 202), (112, 220), (104, 236), (60, 240), (20, 232)))
  draw.line(P(40, 214), P(90, 210), P(104, 224), stroke: ln2)
  for k in range(5) { sdot(28 + k * 12, 222, r: 2.4) }
  // 点纹小片
  shape(((14, 278), (60, 272), (106, 280), (128, 304), (114, 344), (72, 350), (20, 338)))
  for (dx, dy) in ((40, 296), (56, 292), (72, 298), (48, 310), (64, 308), (80, 312),
      (38, 324), (56, 326), (72, 324)) { dot(dx, dy, r: 4.6) }
  draw.line(P(88, 320), P(104, 326), P(110, 340), stroke: ln)
  // 椭圆印面（竖直，内有动物与点）
  let oval = ((172, 226), (190, 200), (216, 196), (236, 214), (240, 260), (236, 320),
    (222, 356), (196, 360), (176, 340), (166, 290))
  shape(oval)
  draw.line(P(206, 214), P(204, 350), stroke: ln2)
  for (dx, dy) in ((184, 244), (190, 270), (184, 296), (190, 320)) { dot(dx, dy, r: 4) }
  // 简笔四足兽
  draw.line(P(198, 268), P(212, 262), P(226, 270), P(224, 284), P(206, 288), close: true, stroke: ln)
  draw.line(P(202, 288), P(200, 304), stroke: ln); draw.line(P(214, 286), P(216, 302), stroke: ln)
  draw.line(P(224, 270), P(234, 262), stroke: ln)
  draw.line(P(196, 228), P(226, 232), stroke: ln2)

  // ================= 左中下：双羊刻板 =================
  shape(((32, 404), (130, 392), (240, 398), (272, 420), (268, 470), (232, 492), (120, 498), (38, 482)))
  goat(96, 440, s: 1.0, flip: false)
  goat(212, 430, s: 1.05, flip: false)
  draw.line(P(38, 478), P(120, 494), P(232, 490), stroke: ln2)

  // ================= 左下：四点纹刻板 =================
  shape(((44, 540), (120, 532), (240, 536), (262, 556), (256, 606), (220, 622), (120, 628), (58, 612)))
  for k in range(4) { dot(84 + k * 26, 566, r: 8) }
  for k in range(6) { dot(96 + k * 22, 590, r: 7) }
  dot(100, 606, r: 8); dot(136, 608, r: 8)
  // 右上小刻纹
  draw.line(P(232, 548), P(246, 560), P(236, 572), stroke: ln)

  // ================= 中上：带兽纹大残片 + 侧视细棒 =================
  shape(((350, 60), (400, 44), (456, 36), (512, 48), (520, 92), (500, 130), (470, 172),
    (430, 164), (410, 130), (380, 120), (356, 96)))
  // 残片上的兽纹（简笔）
  goat(398, 96, s: 0.8, flip: false)
  goat(462, 84, s: 0.85, flip: false)
  draw.line(P(360, 66), P(410, 56), P(460, 52), stroke: ln2)
  for k in range(6) { draw.line(P(368 + k * 8, 108 + k * 4), P(392 + k * 8, 118 + k * 4), stroke: ln2) }
  for (dx, dy) in ((450, 56), (476, 60), (500, 70)) { sdot(dx, dy, r: 3) }
  // 侧视细长棒
  shape(((554, 8), (566, 4), (580, 10), (578, 164), (566, 170), (556, 162)))
  for k in range(12) { draw.line(P(560, 22 + k * 11), P(574, 20 + k * 11), stroke: ln2) }

  // ================= 中部：菱形格残片与小残片 =================
  shape(((330, 300), (382, 282), (440, 276), (486, 252), (508, 286), (496, 350), (452, 370),
    (398, 360), (350, 342)))
  // 内部几何折线
  draw.line(P(350, 318), P(390, 340), P(420, 310), P(452, 334), P(486, 300), stroke: ln)
  draw.line(P(376, 292), P(404, 320), P(440, 300), P(472, 322), stroke: ln2)
  draw.line(P(398, 356), P(420, 344), P(452, 364), stroke: ln2)
  for k in range(4) { draw.line(P(360 + k * 22, 346), P(372 + k * 22, 356), stroke: ln2) }
  // 小残片
  shape(((340, 378), (430, 370), (500, 388), (504, 412), (470, 428), (400, 418), (352, 400)))
  for k in range(6) { draw.line(P(366 + k * 20, 386), P(378 + k * 20, 412), stroke: ln2) }
  draw.line(P(380, 392), P(402, 380), P(430, 388), stroke: ln)

  // ================= 中下：长条兽纹刻板 =================
  shape(((314, 454), (380, 446), (470, 456), (514, 476), (506, 540), (476, 556),
    (390, 552), (326, 540), (304, 514)))
  // 两只奔跑的兽（简笔拉长）
  for (ox, oy) in ((360, 488), (432, 496)) {
    draw.line(P(ox - 26, oy), P(ox - 4, oy - 10), P(ox + 24, oy - 4), P(ox + 32, oy + 8),
      P(ox + 14, oy + 12), P(ox - 16, oy + 10), close: true, stroke: ln)
    draw.line(P(ox - 20, oy + 10), P(ox - 32, oy + 26), stroke: ln)
    draw.line(P(ox - 4, oy + 10), P(ox - 10, oy + 28), stroke: ln)
    draw.line(P(ox + 14, oy + 10), P(ox + 16, oy + 28), stroke: ln)
    draw.line(P(ox + 30, oy + 6), P(ox + 42, oy - 2), stroke: ln)
    sdot(ox + 34, oy + 4, r: 1.6)
  }
  draw.line(P(318, 520), P(380, 536), P(470, 540), stroke: ln2)

  // ================= 右侧：四幅印章印痕 =================
  // 1) 牵手人形列
  draw.rect(P(588, 20), P(870, 116), fill: white, stroke: ln)
  for k in range(7) { person(614 + k * 38, 74, s: 1.0) }
  draw.line(P(598, 106), P(640, 98), P(682, 106), P(722, 96), P(762, 106), P(802, 98), P(842, 106), stroke: ln)
  // 2) 山羊与点群
  draw.rect(P(588, 128), P(870, 236), fill: white, stroke: ln)
  goat(628, 172, s: 0.95, flip: false)
  goat(702, 176, s: 0.8, flip: true)
  dotscluster(786, 168, n: 16, rr: 34)
  goat(816, 182, s: 0.9, flip: false)
  goat(700, 210, s: 0.85, flip: false)
  // 3) 双眼纹与条纹柱
  draw.rect(P(588, 250), P(870, 330), fill: white, stroke: ln)
  for x in (640, 700, 760, 820) {
    draw.line(P(x, 252), P(x, 328), stroke: (paint: ink, thickness: 5pt))
    for k in range(4) { draw.line(P(x - 6, 262 + k * 16), P(x + 6, 268 + k * 16), stroke: (paint: white, thickness: 1.4pt)) }
  }
  for (ex, ey) in ((672, 290), (792, 290)) {
    // 杏仁形眼
    draw.line(P(ex - 24, ey), P(ex, ey - 14), P(ex + 24, ey), P(ex, ey + 14), close: true, fill: white, stroke: ln)
    draw.line(P(ex - 12, ey), P(ex, ey - 7), P(ex + 12, ey), P(ex, ey + 7), close: true, stroke: ln2)
    draw.circle(P(ex, ey), radius: 4 * u, fill: white, stroke: ln)
  }
  // 4) 飞鸟与点群
  draw.rect(P(572, 366), P(870, 500), fill: white, stroke: ln)
  for (bx, by, s, fl) in ((610, 400, 0.9, 1), (660, 440, 0.9, -1), (706, 398, 0.95, 1),
      (758, 448, 0.9, -1), (812, 412, 0.9, 1), (850, 458, 0.85, -1), (640, 478, 0.85, 1)) {
    bird(bx, by, s: s)
  }
  dotscluster(740, 420, n: 14, rr: 26)
  dotscluster(800, 476, n: 10, rr: 20)
})
