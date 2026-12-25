// ============================================================
//  图：鼻与嗅上皮解剖（FoN_OER_33-1_Nose-Anatomy，1281x~550）
//  矢状切面：嗅球与嗅神经穿过筛板分布于嗅上皮；右放大框示
//  嗅上皮、筛板与嗅球关系。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  let oc = 2.2pt + black
  // ---------- 头矢状切面 ----------
  // 头部皮肤轮廓（米黄）
  draw.bezier(P(180, 220), P(260, 40), P(200, 110), P(230, 60), stroke: oc)
  draw.bezier(P(260, 40), P(480, 20), P(350, 15), P(430, 18), stroke: oc)
  draw.bezier(P(480, 20), P(560, 80), P(520, 40), P(545, 60), stroke: oc)
  draw.bezier(P(560, 80), P(580, 200), P(580, 130), P(585, 170), stroke: oc)
  draw.bezier(P(580, 200), P(540, 240), P(570, 225), P(555, 240), stroke: oc)
  // 鼻子
  draw.bezier(P(540, 240), P(590, 300), P(565, 265), P(590, 290), stroke: oc)
  draw.bezier(P(590, 300), P(540, 330), P(570, 330), P(552, 335), stroke: oc)
  draw.bezier(P(540, 330), P(560, 380), P(550, 350), P(558, 370), stroke: oc)
  draw.bezier(P(560, 380), P(520, 420), P(545, 405), P(530, 418), stroke: oc)
  draw.bezier(P(520, 420), P(430, 440), P(475, 435), P(450, 440), stroke: oc)
  // 下颌与颈
  draw.bezier(P(430, 440), P(420, 500), P(428, 460), P(422, 485), stroke: oc)
  draw.bezier(P(420, 500), P(360, 510), P(390, 510), P(372, 512), stroke: oc)
  draw.bezier(P(360, 510), P(300, 480), P(340, 505), P(315, 495), stroke: oc)
  draw.bezier(P(300, 480), P(300, 340), P(295, 420), P(295, 380), stroke: oc)
  draw.bezier(P(300, 340), P(180, 300), P(250, 330), P(215, 315), stroke: oc)
  draw.bezier(P(180, 300), P(180, 220), P(175, 265), P(175, 240), stroke: oc)

  // 鼻腔（粉红）
  draw.bezier(P(340, 190), P(420, 180), P(375, 178), P(400, 180), stroke: oc)
  draw.bezier(P(420, 180), P(490, 200), P(460, 185), P(480, 195), stroke: oc)
  draw.bezier(P(490, 200), P(470, 280), P(485, 240), P(480, 265), stroke: oc)
  draw.bezier(P(470, 280), P(420, 300), P(450, 295), P(430, 300), stroke: oc)
  draw.bezier(P(420, 300), P(340, 290), P(380, 300), P(360, 295), stroke: oc)
  draw.bezier(P(340, 290), P(340, 190), P(335, 240), P(336, 215), stroke: oc)
  // 腭（米黄带）
  draw.bezier(P(330, 300), P(470, 300), P(400, 310), P(440, 310), stroke: oc)
  draw.bezier(P(470, 300), P(520, 340), P(500, 320), P(515, 335), stroke: oc)
  draw.bezier(P(520, 340), P(330, 350), P(430, 350), P(380, 352), stroke: oc)
  draw.bezier(P(330, 350), P(330, 300), P(325, 325), P(326, 312), stroke: oc)
  // 大脑（灰色，顶部）
  draw.bezier(P(360, 130), P(390, 70), P(370, 100), P(380, 80), stroke: oc)
  draw.bezier(P(390, 70), P(500, 60), P(440, 60), P(475, 58), stroke: oc)
  draw.bezier(P(500, 60), P(540, 100), P(530, 75), P(538, 90), stroke: oc)
  draw.bezier(P(540, 100), P(520, 160), P(535, 130), P(525, 150), stroke: oc)
  draw.bezier(P(520, 160), P(430, 170), P(480, 175), P(455, 172), stroke: oc)
  draw.bezier(P(430, 170), P(360, 130), P(395, 160), P(375, 148), stroke: oc)
  // 脑回
  for i in range(4) {
    draw.bezier(P(400 + i * 28, 110 + i * 4), P(420 + i * 28, 90 + i * 4), P(408 + i * 28, 102 + i * 4), P(415 + i * 28, 95 + i * 4), stroke: 1.2pt + rgb("#666666"))
  }

  // 嗅球（黄色小椭圆）与嗅神经（黄色细丝，穿过筛板）
  draw.circle(P(430, 185), radius: (30 * u, 10 * u), fill: rgb("#f0d040"), stroke: 1.8pt + black)
  // 嗅神经丝（向下进入鼻腔）
  for i in range(14) {
    let x = 395 + i * 5
    draw.line(P(x, 190), P(x - 2, 210), stroke: 1.6pt + rgb("#c0a000"))
  }
  // 筛板（黄色小横板）
  draw.rect(P(385, 183), P(475, 192), fill: rgb("#f0d040"), stroke: 1.4pt + black)
  // 放大框
  draw.rect(P(385, 178), P(475, 214), fill: none, stroke: 1.4pt + black)
  draw.line(P(475, 178), P(730, 80), stroke: 1.4pt + black)
  draw.line(P(475, 214), P(730, 260), stroke: 1.4pt + black)

  // ---------- 右：放大框 ----------
  draw.rect(P(730, 80), P(1140, 290), fill: white, stroke: 2pt + black)
  // 框内：上方脑与嗅球（灰色+黄色）
  draw.bezier(P(730, 150), P(820, 90), P(760, 115), P(790, 98), stroke: oc)
  draw.bezier(P(820, 90), P(1140, 80), P(950, 80), P(1050, 78), stroke: oc)
  draw.bezier(P(1140, 80), P(1140, 140), P(1145, 105), P(1142, 125), stroke: oc)
  // 嗅球（黄色椭圆）
  draw.circle(P(870, 150), radius: (70 * u, 18 * u), fill: rgb("#f0d040"), stroke: 2pt + black)
  // 嗅神经束（黄色柱）
  draw.rect(P(820, 155), P(840, 200), fill: rgb("#f0d040"), stroke: 1.6pt + black)
  draw.rect(P(860, 155), P(880, 200), fill: rgb("#f0d040"), stroke: 1.6pt + black)
  // 筛板（黄色板）
  draw.rect(P(740, 185), P(1130, 200), fill: rgb("#f0d040"), stroke: 1.8pt + black)
  // 嗅上皮（粉红带）
  draw.rect(P(740, 200), P(1130, 260), fill: rgb("#e8b8a8"), stroke: 1.6pt + black)
  // 上皮内神经元（绿/粉小柱）与纤毛
  for i in range(9) {
    let x = 760 + i * 40
    draw.rect(P(x, 210), P(x + 10, 245), fill: rgb("#8ac8a0"), stroke: 1.2pt + black)
    draw.line(P(x + 5, 245), P(x + 5, 262), stroke: 1.2pt + black)
  }
  // 框内标签
  T(P(1000, 120), [嗅神经], size: 12pt, anchor: "start")
  draw.line(P(1000, 132), P(885, 170), stroke: 1.6pt + black)
  T(P(1050, 50), [嗅球], size: 12pt, anchor: "start")
  draw.line(P(1050, 62), P(920, 130), stroke: 1.6pt + black)
  T(P(780, 330), [嗅], size: 12pt, anchor: "start")
  T(P(780, 358), [上皮], size: 12pt, anchor: "start")
  draw.line(P(810, 320), P(810, 262), stroke: 1.6pt + black)
  T(P(1000, 330), [筛], size: 12pt, anchor: "start")
  T(P(1000, 358), [板], size: 12pt, anchor: "start")
  draw.line(P(1000, 320), P(1000, 202), stroke: 1.6pt + black)

  // ---------- 左图标签 ----------
  T(P(300, 100), [嗅球], size: 13pt, anchor: "end")
  draw.line(P(305, 105), P(420, 180), stroke: 1.6pt + black)
  T(P(280, 200), [嗅], size: 13pt, anchor: "end")
  T(P(280, 228), [神经], size: 13pt, anchor: "end")
  draw.line(P(285, 210), P(395, 200), stroke: 1.6pt + black)
  T(P(230, 310), [鼻], size: 13pt, anchor: "end")
  T(P(230, 338), [腔], size: 13pt, anchor: "end")
  draw.line(P(240, 320), P(350, 270), stroke: 1.6pt + black)
  T(P(210, 400), [腭], size: 13pt, anchor: "end")
  draw.line(P(220, 400), P(330, 350), stroke: 1.6pt + black)
  T(P(560, 430), [筛板], size: 13pt)
  draw.line(P(560, 415), P(475, 195), stroke: 1.6pt + black)
})
