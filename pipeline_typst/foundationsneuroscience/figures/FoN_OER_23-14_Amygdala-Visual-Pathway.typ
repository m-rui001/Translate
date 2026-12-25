// ============================================================
//  图：杏仁核的视觉通路（FoN_OER_23-14_Amygdala-Visual-Pathway，1281x~700）
//  矢状面脑：红色虚线示自视网膜经丘脑（绿色）到达视觉皮层，
//  以及经丘脑直达颞叶杏仁核（橙色）的通路。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // 脑矢状面轮廓
  let oc = 2.2pt + black
  draw.bezier(P(160, 330), P(190, 200), P(160, 260), P(178, 230), stroke: oc)
  draw.bezier(P(190, 200), P(350, 95), P(260, 140), P(310, 110), stroke: oc)
  draw.bezier(P(350, 95), P(570, 85), P(440, 85), P(520, 78), stroke: oc)
  draw.bezier(P(570, 85), P(780, 115), P(670, 92), P(730, 104), stroke: oc)
  draw.bezier(P(780, 115), P(930, 205), P(860, 150), P(900, 180), stroke: oc)
  draw.bezier(P(930, 205), P(985, 335), P(968, 265), P(978, 300), stroke: oc)
  draw.bezier(P(985, 335), P(960, 440), P(978, 385), P(970, 420), stroke: oc)
  draw.bezier(P(960, 440), P(880, 510), P(930, 470), P(900, 498), stroke: oc)
  draw.bezier(P(880, 510), P(700, 550), P(800, 535), P(750, 550), stroke: oc)
  draw.bezier(P(700, 550), P(520, 530), P(620, 550), P(560, 542), stroke: oc)
  draw.bezier(P(520, 530), P(400, 490), P(460, 520), P(420, 505), stroke: oc)
  draw.bezier(P(400, 490), P(300, 440), P(350, 470), P(320, 460), stroke: oc)
  draw.bezier(P(300, 440), P(160, 330), P(240, 400), P(195, 370), stroke: oc)
  // 小脑（右下，线条纹理）
  draw.circle(P(860, 565), radius: (110 * u, 80 * u), fill: white, stroke: oc)
  for i in range(7) {
    draw.bezier(P(770, 540 + i * 14), P(860, 528 + i * 14), P(815, 536 + i * 14), P(860, 524 + i * 14), stroke: 0.9pt + black)
    draw.bezier(P(860, 524 + i * 14), P(950, 548 + i * 14), P(905, 534 + i * 14), P(945, 542 + i * 14), stroke: 0.9pt + black)
  }
  // 脑干
  draw.line(..(P(690, 430), P(790, 460), P(830, 540), P(820, 640), P(790, 690), P(730, 690), P(710, 600), P(690, 530)), close: true, fill: white, stroke: oc)

  // 胼胝体（灰色弓形）
  draw.bezier(P(380, 260), P(580, 190), P(450, 210), P(680, 190), stroke: 20pt + rgb("#5a5a5a"))
  draw.bezier(P(580, 190), P(720, 250), P(660, 200), P(700, 230), stroke: 20pt + rgb("#5a5a5a"))

  // 丘脑（绿色）
  draw.circle(P(600, 330), radius: (48 * u, 36 * u), fill: rgb("#3fa55a"), stroke: 1.4pt + black)
  // 视觉皮层区域（枕叶后部红色虚线框）
  draw.line(..(P(900, 265), P(960, 315), P(950, 390), P(880, 380)), close: true, stroke: (paint: DRED, thickness: 2pt, dash: (4pt, 3pt)))
  // 杏仁核（橙色，颞叶前内侧）
  draw.circle(P(455, 405), radius: (30 * u, 22 * u), fill: rgb("#f2b23a"), stroke: 1.4pt + black)

  // 红色虚线通路：自左侧（视网膜）→ 丘脑 → 视觉皮层；以及 → 杏仁核
  let dash = (paint: DRED, thickness: 2.2pt, dash: (4pt, 3pt))
  draw.bezier(P(130, 360), P(320, 420), P(220, 390), P(380, 410), stroke: dash)
  draw.bezier(P(490, 400), P(575, 355), P(540, 380), P(580, 360), stroke: dash)
  draw.bezier(P(640, 320), P(900, 320), P(760, 290), P(860, 320), stroke: dash)
  draw.bezier(P(630, 340), P(470, 400), P(550, 380), P(480, 395), stroke: dash)

  // 标签
  T(P(100, 405), [来自视网膜], size: 11pt)
  T(P(880, 65), [丘脑], size: 11pt)
  ARR(P(890, 85), P(1010, 150), stroke: 0.9pt + black, scale: 0.42)
  T(P(850, 640), [杏仁核], size: 11pt)
  T(P(850, 670), [（位于颞叶）], size: 11pt)
  ARR(P(845, 650), P(485, 420), stroke: 0.9pt + black, scale: 0.42)
})
