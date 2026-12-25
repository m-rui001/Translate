// russell：罗素椭圆形肖像（CeTZ 示意重绘）
// 原图 1255×1859 px：深灰椭圆底 + 浅色面部、波浪灰发、深色西装与高白领；颗粒质感用细点示意。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 13.3326cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1255
#let H = 1859
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)

// 椭圆：圆心 + 半径，采样为多边形
#let ell(cx, cy, rx, ry, n: 80) = {
  let pts = ()
  for i in range(n) {
    let a = 2 * 3.14159265 * i / n
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pts
}

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 椭圆暗底
  draw.line(..ell(628, 928, 606, 902), fill: rgb(58, 58, 60), stroke: none, close: true)
  // 椭圆内颗粒噪点
  for i in range(120) {
    let a = i * 2.39996
    let rr = calc.rem(i * 97.3, 560)
    let x = 628 + rr * calc.cos(a) * 0.95
    let y = 928 + rr * calc.sin(a) * 1.4
    let g = 70 + calc.rem(i * 17, 40)
    draw.circle(P(x, y), radius: 2.2 * u, fill: rgb(g, g, g), stroke: none)
  }

  // ── 西装肩部 ──
  draw.line(P(140, 1840), P(160, 1400), P(320, 1240), P(420, 1220), P(620, 1300), P(850, 1220), P(1050, 1300), P(1140, 1500), P(1160, 1840), fill: rgb(50, 50, 52), stroke: none, close: true)

  // ── 白色高领衬衫 ──
  draw.line(P(400, 1180), P(560, 1290), P(690, 1290), P(860, 1170), P(880, 1460), P(740, 1840), P(380, 1840), P(350, 1500), fill: rgb(238, 238, 236), stroke: none, close: true)
  // 领口折线阴影
  draw.line(P(560, 1290), P(620, 1380), P(690, 1290), stroke: 1.1pt + rgb(170, 170, 168))
  // 衬衫两侧阴影
  draw.line(P(400, 1180), P(350, 1500), P(380, 1840), P(440, 1840), P(420, 1500), P(452, 1230), fill: rgb(214, 214, 212), stroke: none, close: true)
  draw.line(P(860, 1170), P(880, 1460), P(760, 1840), P(700, 1840), P(820, 1440), P(806, 1210), fill: rgb(210, 210, 208), stroke: none, close: true)

  // ── 深色领带 ──
  draw.line(P(575, 1310), P(665, 1310), P(690, 1400), P(660, 1840), P(580, 1840), P(552, 1420), fill: rgb(44, 44, 46), stroke: none, close: true)
  // 领结
  draw.line(P(552, 1320), P(620, 1345), P(690, 1318), P(678, 1360), P(620, 1382), P(560, 1360), fill: rgb(38, 38, 40), stroke: none, close: true)

  // ── 颈部 ──
  draw.line(P(490, 900), P(750, 900), P(740, 1240), P(500, 1240), fill: rgb(150, 148, 144), stroke: none, close: true)

  // ── 面部（高额头、窄脸）──
  draw.circle(P(620, 620), radius: (176 * u, 245 * u), fill: rgb(188, 186, 180), stroke: none)
  // 额头高光
  draw.circle(P(620, 370), radius: (140 * u, 100 * u), fill: rgb(212, 210, 204), stroke: none)
  // 脸颊与下颌
  draw.circle(P(566, 800), radius: (70 * u, 60 * u), fill: rgb(198, 196, 190), stroke: none)
  draw.circle(P(700, 790), radius: (60 * u, 66 * u), fill: rgb(172, 170, 164), stroke: none)
  // 耳
  draw.circle(P(396, 600), radius: (24 * u, 42 * u), fill: rgb(160, 158, 152), stroke: none)
  draw.circle(P(850, 590), radius: (22 * u, 40 * u), fill: rgb(148, 146, 140), stroke: none)

  // ── 头发（波浪灰发，覆盖头顶与两侧）──
  draw.circle(P(610, 330), radius: (240 * u, 130 * u), fill: rgb(132, 130, 126), stroke: none)
  draw.circle(P(360, 470), radius: (70 * u, 120 * u), fill: rgb(120, 118, 114), stroke: none)
  draw.circle(P(850, 440), radius: (70 * u, 110 * u), fill: rgb(112, 110, 106), stroke: none)
  // 发丝亮部
  for i in range(16) {
    let t = i / 15
    let x = 330 + 520 * t
    let y = 250 + 60 * calc.sin(t * 9)
    draw.line(P(x, y), P(x + 26, y - 22), stroke: 2.2pt + rgb(176, 174, 168))
  }
  for i in range(10) {
    let t = i / 9
    draw.line(P(300 + 20 * t, 430 + 60 * t), P(360 + 20 * t, 420 + 62 * t), stroke: 2pt + rgb(168, 166, 160))
    draw.line(P(840 + 12 * t, 380 + 60 * t), P(880 + 8 * t, 400 + 58 * t), stroke: 2pt + rgb(164, 162, 156))
  }

  // ── 眉眼 ──
  // 浓眉
  draw.line(P(480, 508), P(540, 486), P(596, 502), stroke: 4.5pt + rgb(82, 80, 78))
  draw.line(P(654, 498), P(716, 482), P(778, 508), stroke: 4.5pt + rgb(78, 76, 74))
  // 眼窝
  draw.circle(P(540, 548), radius: (42 * u, 22 * u), fill: rgb(140, 138, 134), stroke: none)
  draw.circle(P(716, 544), radius: (40 * u, 22 * u), fill: rgb(132, 130, 126), stroke: none)
  // 眼睛
  draw.circle(P(540, 548), radius: (20 * u, 11 * u), fill: rgb(210, 208, 204), stroke: none)
  draw.circle(P(716, 544), radius: (18 * u, 11 * u), fill: rgb(206, 204, 200), stroke: none)
  draw.circle(P(540, 548), radius: (9.5 * u, 9.5 * u), fill: rgb(48, 46, 46), stroke: none)
  draw.circle(P(716, 544), radius: (9.5 * u, 9.5 * u), fill: rgb(46, 44, 44), stroke: none)

  // ── 鼻子（长而直）──
  draw.line(P(634, 500), P(642, 640), P(620, 704), stroke: 1.5pt + rgb(150, 148, 144))
  draw.line(P(586, 716), P(620, 730), P(656, 714), stroke: 2pt + rgb(110, 108, 104))
  draw.circle(P(608, 718), radius: (10 * u, 6 * u), fill: rgb(96, 94, 92), stroke: none)
  draw.circle(P(646, 716), radius: (9 * u, 6 * u), fill: rgb(96, 94, 92), stroke: none)

  // ── 嘴与法令纹 ──
  draw.line(P(548, 770), P(604, 782), P(650, 780), P(700, 764), stroke: 2.4pt + rgb(112, 110, 106))
  draw.line(P(560, 792), P(636, 804), P(694, 784), stroke: 1.4pt + rgb(140, 138, 134))
  draw.line(P(530, 700), P(516, 756), P(540, 800), stroke: 1.1pt + rgb(150, 148, 144))
  draw.line(P(726, 694), P(742, 752), P(718, 798), stroke: 1.1pt + rgb(140, 138, 134))
  // 下巴
  draw.line(P(600, 860), P(640, 874), P(676, 858), stroke: 1.2pt + rgb(150, 148, 144))

  // 椭圆边框线（双线）
  draw.line(..ell(628, 928, 606, 902), stroke: 2pt + luma(50), close: true)
  draw.line(..ell(628, 928, 622, 918), stroke: 1.2pt + luma(40), close: true)
})
