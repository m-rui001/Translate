// ============================================================
//  图：颅神经（FoN_OER_20-2_Cranial-Nerves，1281x701）
//  脑腹侧面示意，标注 CN II–CN XII 的发出位置与功能类型：
//  紫色=感觉（传入）、黄色=运动（传出）、蓝色=混合。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 701 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let SENS = rgb("#7a5ac8")
#let MOT = rgb("#f2c94c")
#let MIX = rgb("#3f8fd0")
// 神经根小块
#let root(x, y, w: 26, h: 14, col: SENS) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: col, stroke: 1pt + black, radius: 0.04)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 701), fill: white, stroke: none)

  // 大脑半球轮廓（顶部两叶）
  draw.bezier(P(340, 260), P(360, 140), P(340, 200), P(350, 165), stroke: 2.2pt + black)
  draw.bezier(P(360, 140), P(500, 55), P(420, 90), P(460, 65), stroke: 2.2pt + black)
  draw.bezier(P(500, 55), P(610, 110), P(560, 70), P(590, 90), stroke: 2.2pt + black)
  draw.bezier(P(610, 110), P(640, 150), P(625, 130), P(632, 142), stroke: 2.2pt + black)
  draw.bezier(P(640, 150), P(670, 110), P(655, 130), P(662, 120), stroke: 2.2pt + black)
  draw.bezier(P(670, 110), P(780, 55), P(700, 90), P(740, 70), stroke: 2.2pt + black)
  draw.bezier(P(780, 55), P(920, 140), P(840, 90), P(880, 110), stroke: 2.2pt + black)
  draw.bezier(P(920, 140), P(940, 260), P(930, 200), P(935, 230), stroke: 2.2pt + black)
  // 颞叶（两侧）
  draw.bezier(P(340, 260), P(330, 370), P(330, 320), P(330, 350), stroke: 2.2pt + black)
  draw.bezier(P(330, 370), P(450, 390), P(390, 385), P(430, 390), stroke: 2.2pt + black)
  draw.bezier(P(940, 260), P(950, 370), P(950, 320), P(950, 350), stroke: 2.2pt + black)
  draw.bezier(P(950, 370), P(830, 390), P(890, 385), P(850, 390), stroke: 2.2pt + black)
  // 脑干（脑桥 + 延髓）
  draw.line(..(P(500, 400), P(640, 360), P(780, 400), P(800, 470), P(740, 500), P(640, 510), P(540, 500), P(480, 470)), close: true, fill: rgb("#f4efe6"), stroke: 2pt + black)
  for i in range(5) {
    draw.bezier(P(520, 410 + i * 14), P(640, 405 + i * 14), P(570, 404 + i * 14), P(710, 408 + i * 14), stroke: 0.9pt + DGRAY)
  }
  draw.line(..(P(570, 500), P(640, 510), P(710, 500), P(690, 610), P(670, 660), P(640, 680), P(610, 660), P(590, 610)), close: true, fill: rgb("#f4efe6"), stroke: 2pt + black)

  // 各颅神经根（彩色）
  root(605, 165, w: 26, h: 36, col: SENS)  // 视神经 II（左右）
  root(675, 165, w: 26, h: 36, col: SENS)
  root(640, 270, w: 20, h: 24, col: MOT)   // 动眼 III
  root(555, 320, w: 20, h: 16, col: MOT)   // 滑车 IV
  root(505, 380, w: 34, h: 26, col: MIX)   // 三叉 V
  root(775, 380, w: 34, h: 26, col: MIX)
  root(640, 455, w: 22, h: 16, col: MOT)   // 展神经 VI
  root(510, 490, w: 34, h: 24, col: MIX)   // 面神经 VII
  root(500, 535, w: 34, h: 24, col: MIX)   // 前庭蜗 VIII（蓝色）
  root(780, 490, w: 34, h: 24, col: MIX)
  root(790, 535, w: 34, h: 24, col: MIX)
  root(520, 580, w: 30, h: 18, col: MIX)   // 舌咽 IX
  root(760, 580, w: 30, h: 18, col: MIX)   // 迷走 X
  root(820, 610, w: 30, h: 18, col: MIX)   // 副 XI
  root(600, 640, w: 30, h: 16, col: MOT)   // 舌下 XII
  root(680, 640, w: 30, h: 16, col: MOT)

  // 左侧标签
  T(P(140, 160), [视神经（CN II）], size: 10pt, anchor: "end")
  ARR(P(145, 162), P(592, 165), stroke: 0.8pt + black, scale: 0.4)
  T(P(130, 320), [滑车神经 (CN IV)], size: 10pt, anchor: "end")
  ARR(P(135, 320), P(545, 320), stroke: 0.8pt + black, scale: 0.4)
  T(P(140, 490), [面神经 (CN VII)], size: 10pt, anchor: "end")
  ARR(P(145, 490), P(495, 492), stroke: 0.8pt + black, scale: 0.4)
  T(P(110, 560), [舌咽神经 (CN IX)], size: 10pt, anchor: "end")
  ARR(P(115, 562), P(505, 578), stroke: 0.8pt + black, scale: 0.4)
  T(P(110, 610), [舌下神经 (CN XII)], size: 10pt, anchor: "end")
  ARR(P(115, 610), P(588, 640), stroke: 0.8pt + black, scale: 0.4)

  // 右侧标签
  T(P(870, 270), [动眼神经 (CN III)], size: 10pt, anchor: "start")
  ARR(P(865, 270), P(650, 270), stroke: 0.8pt + black, scale: 0.4)
  T(P(850, 385), [三叉神经 (CN V)], size: 10pt, anchor: "start")
  ARR(P(845, 385), P(792, 382), stroke: 0.8pt + black, scale: 0.4)
  T(P(890, 445), [展神经 (CN VI)], size: 10pt, anchor: "start")
  ARR(P(885, 445), P(652, 455), stroke: 0.8pt + black, scale: 0.4)
  T(P(890, 505), [前庭蜗神经 (CN VIII)], size: 10pt, anchor: "start")
  ARR(P(885, 505), P(805, 535), stroke: 0.8pt + black, scale: 0.4)
  T(P(880, 570), [迷走神经 (CN X)], size: 10pt, anchor: "start")
  ARR(P(875, 570), P(780, 580), stroke: 0.8pt + black, scale: 0.4)
  T(P(890, 620), [脊髓副神经 (CN XI)], size: 10pt, anchor: "start")
  ARR(P(885, 620), P(835, 610), stroke: 0.8pt + black, scale: 0.4)

  // 图例
  root(470, 640, w: 26, h: 16, col: SENS)
  T(P(500, 640), [感觉 (传入) 信息], size: 10pt, anchor: "start")
  root(470, 675, w: 26, h: 16, col: MOT)
  T(P(500, 675), [运动 (传出) 信息], size: 10pt, anchor: "start")
  root(470, 710, w: 26, h: 16, col: MIX)
  T(P(500, 710), [混合 (两者) 信息], size: 10pt, anchor: "start")
})
