// fig14_1：张开双臂的女性彩色照片（CeTZ 示意重绘）
// 原图 900×601 px。人物（白色背心带金色 KHEPER 字样、黑色腰包、橙红长裤）、背景天空/楼房/棕榈树
// 按原图位置与配色以矢量色块近似，照片光影为示意近似。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 9.3489cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 900
#let H = 601
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)

// 椭圆叶片（棕榈叶）
#let leaf(cx, cy, rx, ry, ang, col) = {
  let a = ang * 1deg
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  let pts = ()
  for i in range(16) {
    let t = 2 * 3.14159265 * i / 16
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    pts.push(P(cx + lx * ca - ly * sa, cy + lx * sa + ly * ca))
  }
  draw.line(..pts, fill: col, stroke: none, close: true)
}

#context canvas({
  // 白色底板
  draw.rect(P(0, 0), P(W, H), fill: rgb(228, 231, 233), stroke: none)
  // 天空上方更亮
  draw.rect(P(0, 0), P(W, 220), fill: rgb(236, 238, 240), stroke: none)

  // ── 左侧楼房（浅灰、成排窗格）──
  draw.line(P(0, 156), P(238, 192), P(252, 510), P(0, 560), fill: rgb(196, 199, 201), stroke: none, close: true)
  // 楼层间斜线
  for i in range(6) {
    let t = i / 5
    draw.line(P(0, 178 + 68 * t), P(244, 208 + 60 * t), stroke: 3pt + rgb(164, 168, 170))
    let xoff = i * 22
    for j in range(6) {
      let x0 = 24 + j * 38 + xoff * 0.2
      let y0 = 190 + 68 * t + j * 2
      draw.line(P(x0, y0), P(x0 + 26, y0 + 1), P(x0 + 26, y0 + 40), P(x0, y0 + 40), fill: rgb(220, 223, 225), stroke: none, close: true)
    }
  }
  // ── 中部远处楼房（更浅、横向条形窗）──
  draw.line(P(250, 340), P(552, 380), P(548, 520), P(250, 560), fill: rgb(212, 215, 216), stroke: none, close: true)
  for i in range(6) {
    draw.line(P(268, 366 + i * 30), P(540, 402 + i * 26), stroke: 5pt + rgb(188, 192, 194))
  }
  for i in range(7) {
    draw.line(P(300 + i * 40, 360), P(304 + i * 40, 520), stroke: 4pt + rgb(230, 232, 233))
  }
  // 右下角小楼
  draw.line(P(548, 470), P(700, 492), P(696, 601), P(548, 601), fill: rgb(206, 209, 210), stroke: none, close: true)
  for i in range(4) {
    draw.line(P(566, 490 + i * 28), P(690, 506 + i * 26), stroke: 5pt + rgb(180, 184, 186))
  }

  // ── 棕榈树 ──
  // 左侧小棕榈
  draw.line(P(12, 290), P(22, 304), P(4, 344), P(0, 350), fill: rgb(70, 96, 62), stroke: none, close: true)
  for (ang, rx, ry) in ((-60, 38, 9), (-20, 40, 9), (20, 42, 9), (60, 36, 8), (-35, 30, 8), (35, 30, 8)) {
    leaf(12, 300, rx, ry, ang, rgb(62, 92, 58))
  }
  // 右下大棕榈
  for (ang, cx, cy) in ((-70, 760, 530), (-45, 790, 505), (-20, 830, 490), (10, 870, 495), (40, 890, 520), (70, 885, 560), (-90, 750, 560), (110, 800, 570), (-110, 720, 555)) {
    leaf(cx, cy, 96, 22, ang, rgb(48, 82, 48))
  }
  for (ang, cx, cy) in ((-60, 790, 520), (-25, 830, 508), (15, 870, 515), (55, 880, 545), (-95, 760, 545)) {
    leaf(cx, cy, 72, 15, ang, rgb(66, 104, 60))
  }
  // 树干
  draw.line(P(736, 601), P(760, 540), P(796, 540), P(824, 601), fill: rgb(92, 84, 66), stroke: none, close: true)

  // ── 人物：双腿（橙红长裤）──
  draw.line(P(246, 512), P(250, 601), P(496, 601), P(556, 548), P(540, 500), P(420, 500), fill: rgb(212, 82, 52), stroke: none, close: true)
  // 裤子暗部
  draw.line(P(420, 520), P(540, 512), P(540, 548), P(496, 601), P(440, 601), fill: rgb(176, 60, 36), stroke: none, close: true)

  // ── 左臂（伸向左下）──
  draw.line(P(310, 250), P(220, 270), P(126, 300), P(72, 318), P(60, 300), P(84, 286), P(126, 278), P(220, 252), P(286, 236), fill: rgb(208, 164, 146), stroke: none, close: true)
  // 左手
  draw.line(P(84, 286), P(56, 300), P(60, 318), P(72, 322), P(80, 306), fill: rgb(198, 152, 134), stroke: none, close: true)
  // ── 右臂（伸向右）──
  draw.line(P(500, 240), P(640, 250), P(730, 252), P(820, 246), P(888, 252), P(886, 268), P(820, 272), P(730, 278), P(630, 280), P(500, 282), fill: rgb(220, 178, 158), stroke: none, close: true)
  // 右手
  draw.line(P(888, 252), P(900, 258), P(898, 270), P(886, 268), fill: rgb(206, 162, 142), stroke: none, close: true)

  // ── 白色背心 ──
  draw.line(P(300, 222), P(360, 204), P(432, 210), P(470, 240), P(516, 330), P(534, 420), P(520, 524), P(292, 512), P(282, 420), P(296, 330), P(286, 270), fill: rgb(240, 240, 238), stroke: none, close: true)
  // 背心阴影
  draw.line(P(432, 300), P(510, 340), P(528, 430), P(512, 520), P(450, 512), P(464, 400), fill: rgb(216, 216, 214), stroke: none, close: true)
  draw.line(P(298, 360), P(330, 350), P(326, 480), P(292, 508), fill: rgb(222, 222, 220), stroke: none, close: true)
  // 金黄色 KHEPER 字样
  draw.content(P(420, 312), anchor: "center", text(size: 11pt, weight: "bold", fill: rgb(206, 178, 96), tracking: 1.5pt, "KHEPER"))

  // ── 黑色腰包 ──
  draw.line(P(262, 478), P(330, 458), P(430, 474), P(468, 510), P(452, 556), P(360, 568), P(280, 540), P(250, 508), fill: rgb(38, 38, 40), stroke: none, close: true)
  // 腰包高光与拉链
  draw.line(P(286, 492), P(340, 478), P(420, 488), P(438, 510), stroke: 2pt + rgb(82, 82, 84))
  draw.line(P(430, 478), P(450, 500), P(442, 530), stroke: 2pt + rgb(70, 70, 72))
  // 腰带斜穿
  draw.line(P(438, 476), P(526, 516), P(534, 536), P(448, 500), fill: rgb(48, 48, 50), stroke: none, close: true)

  // ── 颈部 ──
  draw.line(P(338, 170), P(384, 170), P(388, 214), P(334, 214), fill: rgb(196, 150, 130), stroke: none, close: true)

  // ── 头发（黑色齐肩短发）──
  draw.line(P(296, 152), P(310, 96), P(360, 72), P(420, 80), P(462, 120), P(474, 200), P(462, 264), P(430, 260), P(440, 190), P(420, 130), P(360, 118), P(310, 140), fill: rgb(30, 30, 32), stroke: none, close: true)
  // 刘海
  draw.line(P(306, 140), P(330, 110), P(380, 100), P(430, 112), P(442, 140), P(400, 124), P(350, 126), P(316, 150), fill: rgb(26, 26, 28), stroke: none, close: true)
  // 发丝高光
  draw.line(P(340, 96), P(372, 88), P(410, 96), stroke: 1.4pt + rgb(76, 76, 80))

  // ── 面部（侧转，望向画面左）──
  draw.line(P(346, 132), P(336, 170), P(344, 204), P(366, 220), P(392, 210), P(400, 170), P(390, 138), fill: rgb(204, 158, 138), stroke: none, close: true)
  // 鼻与眉
  draw.line(P(350, 152), P(336, 170), P(342, 180), stroke: 1.4pt + rgb(160, 116, 98))
  draw.line(P(346, 148), P(362, 144), stroke: 1.6pt + rgb(54, 44, 40))
  // 嘴
  draw.line(P(344, 190), P(356, 194), P(368, 190), stroke: 1.6pt + rgb(150, 96, 84))
  // 眼睛
  draw.circle(P(354, 160), radius: 2.6 * u, fill: rgb(50, 40, 36), stroke: none)
})
