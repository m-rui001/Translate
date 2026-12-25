// ============================================================
//  图：辅助运动区（FoN_OER_35-2_Supplementary-Motor-Area，1281x~600）
//  大脑内侧面：额上回内侧的辅助运动区（浅青）位于初级运动皮层
//  （中央前回，深青）前方；下方见胼胝体、小脑与脑干。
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
  // ---------- 大脑内侧面轮廓（面朝右） ----------
  draw.bezier(P(320, 380), P(350, 220), P(325, 300), P(335, 250), stroke: oc)
  draw.bezier(P(350, 220), P(480, 140), P(390, 180), P(440, 150), stroke: oc)
  draw.bezier(P(480, 140), P(680, 130), P(560, 120), P(630, 125), stroke: oc)
  draw.bezier(P(680, 130), P(820, 190), P(760, 145), P(800, 170), stroke: oc)
  draw.bezier(P(820, 190), P(870, 330), P(860, 250), P(870, 300), stroke: oc)
  draw.bezier(P(870, 330), P(830, 440), P(860, 390), P(850, 425), stroke: oc)
  draw.bezier(P(830, 440), P(680, 470), P(770, 465), P(730, 472), stroke: oc)
  draw.bezier(P(680, 470), P(520, 480), P(600, 480), P(560, 482), stroke: oc)
  draw.bezier(P(520, 480), P(380, 460), P(450, 480), P(410, 472), stroke: oc)
  draw.bezier(P(380, 460), P(320, 380), P(340, 430), P(325, 405), stroke: oc)

  // ---------- 功能区填色 ----------
  // 辅助运动区（浅青，额内侧上方）
  draw.line(..(P(470, 165), P(560, 145), P(620, 150), P(630, 230), P(560, 240), P(490, 220)), close: true, fill: rgb("#8ac8d8"))
  // 初级运动皮层（深青，中央旁小叶）
  draw.line(..(P(625, 150), P(665, 160), P(670, 260), P(630, 260), P(622, 230)), close: true, fill: rgb("#0d7a96"))
  // 胼胝体（灰色椭圆带）
  draw.circle(P(560, 320), radius: (160 * u, 45 * u), fill: rgb("#9a9a9a"), stroke: oc)
  // 丘脑/第三脑室区（小灰）
  draw.circle(P(600, 360), radius: (60 * u, 30 * u), fill: rgb("#b8b8b8"), stroke: 1.6pt + black)
  // 脑沟线条
  for i in range(6) {
    draw.bezier(P(380 + i * 50, 260 + i * 6), P(440 + i * 50, 220 + i * 6), P(400 + i * 50, 250 + i * 6), P(425 + i * 50, 230 + i * 6), stroke: 1.4pt + rgb("#555555"))
  }
  for i in range(4) {
    draw.bezier(P(680 + i * 35, 270 + i * 12), P(740 + i * 30, 330 + i * 12), P(700 + i * 32, 300 + i * 12), P(725 + i * 30, 320 + i * 12), stroke: 1.4pt + rgb("#555555"))
  }
  // 小脑（右下）
  draw.bezier(P(640, 420), P(740, 390), P(680, 400), P(720, 392), stroke: oc)
  draw.bezier(P(740, 390), P(840, 420), P(800, 395), P(830, 410), stroke: oc)
  draw.bezier(P(840, 420), P(850, 510), P(855, 460), P(855, 495), stroke: oc)
  draw.bezier(P(850, 510), P(760, 560), P(820, 540), P(790, 555), stroke: oc)
  draw.bezier(P(760, 560), P(660, 530), P(710, 555), P(680, 545), stroke: oc)
  draw.bezier(P(660, 530), P(640, 420), P(650, 480), P(642, 450), stroke: oc)
  for i in range(7) {
    draw.bezier(P(670 + i * 20, 430 + i * 8), P(700 + i * 20, 490 + i * 8), P(680 + i * 20, 455 + i * 8), P(692 + i * 20, 475 + i * 8), stroke: 1.2pt + rgb("#444444"))
  }
  // 脑干
  draw.bezier(P(560, 420), P(600, 500), P(575, 460), P(590, 490), stroke: oc)
  draw.bezier(P(600, 500), P(660, 560), P(625, 530), P(648, 555), stroke: oc)
  draw.bezier(P(660, 560), P(660, 480), P(670, 520), P(665, 500), stroke: oc)

  // 引线与标签
  T(P(540, 40), [中央前回], size: 13pt)
  T(P(540, 68), [初级运动], size: 13pt)
  T(P(540, 96), [皮层], size: 13pt)
  draw.line(P(560, 108), P(650, 200), stroke: 1.8pt + black)
  T(P(430, 160), [辅助], size: 13pt, anchor: "end")
  T(P(430, 188), [运动区], size: 13pt, anchor: "end")
  draw.line(P(435, 172), P(540, 190), stroke: 1.8pt + black)
})
