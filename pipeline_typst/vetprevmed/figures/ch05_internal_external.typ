// =====================================================================
// 图 ch05_internal_external —— 体内/体外寄生虫示意：站姿红狗剪影
// 右上灰圆（蜱/蚤 = 体外）与下方灰圆（黄色飞溅 = 体内）各以灰色三角形指向狗背与腹部
// 原图：ch05_internal_external.png（777 × 804 px）
// =====================================================================
#set page(width: 11cm, height: 804 / 777 * 11cm, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 777
#let P(x, y) = (x * u, -y * u)

#let maroon = rgb("#790018")
#let pink = rgb("#c8304f")
#let pink-light = rgb("#e07a92")
#let circle-grey = rgb("#e9e9e9")
#let tri-grey = rgb("#b5b5b5")
#let tick-gold = rgb("#f7c744")
#let splat = rgb("#ffd447")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(777, 804), fill: white, stroke: none)

  // ============ 两个灰色指示三角形 ============
  // 上方：指向狗背
  draw.line(P(300, 268), P(395, 62), P(455, 300), close: true, fill: tri-grey, stroke: none)
  // 下方：指向腹部
  draw.line(P(315, 470), P(525, 505), P(465, 625), close: true, fill: tri-grey, stroke: none)

  // ============ 右上灰圆：体外寄生虫（蜱与蚤） ============
  draw.circle(P(515, 172), radius: 143 * u, fill: circle-grey, stroke: none)
  // 蜱（黄色椭圆 + 酒红描边 + 八足）
  draw.circle(P(510, 118), radius: 28 * u, fill: tick-gold, stroke: (paint: maroon, thickness: 2.0pt))
  draw.circle(P(510, 136), radius: 13 * u, fill: maroon, stroke: none)
  for ang in (25deg, 75deg, 115deg, 165deg, 200deg, 245deg, 290deg, 335deg) {
    let a = ang
    draw.line(
      P(510 + calc.cos(a) * 24, 118 - calc.sin(a) * 24),
      P(510 + calc.cos(a) * 44, 118 - calc.sin(a) * 44),
      stroke: (paint: maroon, thickness: 1.8pt),
    )
  }
  // 小跳蚤（右上，深红）
  draw.catmull(P(590, 100), P(602, 88), P(620, 92), P(624, 108), P(614, 124), P(594, 122), close: true, fill: maroon, stroke: none)
  for (x1, y1, x2, y2) in ((590, 96, 578, 82), (594, 86, 590, 70), (610, 84, 616, 70), (624, 98, 640, 92), (624, 110, 642, 112), (618, 124, 632, 136), (600, 126, 590, 142)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: maroon, thickness: 1.8pt))
  }
  // 大跳蚤（下方，深红）
  draw.catmull(P(520, 170), P(536, 146), P(570, 142), P(598, 160), P(602, 190), P(584, 214), P(548, 214), P(524, 198), close: true, fill: maroon, stroke: none)
  for (x1, y1, x2, y2) in ((522, 168, 502, 154), (526, 152, 512, 132), (548, 144, 550, 124), (584, 144, 596, 126), (602, 168, 624, 166), (602, 186, 624, 196), (594, 210, 612, 228), (566, 214, 566, 238), (538, 210, 522, 228)) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: maroon, thickness: 2.2pt))
  }

  // ============ 下方灰圆：体内（黄色飞溅） ============
  draw.circle(P(385, 635), radius: 143 * u, fill: circle-grey, stroke: none)
  // 中心大飞溅（不规则放射状）+ 小液滴
  let cx = 380
  let cy = 630
  let pts = ()
  for i in range(18) {
    let a = i * 20deg
    let r = if calc.even(i) { 62 } else { 34 }
    pts.push(P(cx + calc.cos(a) * r * 1.15, cy - calc.sin(a) * r))
  }
  draw.line(..pts, close: true, fill: splat, stroke: none)
  // 放射飞溅的小滴（黄色短线点）
  for ang in (10deg, 50deg, 95deg, 140deg, 185deg, 230deg, 275deg, 320deg) {
    let a = ang + 8deg
    let r1 = 78
    let r2 = if calc.even(int(ang / 1deg)) { 112 } else { 96 }
    draw.line(
      P(cx + calc.cos(a) * r1, cy - calc.sin(a) * r1 * 0.85),
      P(cx + calc.cos(a) * r2, cy - calc.sin(a) * r2 * 0.85),
      stroke: (paint: splat, thickness: 5pt),
    )
  }
  // 周边小液滴（黄色小椭圆）
  for (x, y, rx, ry) in ((292, 575, 15, 10), (322, 525, 12, 8), (455, 560, 14, 10), (472, 640, 18, 12), (360, 700, 11, 8)) {
    draw.circle(P(x, y), radius: rx * u, fill: splat, stroke: none)
  }
  // 浅黄大液滴（右上）
  draw.catmull(P(345, 570), P(358, 548), P(378, 550), P(388, 568), P(372, 584), P(352, 584), close: true, fill: rgb("#fff0b3"), stroke: none)
  // 左中浅黄液滴
  draw.catmull(P(288, 648), P(298, 630), P(316, 636), P(318, 654), P(302, 666), P(288, 662), close: true, fill: rgb("#fff0b3"), stroke: none)

  // ============ 狗的剪影（朝左站立，酒红） ============
  // 尾巴（右后下垂，带粉红内侧）
  draw.catmull(P(660, 460), P(700, 520), P(722, 590), P(740, 670), P(748, 742), P(726, 760), P(704, 720), P(692, 650), P(676, 570), P(650, 500), close: true, fill: maroon, stroke: none)
  draw.catmull(P(700, 640), P(722, 700), P(730, 750), P(712, 742), P(700, 690), close: true, fill: pink, stroke: none)
  // 躯干主体 + 颈 + 头
  draw.catmull(
    P(60, 162), P(86, 138), P(140, 122), P(178, 140), P(204, 172),
    P(248, 210), P(300, 248), P(380, 258), P(470, 262), P(560, 276),
    P(640, 310), P(684, 370), P(692, 450), P(668, 512),
    P(630, 520), P(560, 512), P(480, 512), P(400, 512), P(320, 506),
    P(250, 516), P(200, 500), P(160, 480), P(128, 430), P(112, 360),
    P(110, 300), P(90, 240), P(58, 210), P(36, 190),
    close: true, fill: maroon, stroke: none,
  )
  // 耳朵（粉红）
  draw.catmull(P(152, 140), P(170, 140), P(186, 164), P(178, 190), P(158, 180), P(148, 158), close: true, fill: pink, stroke: none)
  // 鼻头（深色小块）
  draw.line(P(36, 172), P(58, 168), P(62, 190), P(42, 200), close: true, fill: maroon, stroke: none)
  // 面颊/颈部粉红高光
  draw.catmull(P(86, 168), P(118, 196), P(120, 250), P(146, 300), P(152, 360), P(130, 380), P(112, 320), P(92, 250), P(72, 200), close: true, fill: pink, stroke: none)

  // 四条腿（剪影 + 粉红高光）
  // 前腿 1（最左）
  draw.catmull(P(108, 470), P(96, 540), P(90, 620), P(84, 700), P(66, 732), P(44, 742), P(56, 758), P(120, 758), P(128, 730), P(120, 660), P(128, 580), P(142, 500), close: true, fill: maroon, stroke: none)
  draw.catmull(P(108, 600), P(102, 680), P(96, 730), P(76, 750), P(120, 752), P(114, 700), P(120, 620), close: true, fill: pink, stroke: none)
  // 前腿 2
  draw.catmull(P(168, 486), P(164, 560), P(172, 640), P(170, 720), P(158, 750), P(140, 760), P(160, 774), P(214, 772), P(222, 748), P(206, 720), P(206, 630), P(212, 540), close: true, fill: maroon, stroke: none)
  draw.catmull(P(168, 620), P(178, 700), P(176, 750), P(158, 766), P(206, 764), P(198, 720), P(196, 640), close: true, fill: rgb("#a02941"), stroke: none)
  // 后腿 1
  draw.catmull(P(470, 506), P(474, 580), P(490, 650), P(500, 710), P(530, 724), P(568, 724), P(576, 706), P(540, 690), P(548, 630), P(560, 566), P(566, 512), close: true, fill: maroon, stroke: none)
  draw.catmull(P(520, 610), P(530, 680), P(540, 716), P(566, 718), P(562, 704), P(540, 676), P(540, 620), close: true, fill: pink, stroke: none)
  // 后腿 2
  draw.catmull(P(566, 500), P(594, 548), P(632, 596), P(660, 636), P(672, 684), P(694, 700), P(722, 694), P(724, 676), P(692, 666), P(676, 626), P(640, 566), P(612, 512), close: true, fill: maroon, stroke: none)
  draw.catmull(P(644, 620), P(668, 660), P(686, 686), P(708, 688), P(700, 672), P(674, 646), P(652, 606), close: true, fill: pink, stroke: none)
})
