// ============================================================
//  图：解剖学方位术语（FoN_OER_17-1_Anatomical-Directions，1281x779）
//  左：人体侧面示意（脑与脊髓）标注 Anterior/Posterior、Dorsal/Ventral、
//  Rostral/Caudal、Superior/Inferior；右：脑俯视图标注 Medial/Lateral 等。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 779 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 779), fill: white, stroke: none)

  // ---------- 左：人体侧面轮廓（面朝左） ----------
  let oc = 1.7pt + rgb("#222222")
  // 头
  draw.circle(P(200, 175), radius: 70 * u, fill: white, stroke: oc)
  // 面朝左：鼻/下颌
  draw.line(P(132, 165), P(118, 185), stroke: oc)
  draw.line(P(118, 185), P(135, 190), stroke: oc)
  // 颈与躯干（背面在右）
  draw.bezier(P(250, 225), P(300, 250), P(270, 232), P(288, 240), stroke: oc)
  draw.bezier(P(300, 250), P(310, 420), P(312, 330), P(312, 380), stroke: oc)
  draw.bezier(P(310, 420), P(290, 560), P(305, 490), P(296, 530), stroke: oc)
  draw.bezier(P(290, 560), P(280, 720), P(285, 640), P(282, 685), stroke: oc)
  draw.bezier(P(280, 720), P(225, 755), P(260, 748), P(240, 755), stroke: oc)
  draw.bezier(P(225, 755), P(215, 620), P(220, 690), P(215, 655), stroke: oc)
  // 胸腹与手臂（轮廓）
  draw.bezier(P(150, 235), P(120, 380), P(135, 300), P(125, 345), stroke: oc)
  draw.bezier(P(120, 380), P(140, 520), P(126, 450), P(132, 490), stroke: oc)
  draw.bezier(P(140, 520), P(170, 560), P(150, 540), P(165, 550), stroke: oc)
  draw.bezier(P(170, 560), P(190, 520), P(180, 545), P(185, 530), stroke: oc)
  // 脑（颅腔内，浅灰）
  draw.circle(P(205, 155), radius: (58 * u, 44 * u), fill: rgb("#c9c9c9"), stroke: 1.2pt + DGRAY)
  // 小脑
  draw.circle(P(252, 190), radius: (22 * u, 16 * u), fill: rgb("#b0b0b0"), stroke: 1pt + DGRAY)
  // 脊髓（灰色竖直带）
  draw.line(P(212, 196), P(210, 300), P(215, 420), P(212, 560), P(215, 735), stroke: 9pt + rgb("#a8a8a8"))
  draw.line(P(212, 196), P(210, 300), P(215, 420), P(212, 560), P(215, 735), stroke: 1.2pt + DGRAY)

  // 方位箭头与标签
  // 顶部：Anterior ↔ Posterior
  T(P(45, 35), [前], size: 10.5pt)
  T(P(350, 35), [后], size: 10.5pt)
  ARR2(P(120, 30), P(290, 30), stroke: 2.2pt + black, scale: 0.55)
  // Dorsal / Superior
  T(P(180, 85), [背侧], size: 10.5pt)
  T(P(390, 85), [上], size: 10.5pt)
  ARR(P(190, 100), P(195, 155), stroke: 2.2pt + rgb("#e0602a"), scale: 0.55)
  // Rostral / Caudal 斜箭头
  T(P(60, 115), [吻侧], size: 10.5pt)
  ARR(P(95, 120), P(230, 170), stroke: 2.2pt + rgb("#e0602a"), scale: 0.55)
  T(P(300, 180), [尾侧], size: 10.5pt)
  ARR(P(255, 165), P(330, 190), stroke: 2.2pt + rgb("#e0602a"), scale: 0.55)
  // Ventral
  T(P(165, 235), [腹侧], size: 10.5pt)
  ARR(P(170, 215), P(150, 175), stroke: 2.2pt + rgb("#e0602a"), scale: 0.55)
  // Rostral / Caudal 蓝色竖直双箭头
  T(P(330, 245), [吻侧], size: 10.5pt)
  T(P(330, 565), [尾侧], size: 10.5pt)
  ARR2(P(318, 280), P(318, 540), stroke: 2.2pt + BLUE, scale: 0.55)
  // 底部 Ventral / Dorsal
  T(P(125, 625), [腹侧], size: 10.5pt)
  T(P(285, 625), [背侧], size: 10.5pt)
  ARR2(P(150, 605), P(270, 605), stroke: 2.2pt + BLUE, scale: 0.55)
  // Inferior 竖线
  T(P(440, 625), [下], size: 10.5pt)
  ARR(P(450, 90), P(450, 600), stroke: 2.2pt + black, scale: 0.55)

  // ---------- 右：脑俯视图 ----------
  // 左、右大脑半球（简化的分叶轮廓）
  let brain-outline = (
    P(690, 220), P(710, 150), P(780, 110), P(860, 120), P(900, 180), P(910, 300),
    P(880, 400), P(800, 460), P(710, 440), P(670, 350),
  )
  draw.line(..brain-outline, close: true, fill: rgb("#f2f2f2"), stroke: 2pt + black)
  // 中央纵裂
  draw.bezier(P(790, 112), P(795, 280), P(798, 190), P(792, 350), stroke: 2pt + black)
  draw.bezier(P(795, 350), P(800, 455), P(798, 400), P(800, 435), stroke: 2pt + black)
  // 脑回（两侧若干弯曲曲线）
  for i in range(10) {
    let y = 150 + i * 28
    draw.bezier(P(710, y), P(760, y + 12), P(730, y + 8), P(750, y + 4), stroke: 1.2pt + black)
    draw.bezier(P(800, y), P(870, y + 10), P(825, y + 4), P(850, y + 8), stroke: 1.2pt + black)
    draw.bezier(P(712, y + 14), P(770, y + 24), P(735, y + 22), P(755, y + 16), stroke: 1pt + black)
    draw.bezier(P(815, y + 16), P(880, y + 22), P(840, y + 12), P(865, y + 20), stroke: 1pt + black)
  }
  // 顶部 / 外侧方位
  T(P(790, 45), [内侧], size: 10.5pt)
  ARR2(P(760, 68), P(930, 68), stroke: 2.2pt + black, scale: 0.55)
  T(P(660, 100), [外侧], size: 10.5pt)
  T(P(980, 100), [外侧], size: 10.5pt)
  T(P(690, 150), [吻侧], size: 10.5pt)
  T(P(1010, 150), [前], size: 10.5pt)
  T(P(710, 465), [尾侧], size: 10.5pt)
  T(P(1010, 465), [后], size: 10.5pt)
  ARR(P(700, 490), P(700, 170), stroke: 2.2pt + black, scale: 0.55)
  ARR(P(1010, 170), P(1010, 480), stroke: 2.2pt + black, scale: 0.55)
})
