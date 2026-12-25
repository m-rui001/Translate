// ============================================================
//  图：初级运动皮层（FoN_OER_38-1_Primary-Motor-Cortex，1281x~600）
//  大脑外侧面：中央前回为初级运动皮层（深青），呈纵向条带。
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
  // 大脑轮廓（面朝左）
  draw.bezier(P(260, 380), P(280, 240), P(255, 310), P(265, 270), stroke: oc)
  draw.bezier(P(280, 240), P(380, 140), P(310, 185), P(350, 155), stroke: oc)
  draw.bezier(P(380, 140), P(560, 110), P(450, 110), P(510, 105), stroke: oc)
  draw.bezier(P(560, 110), P(720, 160), P(640, 110), P(690, 135), stroke: oc)
  draw.bezier(P(720, 160), P(820, 260), P(790, 190), P(815, 225), stroke: oc)
  draw.bezier(P(820, 260), P(820, 370), P(830, 310), P(828, 345), stroke: oc)
  draw.bezier(P(820, 370), P(750, 440), P(800, 410), P(780, 430), stroke: oc)
  draw.bezier(P(750, 440), P(580, 460), P(670, 460), P(620, 462), stroke: oc)
  draw.bezier(P(580, 460), P(440, 480), P(510, 475), P(470, 480), stroke: oc)
  draw.bezier(P(440, 480), P(340, 460), P(390, 475), P(360, 468), stroke: oc)
  draw.bezier(P(340, 460), P(260, 430), P(300, 450), P(275, 440), stroke: oc)
  draw.bezier(P(260, 430), P(260, 380), P(255, 410), P(255, 395), stroke: oc)

  // 中央前回（深青条带）
  draw.line(..(P(480, 120), P(540, 118), P(560, 240), P(540, 350), P(500, 400), P(460, 330), P(470, 220)), close: true, fill: rgb("#0d7a96"))
  // 脑回
  for i in range(5) {
    draw.bezier(P(340 + i * 40, 300 + i * 6), P(400 + i * 40, 400 + i * 4), P(360 + i * 40, 340 + i * 6), P(385 + i * 40, 380 + i * 4), stroke: 1.4pt + rgb("#555555"))
  }
  for i in range(4) {
    draw.bezier(P(600 + i * 40, 250 + i * 10), P(700 + i * 30, 380 + i * 10), P(640 + i * 38, 300 + i * 10), P(680 + i * 32, 350 + i * 10), stroke: 1.4pt + rgb("#555555"))
  }
  // 外侧裂
  draw.bezier(P(340, 380), P(500, 370), P(420, 380), P(470, 365), stroke: oc)
  draw.bezier(P(500, 370), P(680, 390), P(590, 375), P(640, 385), stroke: oc)

  // 小脑（右下）
  draw.bezier(P(580, 460), P(680, 420), P(620, 440), P(660, 425), stroke: oc)
  draw.bezier(P(680, 420), P(790, 450), P(740, 425), P(775, 440), stroke: oc)
  draw.bezier(P(790, 450), P(800, 530), P(805, 480), P(805, 510), stroke: oc)
  draw.bezier(P(800, 530), P(720, 570), P(770, 555), P(745, 570), stroke: oc)
  draw.bezier(P(720, 570), P(600, 550), P(660, 570), P(625, 562), stroke: oc)
  draw.bezier(P(600, 550), P(580, 460), P(585, 510), P(580, 480), stroke: oc)
  for i in range(7) {
    draw.bezier(P(610 + i * 20, 470 + i * 8), P(640 + i * 20, 530 + i * 8), P(620 + i * 20, 500 + i * 8), P(632 + i * 20, 520 + i * 8), stroke: 1.2pt + rgb("#444444"))
  }
  // 脑干
  draw.bezier(P(460, 480), P(500, 560), P(475, 520), P(490, 550), stroke: oc)
  draw.bezier(P(500, 560), P(570, 580), P(530, 575), P(555, 582), stroke: oc)
  draw.bezier(P(570, 580), P(550, 520), P(565, 560), P(555, 540), stroke: oc)

  // 标签
  T(P(560, 50), [中央前回], size: 15pt)
  T(P(560, 88), [初级运动], size: 15pt)
  T(P(560, 125), [皮层], size: 15pt)
  draw.line(P(560, 140), P(540, 180), stroke: 2pt + black)
  ARR(P(540, 180), P(505, 210), stroke: 2pt + black, scale: 0.45)
})
