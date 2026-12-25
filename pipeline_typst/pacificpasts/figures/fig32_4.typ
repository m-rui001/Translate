// 图 32.4　瓦努阿图阿内蒂乌姆岛阿纳梅（Aname）岩画遗址（原图 948×515 px）
// 语义：维妮弗雷德·芒福德 1973 年绘制的岩画线图：岩面轮廓内分布太阳纹、人形、
// 鱼、龟、船、拱形、菱形与几何图形等岩刻符号；右下为 0–100 cm 比例尺。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 5.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt, lang: "zh", region: "cn")

#let W = 948
#let H = 515
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let ink = rgb(18, 18, 18)
#let st = (paint: ink, thickness: 0.7pt)
#let thin = (paint: ink, thickness: 0.55pt)

// 太阳纹：中心圆 + 放射线
#let sun(x, y, r: 9, n: 12, r2: 17, th: thin) = {
  draw.circle(P(x, y), radius: r * u, fill: none, stroke: th)
  for i in range(n) {
    let a = i * (360deg / n)
    draw.line(P(x + r * calc.cos(a), y + r * calc.sin(a)), P(x + r2 * calc.cos(a), y + r2 * calc.sin(a)), stroke: th)
  }
}

// 椭圆（手绘轮廓）
#let oval(x, y, rx, ry, th: st) = {
  draw.line(
    ..range(0, 31).map(i => {
      let a = i * 12deg
      P(x + rx * calc.cos(a), y + ry * calc.sin(a))
    }),
    close: true, stroke: th,
  )
}

// 菱形
#let diamond(x, y, w, h, th: st) = draw.line(P(x, y - h), P(x + w, y), P(x, y + h), P(x - w, y), close: true, stroke: th)

// 垂直小叶片/桨形
#let leaf(x, y, w, h, th: st) = draw.line(P(x, y - h), P(x + w, y - h * 0.3), P(x + w * 0.8, y + h * 0.5), P(x, y + h), P(x - w * 0.8, y + h * 0.5), P(x - w, y - h * 0.3), close: true, stroke: th)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 岩面轮廓 ----------------
  draw.line(
    P(80, 140), P(104, 118), P(134, 104), P(168, 98), P(206, 96), P(250, 104),
    P(300, 104), P(350, 96), P(400, 88), P(440, 82), P(476, 78), P(516, 58),
    P(552, 34), P(586, 8),
    stroke: st,
  )
  // 右上边缘与右侧坡线
  draw.line(P(586, 8), P(598, 44), P(630, 84), P(666, 118), P(704, 150), P(752, 166),
    P(800, 172), P(836, 192), P(870, 222), P(892, 246), stroke: st)
  // 左侧与左下边缘
  draw.line(P(80, 140), P(68, 176), P(52, 212), P(46, 252), P(26, 288), P(10, 338),
    P(14, 382), P(38, 418), P(66, 450), P(92, 478), stroke: st)
  // 右侧小段等高线
  draw.line(P(830, 196), P(862, 174), P(888, 160), stroke: thin)

  // ---------------- 太阳纹、拱形与顶部符号 ----------------
  sun(566, 22, r: 8, n: 10, r2: 15)
  sun(694, 42, r: 9, n: 11, r2: 17)
  sun(733, 40, r: 9, n: 11, r2: 17)
  sun(760, 30, r: 5, n: 8, r2: 11)
  sun(786, 42, r: 9, n: 12, r2: 17)
  sun(518, 178, r: 6, n: 10, r2: 13)
  sun(552, 184, r: 8, n: 11, r2: 16)
  sun(96, 128, r: 8, n: 10, r2: 14)
  sun(160, 310, r: 7, n: 9, r2: 14)
  sun(289, 384, r: 6, n: 12, r2: 15)
  sun(210, 400, r: 10, n: 14, r2: 19)
  // 拱形（双/三重彩虹弧）
  for k in range(0, 2) {
    let r = 10 + k * 5
    draw.line(
      ..range(0, 13).map(i => {
        let a = 180deg + i * 15deg
        P(632 + r * calc.cos(a), 92 + r * 0.85 * calc.sin(a))
      }),
      stroke: thin,
    )
  }
  for k in range(0, 3) {
    let r = 11 + k * 5
    draw.line(
      ..range(0, 13).map(i => {
        let a = 180deg + i * 15deg
        P(676 + r * calc.cos(a), 96 + r * 0.85 * calc.sin(a))
      }),
      stroke: thin,
    )
  }
  // 网格菱形
  diamond(823, 66, 13, 16, th: thin)
  draw.line(P(814, 64), P(832, 68), stroke: thin)
  draw.line(P(817, 76), P(829, 56), stroke: thin)
  draw.line(P(822, 50), P(824, 82), stroke: thin)

  // ---------------- 中上部：船、人形与几何符 ----------------
  // 梳形/梯状符号（左上）
  draw.line(P(178, 122), P(202, 120), P(202, 136), P(178, 138), close: true, stroke: thin)
  for k in range(0, 6) {
    draw.line(P(180 + k * 4, 122), P(180 + k * 4, 137), stroke: thin)
  }
  // 小叶片
  leaf(238, 150, 11, 16)
  draw.line(P(238, 164), P(236, 182), stroke: thin)
  // 交叉叶/桨（左中）
  draw.line(P(128, 176), P(156, 202), stroke: thin)
  draw.line(P(154, 174), P(130, 204), stroke: thin)
  leaf(164, 184, 8, 16)
  // 圆盘/碗
  draw.line(P(186, 190), P(220, 186), P(234, 204), P(200, 212), P(184, 204), close: true, stroke: st)
  draw.line(P(190, 198), P(204, 192), P(220, 198), stroke: thin)
  // 鱼形椭圆（左中）
  draw.line(P(120, 236), P(150, 220), P(190, 232), P(202, 246), P(176, 252), P(140, 246), close: true, stroke: st)
  draw.line(P(120, 236), P(108, 228), P(112, 244), close: true, stroke: thin)
  // 小海龟
  oval(258, 178, 11, 8)
  for (dx, dy) in ((-9, -5), (9, -5), (-9, 5), (9, 5)) {
    draw.line(P(258 + dx, 178 + dy), P(258 + dx * 1.6, 178 + dy * 1.7), stroke: thin)
  }
  draw.line(P(258, 170), P(258, 163), stroke: thin)
  // 大长颈龟
  oval(295, 268, 25, 13)
  draw.line(P(296, 255), P(303, 226), P(302, 200), P(294, 196), P(288, 202), P(290, 226), P(288, 255), stroke: st)
  for (dx, dy) in ((-20, 8), (20, 8), (-18, 14), (18, 14)) {
    draw.line(P(295 + dx, 268 + dy), P(295 + dx * 1.4, 268 + dy * 1.9), stroke: thin)
  }
  // 小人形
  draw.circle(P(326, 158), radius: 5.5 * u, fill: none, stroke: st)
  draw.line(P(326, 164), P(324, 182), stroke: st)
  draw.line(P(324, 182), P(316, 196), stroke: thin)
  draw.line(P(324, 182), P(334, 194), stroke: thin)
  draw.line(P(324, 170), P(314, 176), stroke: thin)
  draw.line(P(324, 170), P(336, 174), stroke: thin)
  // 船形符号（hatched trapezoid）
  draw.line(P(352, 118), P(386, 114), P(396, 134), P(360, 140), close: true, stroke: st)
  for k in range(0, 5) {
    draw.line(P(356 + k * 7, 118), P(360 + k * 7, 138), stroke: thin)
  }
  // 带螺旋的船/屋
  draw.line(P(424, 108), P(462, 104), P(468, 120), P(430, 124), close: true, stroke: st)
  draw.line(P(444, 108), P(448, 96), P(460, 94), P(464, 104), stroke: thin)
  for k in range(0, 4) {
    draw.line(P(434 + k * 7, 108), P(436 + k * 7, 122), stroke: thin)
  }
  // 三角形符号
  draw.line(P(522, 100), P(538, 80), P(554, 100), close: true, stroke: st)
  // 网格菱形与海星状（右上）
  draw.line(P(556, 116), P(570, 130), P(560, 146), P(544, 132), close: true, stroke: thin)
  draw.line(P(540, 150), P(548, 146), P(544, 156), P(554, 152), P(548, 160), stroke: thin)
  // 小菱形与短棒（右上）
  diamond(742, 112, 10, 8, th: thin)
  // 弯月形
  draw.line(
    ..range(0, 13).map(i => {
      let a = 180deg + i * 15deg
      P(785 + 12 * calc.cos(a), 158 + 10 * calc.sin(a))
    }),
    stroke: thin,
  )
  draw.line(P(788, 148), P(788, 142), stroke: thin)
  draw.line(P(798, 152), P(802, 146), stroke: thin)
  // 站立人形（右中）
  draw.circle(P(678, 128), radius: 5 * u, fill: none, stroke: st)
  draw.line(P(678, 133), P(676, 152), stroke: st)
  draw.line(P(676, 152), P(666, 168), stroke: thin)
  draw.line(P(676, 152), P(688, 166), stroke: thin)
  draw.line(P(676, 142), P(662, 148), stroke: thin)
  draw.line(P(676, 142), P(692, 136), stroke: thin)
  // 竖椭圆鱼（中右）
  oval(720, 228, 11, 25)
  draw.line(P(720, 203), P(720, 190), stroke: thin)
  draw.line(P(709, 228), P(700, 236), stroke: thin)
  draw.line(P(731, 228), P(740, 218), stroke: thin)
  draw.line(P(712, 238), P(724, 240), stroke: thin)
  // 长竖椭圆鱼（右中）
  oval(783, 286, 15, 32)
  draw.circle(P(778, 268), radius: 1.6 * u, fill: ink, stroke: none)
  draw.circle(P(788, 268), radius: 1.6 * u, fill: ink, stroke: none)
  draw.line(P(778, 318), P(770, 340), stroke: thin)
  draw.line(P(788, 318), P(794, 338), stroke: thin)
  draw.line(P(770, 340), P(764, 330), stroke: thin)
  draw.line(P(794, 338), P(800, 326), stroke: thin)

  // ---------------- 中部：长叶、菱形、点线 ----------------
  leaf(424, 238, 8, 62)
  draw.line(P(430, 300), P(424, 322), stroke: thin)
  leaf(432, 350, 10, 30)
  draw.line(P(432, 320), P(430, 340), stroke: thin)
  diamond(500, 320, 24, 24)
  draw.line(P(476, 324), P(524, 316), stroke: thin)
  draw.line(P(500, 296), P(500, 344), stroke: thin)
  diamond(452, 400, 16, 20, th: thin)
  // 点线弧带
  for k in range(0, 15) {
    let t = k / 14
    let x = 160 + t * 140
    let y = 302 - 8 * calc.sin(t * 180deg) - t * 6
    for j in range(0, 4) {
      draw.circle(P(x + j * 2.2, y + j * 3.6), radius: 1.1 * u, fill: ink, stroke: none)
    }
  }
  // 带十字的椭圆
  oval(352, 300, 7, 14, th: thin)
  draw.line(P(346, 300), P(358, 300), stroke: thin)
  draw.line(P(352, 288), P(352, 312), stroke: thin)
  // 几何三角形群（中左）
  draw.line(P(300, 350), P(350, 340), P(376, 322), close: true, stroke: st)
  draw.line(P(300, 350), P(348, 372), P(376, 322), close: true, stroke: thin)
  draw.line(P(350, 340), P(348, 372), stroke: thin)
  draw.line(P(320, 345), P(360, 342), stroke: thin)
  draw.line(P(348, 372), P(342, 386), stroke: thin)
  draw.line(P(348, 372), P(358, 384), stroke: thin)
  // 星形/人形组合（中左）
  draw.circle(P(160, 311), radius: 8 * u, fill: none, stroke: thin)
  for i in range(0, 7) {
    let a = i * 52deg
    draw.line(P(160 + 8 * calc.cos(a), 311 + 8 * calc.sin(a)), P(160 + 18 * calc.cos(a), 311 + 18 * calc.sin(a)), stroke: thin)
  }
  // 小圆圈与曲臂（中左）
  draw.circle(P(158, 312), radius: 4 * u, fill: none, stroke: thin)
  draw.line(P(170, 330), P(186, 322), P(196, 336), P(210, 340), stroke: thin)
  draw.line(P(206, 336), P(214, 352), stroke: thin)
  draw.line(P(210, 340), P(224, 352), stroke: thin)

  // ---------------- 左侧大图形 ----------------
  leaf(60, 362, 7, 24)
  oval(64, 384, 5, 9, th: thin)
  // 大鱼（左下）
  draw.line(P(76, 395), P(120, 384), P(170, 392), P(186, 410), P(170, 428), P(124, 430), P(82, 418), close: true, stroke: st)
  draw.line(P(186, 410), P(200, 400), P(198, 422), close: true, stroke: thin)
  draw.circle(P(96, 402), radius: 1.8 * u, fill: ink, stroke: none)
  // 鳍形
  draw.line(P(106, 448), P(130, 432), P(148, 446), close: true, stroke: st)
  draw.line(P(128, 446), P(126, 462), stroke: thin)
  // 长鱼（下中）
  draw.line(P(218, 440), P(260, 442), P(330, 444), P(342, 440), P(330, 448), P(260, 448), close: true, stroke: st)
  draw.line(P(218, 440), P(230, 434), stroke: thin)
  draw.line(P(218, 440), P(230, 446), stroke: thin)

  // ---------------- 右侧大鱼与下方图形 ----------------
  // 横向大鱼/鲨鱼
  draw.line(P(506, 360), P(540, 344), P(600, 340), P(660, 346), P(682, 360), P(660, 374),
    P(600, 380), P(540, 376), close: true, stroke: st)
  draw.line(P(506, 360), P(494, 352), P(492, 368), close: true, stroke: thin)
  draw.line(P(620, 342), P(626, 298), P(638, 296), P(650, 306), P(650, 346), stroke: st)
  draw.line(P(560, 376), P(548, 392), P(566, 388), stroke: thin)
  draw.line(P(682, 360), P(700, 352), P(704, 372), P(682, 368), stroke: thin)
  draw.line(P(600, 344), P(580, 350), stroke: thin)
  draw.circle(P(520, 356), radius: 1.6 * u, fill: ink, stroke: none)
  // 竖直大鱼（双尾）
  draw.line(P(616, 404), P(606, 430), P(606, 462), P(592, 490), P(580, 498), P(572, 478),
    P(588, 462), P(596, 440), P(600, 412), stroke: st)
  draw.line(P(616, 404), P(636, 410), P(642, 440), P(650, 464), P(664, 480), P(664, 498),
    P(650, 486), P(636, 466), P(630, 440), P(628, 412), stroke: st)
  draw.line(P(614, 404), P(620, 392), P(626, 404), stroke: thin)
  // 小人形（带圆头）
  draw.circle(P(650, 410), radius: 8 * u, fill: none, stroke: thin)
  draw.line(P(646, 418), P(636, 440), P(640, 462), stroke: st)
  draw.line(P(654, 418), P(660, 440), P(654, 464), stroke: st)
  draw.line(P(640, 430), P(630, 420), stroke: thin)
  draw.line(P(660, 430), P(670, 420), stroke: thin)
  draw.line(P(646, 452), P(660, 458), stroke: thin)
  // 鸟/锚形（右下）
  draw.line(P(737, 444), P(722, 448), P(706, 462), P(728, 456), P(737, 462), P(748, 456), P(768, 462), P(752, 448), close: true, stroke: st)
  draw.line(P(737, 444), P(737, 412), P(730, 400), P(742, 404), stroke: st)
  draw.line(P(737, 470), P(737, 486), stroke: thin)
  draw.line(P(737, 412), P(748, 420), stroke: thin)
  // 右侧折线纹
  draw.line(P(920, 340), P(932, 340), P(930, 360), P(944, 364), P(946, 380), P(928, 384),
    P(926, 398), P(940, 400), stroke: st)
  draw.line(P(918, 372), P(932, 374), stroke: thin)
  draw.line(P(914, 388), P(930, 392), stroke: thin)

  // ---------------- 比例尺 ----------------
  draw.line(P(820, 500), P(910, 500), stroke: (paint: ink, thickness: 1.2pt))
  for k in range(0, 10) {
    let h = if calc.rem(k, 2) == 0 { 10 } else { 6 }
    draw.line(P(820 + k * 10, 500), P(820 + k * 10, 500 - h), stroke: thin)
  }
  draw.content(P(816, 486), text(size: 5pt, fill: ink)[0], anchor: "center")
  draw.content(P(910, 486), text(size: 5pt, fill: ink)[100cm], anchor: "center")
})
