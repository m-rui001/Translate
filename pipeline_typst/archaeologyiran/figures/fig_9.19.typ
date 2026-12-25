// =====================================================================
// 图 9.19 —— 5 件滚印/封泥印痕线图
// 原图：figures/fig_9.19.jpg（1027×702）
// 五幅不规则印面线描：左上为神兽/山形，中上为器座与人物，右上为
// 跃兽与树；左下为盘绕龙蛇与同心圆；中下为坐姿人物与跪者；右下为
// 带卯榫结构的建筑/兽形。附 0–25 mm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1027
#let H = 702
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.8pt)
#let lw = (paint: ink, thickness: 1.4pt)

// 卷曲纹/云纹
#let curl(x0, y, r, flip: false) = {
  for i in range(3) {
    let rr = r * (1 - i * 0.25)
    let x = x0 + (if flip { -i } else { i }) * r * 0.5
    draw.line(P(x - rr, y), P(x, y - rr * (if flip { -1 } else { 1 })), P(x + rr, y), P(x, y + rr * (if flip { -1 } else { 1 })), close: true, stroke: thin)
  }
}
// 动物/兽头（侧面轮廓）
#let beast_head(x, y, s: 1, flip: false) = {
  let X(dx) = x + dx * s * (if flip { -1 } else { 1 })
  draw.line(P(X(-20), Y(0)), P(X(-8), Y(-14)), P(X(12), Y(-16)), P(X(24), Y(-8)), P(X(30), Y(2)), P(X(20), Y(10)), P(X(4), Y(12)), P(X(-10), Y(10)), close: true, stroke: lw)
  draw.circle(P(X(8), Y(-6)), radius: 2.2 * u, fill: ink, stroke: none)
  draw.line(P(X(-10), Y(12)), P(X(-14), Y(26)), stroke: thin)
}
#let Y(dy) = dy

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：神兽/山形 =================
  // 山形/树丛
  draw.line(P(18, 160), P(40, 120), P(60, 140), P(80, 100), P(100, 120), P(120, 80), P(140, 130), P(160, 110), P(180, 150), P(190, 210), P(160, 250), P(120, 260), P(70, 250), P(30, 220), close: true, stroke: lw)
  // 兽头/鸟头
  draw.line(P(110, 170), P(128, 145), P(156, 145), P(172, 162), P(168, 182), P(148, 190), P(130, 184), close: true, stroke: lw)
  draw.circle(P(146, 162), radius: 2.6 * u, fill: ink, stroke: none)
  draw.line(P(170, 168), P(210, 162), P(226, 172), P(212, 182), P(180, 180), stroke: lw)
  // 卷云/山石
  for (x, y) in ((195, 150), (230, 170), (250, 200), (225, 225), (185, 235), (205, 110), (235, 130), (250, 160)) { curl(x, y, 12) }
  // 底部波浪
  for i in range(5) { draw.line(P(60 + i * 24, 250), P(72 + i * 24, 240), P(84 + i * 24, 250), stroke: thin) }

  // ================= 中上：器座与人物 =================
  draw.line(P(490, 40), P(620, 40), stroke: lw)
  draw.line(P(520, 80), P(660, 80), stroke: lw)
  // 左半器物/人物
  draw.line(P(480, 100), P(510, 84), P(530, 96), P(524, 122), P(490, 128), close: true, stroke: lw)
  draw.line(P(540, 88), P(560, 74), P(574, 92), P(566, 120), stroke: lw)
  // 中间矩形器座（带竖纹）
  draw.rect(P(578, 92), P(632, 128), stroke: lw)
  for i in range(7) { draw.line(P(584 + i * 7, 98), P(584 + i * 7, 122), stroke: thin) }
  draw.line(P(580, 132), P(630, 132), stroke: thin)
  // 右下小符号/器座
  for (x, y) in ((560, 140), (590, 144), (620, 140), (650, 142)) {
    draw.line(P(x - 8, y + 8), P(x - 4, y - 8), P(x + 4, y - 8), P(x + 8, y + 8), close: true, stroke: thin)
  }
  // 底部横线
  draw.line(P(488, 164), P(664, 164), stroke: lw)

  // ================= 右上：跃兽与树 =================
  // 树/卷枝
  draw.line(P(720, 190), P(722, 80), stroke: lw)
  for i in range(5) { draw.line(P(722, 100 + i * 16), P(690, 86 + i * 16), P(670, 96 + i * 16), stroke: thin); draw.line(P(722, 108 + i * 16), P(754, 96 + i * 16), P(772, 108 + i * 16), stroke: thin) }
  // 跃兽（鹿/羊）
  draw.line(P(790, 150), P(820, 132), P(856, 128), P(886, 142), P(902, 160), P(880, 172), P(842, 178), P(810, 174), close: true, stroke: lw)
  draw.line(P(810, 174), P(804, 210), stroke: lw); draw.line(P(832, 178), P(836, 212), stroke: lw)
  draw.line(P(886, 142), P(904, 120), P(916, 128), P(902, 148), stroke: lw)
  // 角
  draw.line(P(896, 130), P(894, 92), P(880, 74), stroke: lw); draw.line(P(894, 96), P(914, 80), stroke: lw)
  // 器座/罐
  draw.line(P(770, 170), P(790, 164), P(808, 180), P(802, 208), P(778, 214), P(764, 196), close: true, stroke: lw)
  // 后方卷云
  for (x, y) in ((820, 96), (852, 82), (880, 100), (906, 108)) { curl(x, y, 12, flip: true) }

  // ================= 左下：盘龙与同心圆 =================
  // 盘蛇主体
  draw.line(P(80, 510), P(60, 450), P(70, 390), P(110, 350), P(160, 342), P(200, 360), P(224, 394), P(220, 436), P(196, 462), P(160, 472), P(126, 462), P(110, 440), P(118, 416), P(140, 406), P(166, 414), P(180, 432), P(172, 450), P(152, 454), stroke: lw)
  // 龙首（含眼/齿）
  draw.line(P(70, 390), P(46, 366), P(34, 340), P(46, 318), P(72, 310), P(96, 322), P(106, 344), P(94, 362), close: true, stroke: lw)
  draw.circle(P(62, 334), radius: 4 * u, fill: ink, stroke: none)
  for i in range(4) { draw.line(P(40 + i * 7, 354), P(46 + i * 7, 364), stroke: thin) }
  // 背脊三角齿
  for i in range(9) { draw.line(P(92 + i * 12, 342 - i * 1.5), P(100 + i * 12, 328 - i * 1.5), P(108 + i * 12, 344 - i * 1.5), stroke: thin) }
  // 鳞纹（腹下）
  for i in range(8) { draw.line(P(70 + i * 15, 462), P(76 + i * 15, 478), P(84 + i * 15, 464), stroke: thin) }
  // 同心圆（右眼/太阳）
  draw.circle(P(184, 540), radius: 24 * u, stroke: lw)
  draw.circle(P(184, 540), radius: 15 * u, stroke: thin)
  draw.circle(P(184, 540), radius: 7 * u, stroke: lw)
  draw.circle(P(184, 540), radius: 3 * u, fill: ink, stroke: none)
  // 左下方符号
  draw.line(P(34, 490), P(44, 470), P(64, 470), P(72, 490), P(60, 510), P(40, 510), close: true, stroke: lw)

  // ================= 中下：坐姿人物与跪者 =================
  draw.line(P(420, 160), P(700, 160), stroke: lw)
  // 左侧跪者
  draw.line(P(440, 144), P(436, 100), P(452, 86), P(468, 96), P(472, 144), close: true, stroke: lw)
  draw.circle(P(454, 88), radius: 12 * u, stroke: lw); draw.line(P(452, 76), P(448, 68), stroke: thin)
  draw.line(P(472, 120), P(488, 126), P(492, 144), stroke: lw)
  // 中间坐者
  draw.line(P(516, 144), P(512, 110), P(530, 98), P(550, 108), P(552, 144), close: true, stroke: lw)
  draw.circle(P(530, 94), radius: 11 * u, stroke: lw)
  draw.line(P(550, 122), P(566, 132), stroke: lw)
  // 站立者（弓/杖）
  draw.line(P(592, 144), P(590, 90), P(604, 80), P(618, 92), P(620, 144), close: true, stroke: lw)
  draw.circle(P(604, 76), radius: 11 * u, stroke: lw)
  draw.line(P(618, 94), P(640, 94), P(650, 110), stroke: lw)
  // 杖/弓形
  draw.line(P(588, 66), P(584, 210), stroke: (paint: ink, thickness: 5pt))
  draw.line(P(612, 70), P(630, 92), P(626, 116), stroke: thin)
  // 右侧卷纹
  for (x, y) in ((650, 120), (656, 136), (650, 152)) { draw.line(P(x - 8, y), P(x + 8, y - 4), P(x + 4, y + 6), stroke: thin) }
  draw.line(P(430, 210), P(720, 210), stroke: lw)

  // ================= 右下：带卯榫的建筑/兽形 =================
  // 主体长条
  draw.line(P(540, 300), P(560, 284), P(600, 284), P(620, 300), P(660, 296), P(700, 286), P(760, 286), P(800, 300), P(840, 290), P(880, 300), P(910, 330), P(900, 356), P(860, 360), P(820, 350), P(780, 360), P(740, 350), P(700, 360), P(660, 350), P(620, 360), P(580, 350), P(550, 340), close: true, stroke: lw)
  // 内部卯榫/卷云
  for (x, y, r) in ((600, 320, 22), (660, 326, 26), (730, 322, 24), (790, 324, 22), (850, 326, 24)) { curl(x, y, r) }
  // 菱形/眼纹
  for (x, y) in ((650, 302), (700, 316), (760, 306), (820, 318)) { draw.line(P(x - 12, y), P(x, y - 10), P(x + 12, y), P(x, y + 10), close: true, stroke: lw) }
  // 星形/太阳
  draw.circle(P(900, 330), radius: 16 * u, stroke: lw)
  for i in range(6) { let a = i * 60deg; draw.line(P(900 + 16 * calc.cos(a), 330 + 16 * calc.sin(a)), P(900 + 28 * calc.cos(a), 330 + 28 * calc.sin(a)), stroke: lw) }
  // 顶部波浪
  for i in range(4) { draw.line(P(840 + i * 14, 250), P(848 + i * 14, 238), P(856 + i * 14, 250), stroke: thin) }
  // 左侧卷云
  for i in range(4) { draw.line(P(540 + i * 18, 350 - i * 4), P(548 + i * 18, 330 - i * 4), P(556 + i * 18, 350 - i * 4), stroke: thin) }

  // ================= 比例尺 0–25 mm =================
  for i in range(5) {
    draw.rect(P(640 + i * 24, 660), P(664 + i * 24, 666), fill: if calc.even(i) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(640, 652), text(size: 6.0pt)[0], anchor: "center")
  draw.content(P(760, 652), text(size: 7.0pt)[25 mm], anchor: "center")
})