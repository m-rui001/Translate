// ============================================================
//  图：皮层运动区（FoN_OER_35-1_Cortical-Motor-Regions，1281x~600）
//  大脑外侧面：前额叶（蓝）、前运动区（浅蓝）、中央前回/初级运动皮层
//  （深青）与后顶叶皮层（紫），下方为小脑与脑干。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  let oc = 2.4pt + black
  // ---------- 大脑轮廓（面朝左） ----------
  draw.bezier(P(200, 380), P(230, 220), P(205, 300), P(215, 250), stroke: oc)
  draw.bezier(P(230, 220), P(330, 120), P(265, 165), P(300, 135), stroke: oc)
  draw.bezier(P(330, 120), P(520, 90), P(410, 90), P(470, 85), stroke: oc)
  draw.bezier(P(520, 90), P(700, 140), P(620, 95), P(665, 115), stroke: oc)
  draw.bezier(P(700, 140), P(820, 240), P(780, 170), P(810, 205), stroke: oc)
  draw.bezier(P(820, 240), P(820, 360), P(830, 290), P(828, 330), stroke: oc)
  draw.bezier(P(820, 360), P(740, 430), P(790, 400), P(770, 420), stroke: oc)
  draw.bezier(P(740, 430), P(560, 450), P(650, 450), P(600, 452), stroke: oc)
  draw.bezier(P(560, 450), P(420, 480), P(490, 470), P(450, 480), stroke: oc)
  draw.bezier(P(420, 480), P(320, 450), P(370, 470), P(340, 460), stroke: oc)
  draw.bezier(P(320, 450), P(230, 430), P(275, 450), P(245, 440), stroke: oc)
  draw.bezier(P(230, 430), P(200, 380), P(210, 410), P(200, 395), stroke: oc)

  // ---------- 功能分区填色 ----------
  // 前额叶（蓝，最左前部）
  draw.bezier(P(230, 250), P(330, 140), P(265, 180), P(300, 150), stroke: 1.6pt + black)
  draw.bezier(P(330, 140), P(340, 250), P(345, 180), P(342, 220), stroke: 1.6pt + black)
  draw.bezier(P(340, 250), P(310, 360), P(335, 300), P(325, 340), stroke: 1.6pt + black)
  draw.bezier(P(310, 360), P(240, 380), P(280, 380), P(255, 385), stroke: 1.6pt + black)
  draw.bezier(P(240, 380), P(230, 250), P(225, 320), P(222, 285), stroke: 1.6pt + black)
  // 前运动区（浅蓝）
  draw.bezier(P(380, 130), P(470, 100), P(420, 108), P(445, 100), stroke: 1.6pt + black)
  draw.bezier(P(470, 100), P(540, 150), P(510, 115), P(530, 135), stroke: 1.6pt + black)
  draw.bezier(P(540, 150), P(520, 320), P(535, 220), P(525, 280), stroke: 1.6pt + black)
  draw.bezier(P(520, 320), P(420, 400), P(480, 360), P(450, 390), stroke: 1.6pt + black)
  draw.bezier(P(420, 400), P(400, 300), P(410, 360), P(405, 330), stroke: 1.6pt + black)
  draw.bezier(P(400, 300), P(380, 130), P(385, 220), P(380, 170), stroke: 1.6pt + black)
  // 初级运动皮层（深青，中央前回窄条）
  draw.bezier(P(540, 105), P(590, 110), P(560, 105), P(575, 106), stroke: 1.6pt + black)
  draw.bezier(P(590, 110), P(620, 250), P(615, 160), P(620, 215), stroke: 1.6pt + black)
  draw.bezier(P(620, 250), P(560, 330), P(600, 300), P(580, 325), stroke: 1.6pt + black)
  draw.bezier(P(560, 330), P(520, 240), P(535, 290), P(525, 265), stroke: 1.6pt + black)
  draw.bezier(P(520, 240), P(540, 105), P(518, 170), P(525, 135), stroke: 1.6pt + black)
  // 后顶叶（紫）
  draw.bezier(P(640, 120), P(720, 150), P(675, 128), P(705, 140), stroke: 1.6pt + black)
  draw.bezier(P(720, 150), P(790, 230), P(760, 180), P(785, 210), stroke: 1.6pt + black)
  draw.bezier(P(790, 230), P(760, 270), P(785, 250), P(775, 265), stroke: 1.6pt + black)
  draw.bezier(P(760, 270), P(690, 280), P(730, 280), P(710, 280), stroke: 1.6pt + black)
  draw.bezier(P(690, 280), P(630, 220), P(660, 260), P(640, 240), stroke: 1.6pt + black)
  draw.bezier(P(630, 220), P(640, 120), P(625, 170), P(632, 145), stroke: 1.6pt + black)
  // 填充近似（蓝色、浅蓝、深青、紫色半透明感）
  draw.bezier(P(260, 300), P(300, 200), P(280, 250), P(295, 220), stroke: none)
  // 用半透明覆盖：在 CeTZ 中直接填充
  draw.line(..(P(238, 280), P(300, 170), P(330, 250), P(290, 360), P(245, 370)), close: true, fill: rgb("#2a80c0"))
  draw.line(..(P(390, 150), P(470, 115), P(525, 160), P(500, 300), P(420, 380), P(405, 290)), close: true, fill: rgb("#8ac8e8"))
  draw.line(..(P(545, 115), P(585, 118), P(612, 250), P(560, 320), P(525, 240)), close: true, fill: rgb("#0d7a96"))
  draw.line(..(P(645, 130), P(710, 155), P(780, 230), P(750, 265), P(690, 272), P(640, 220)), close: true, fill: rgb("#c0a0d8"))
  // 重新描边轮廓
  draw.bezier(P(200, 380), P(230, 220), P(205, 300), P(215, 250), stroke: oc)
  draw.bezier(P(230, 220), P(330, 120), P(265, 165), P(300, 135), stroke: oc)
  draw.bezier(P(330, 120), P(520, 90), P(410, 90), P(470, 85), stroke: oc)
  draw.bezier(P(520, 90), P(700, 140), P(620, 95), P(665, 115), stroke: oc)
  draw.bezier(P(700, 140), P(820, 240), P(780, 170), P(810, 205), stroke: oc)
  draw.bezier(P(820, 240), P(820, 360), P(830, 290), P(828, 330), stroke: oc)
  draw.bezier(P(820, 360), P(740, 430), P(790, 400), P(770, 420), stroke: oc)
  draw.bezier(P(740, 430), P(560, 450), P(650, 450), P(600, 452), stroke: oc)
  draw.bezier(P(560, 450), P(420, 480), P(490, 470), P(450, 480), stroke: oc)
  draw.bezier(P(420, 480), P(320, 450), P(370, 470), P(340, 460), stroke: oc)
  draw.bezier(P(320, 450), P(230, 430), P(275, 450), P(245, 440), stroke: oc)
  draw.bezier(P(230, 430), P(200, 380), P(210, 410), P(200, 395), stroke: oc)

  // 脑回（浅灰曲线）
  for i in range(4) {
    draw.bezier(P(360 + i * 50, 300 - i * 10), P(420 + i * 50, 420), P(380 + i * 50, 350), P(405 + i * 50, 390), stroke: 1.4pt + rgb("#555555"))
  }
  for i in range(4) {
    draw.bezier(P(600 + i * 35, 300 + i * 8), P(700 + i * 30, 330 + i * 10), P(640 + i * 35, 315 + i * 8), P(680 + i * 32, 325 + i * 10), stroke: 1.4pt + rgb("#555555"))
  }
  // 外侧裂
  draw.bezier(P(330, 360), P(520, 350), P(420, 365), P(480, 345), stroke: 2.4pt + black)
  draw.bezier(P(520, 350), P(700, 370), P(610, 350), P(660, 365), stroke: 2.4pt + black)

  // 小脑（右下）
  draw.bezier(P(560, 470), P(660, 420), P(590, 440), P(630, 425), stroke: oc)
  draw.bezier(P(660, 420), P(760, 450), P(720, 430), P(750, 445), stroke: oc)
  draw.bezier(P(760, 450), P(780, 520), P(780, 480), P(782, 505), stroke: oc)
  draw.bezier(P(780, 520), P(700, 560), P(750, 545), P(725, 560), stroke: oc)
  draw.bezier(P(700, 560), P(580, 540), P(640, 560), P(610, 555), stroke: oc)
  draw.bezier(P(580, 540), P(560, 470), P(570, 510), P(562, 490), stroke: oc)
  for i in range(7) {
    draw.bezier(P(590 + i * 20, 460 + i * 8), P(620 + i * 20, 520 + i * 8), P(600 + i * 20, 490 + i * 8), P(612 + i * 20, 510 + i * 8), stroke: 1.2pt + rgb("#444444"))
  }
  // 脑干
  draw.bezier(P(480, 480), P(520, 560), P(495, 520), P(510, 550), stroke: oc)
  draw.bezier(P(520, 560), P(580, 580), P(545, 575), P(568, 582), stroke: oc)
  draw.bezier(P(580, 580), P(560, 520), P(575, 560), P(565, 540), stroke: oc)

  // ---------- 标签 ----------
  T(P(540, 50), [中央前回], size: 13pt)
  T(P(540, 78), [初级运动], size: 13pt)
  T(P(540, 106), [皮层], size: 13pt)
  T(P(900, 160), [后顶叶], size: 13pt, anchor: "start")
  T(P(900, 188), [皮层], size: 13pt, anchor: "start")
  draw.line(P(895, 170), P(800, 210), stroke: 1.8pt + black)
  T(P(300, 110), [前运动区], size: 13pt, anchor: "end")
  draw.line(P(305, 120), P(430, 160), stroke: 1.8pt + black)
  T(P(180, 200), [前额叶], size: 13pt, anchor: "end")
  T(P(180, 228), [皮层], size: 13pt, anchor: "end")
  draw.line(P(185, 210), P(255, 250), stroke: 1.8pt + black)
})
