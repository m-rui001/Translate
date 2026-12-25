// ============================================================
//  图：味觉通路（FoN_OER_32-10_Taste-Pathway，1281x~600）
//  左：舌与咽喉味蕾经第 VII、IX、X 对脑神经传到延髓孤束核；
//  右：延髓孤束核 -> 丘脑腹后内侧核 -> 味觉皮层。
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

  // ---------- 左：头部侧面 ----------
  let oc = 2.4pt + black
  // 头部轮廓（面朝右）
  draw.bezier(P(200, 90), P(260, 40), P(225, 55), P(245, 42), stroke: oc)
  draw.bezier(P(260, 40), P(360, 40), P(310, 35), P(335, 36), stroke: oc)
  draw.bezier(P(360, 40), P(410, 100), P(395, 65), P(408, 85), stroke: oc)
  draw.bezier(P(410, 100), P(420, 130), P(415, 115), P(420, 122), stroke: oc)
  // 鼻子
  draw.bezier(P(420, 130), P(450, 170), P(435, 150), P(445, 160), stroke: oc)
  draw.bezier(P(450, 170), P(425, 185), P(440, 180), P(432, 185), stroke: oc)
  // 嘴唇
  draw.bezier(P(425, 185), P(440, 200), P(432, 192), P(438, 196), stroke: oc)
  draw.bezier(P(440, 200), P(420, 212), P(436, 206), P(430, 210), stroke: oc)
  // 下颌与颈部
  draw.bezier(P(420, 212), P(410, 260), P(415, 235), P(412, 248), stroke: oc)
  draw.bezier(P(410, 260), P(360, 290), P(385, 278), P(372, 288), stroke: oc)
  draw.bezier(P(360, 290), P(230, 300), P(300, 295), P(265, 298), stroke: oc)
  draw.bezier(P(230, 300), P(210, 470), P(218, 380), P(212, 430), stroke: oc)
  draw.bezier(P(210, 470), P(300, 500), P(250, 490), P(280, 500), stroke: oc)
  draw.bezier(P(300, 500), P(320, 380), P(312, 440), P(318, 410), stroke: oc)
  draw.bezier(P(320, 380), P(360, 290), P(340, 330), P(355, 305), stroke: oc)
  // 大脑（灰色）
  draw.bezier(P(230, 110), P(280, 65), P(250, 85), P(265, 70), stroke: oc)
  draw.bezier(P(280, 65), P(370, 80), P(325, 65), P(350, 70), stroke: oc)
  draw.bezier(P(370, 80), P(390, 140), P(385, 105), P(390, 125), stroke: oc)
  draw.bezier(P(390, 140), P(330, 175), P(365, 160), P(350, 172), stroke: oc)
  draw.bezier(P(330, 175), P(240, 155), P(285, 175), P(260, 168), stroke: oc)
  draw.bezier(P(240, 155), P(230, 110), P(232, 135), P(228, 120), stroke: oc)
  // 脑回纹理
  for i in range(4) {
    draw.bezier(P(260 + i * 22, 120 - i * 4), P(275 + i * 22, 100 - i * 4), P(265 + i * 22, 112 - i * 4), P(272 + i * 22, 105 - i * 4), stroke: 1.2pt + rgb("#666666"))
  }
  // 小脑（左下）
  draw.bezier(P(215, 150), P(250, 135), P(228, 140), P(240, 135), stroke: oc)
  draw.bezier(P(250, 135), P(265, 165), P(262, 148), P(265, 158), stroke: oc)
  draw.bezier(P(265, 165), P(235, 180), P(252, 175), P(242, 180), stroke: oc)
  draw.bezier(P(235, 180), P(215, 150), P(222, 168), P(216, 160), stroke: oc)
  // 舌（紫色）
  draw.bezier(P(340, 230), P(400, 225), P(365, 222), P(385, 222), stroke: oc)
  draw.bezier(P(400, 225), P(415, 245), P(412, 232), P(415, 240), stroke: oc)
  draw.bezier(P(415, 245), P(390, 265), P(405, 258), P(398, 264), stroke: oc)
  draw.bezier(P(390, 265), P(340, 260), P(365, 268), P(350, 266), stroke: oc)
  draw.bezier(P(340, 260), P(340, 230), P(334, 245), P(336, 235), stroke: oc)
  // 舌乳头与味蕾（星形小点）
  for (x, y) in ((370, 232), (388, 232), (400, 240)) {
    for k in range(5) {
      draw.line(P(x, y), P(x + calc.cos(k * 72deg) * 8, y + calc.sin(k * 72deg) * 8), stroke: 1.4pt + black)
    }
  }
  // 脑干与孤束核（红点）
  draw.bezier(P(300, 200), P(320, 300), P(305, 240), P(318, 275), stroke: oc)
  draw.bezier(P(320, 300), P(345, 295), P(332, 305), P(342, 302), stroke: oc)
  draw.bezier(P(345, 295), P(330, 200), P(342, 250), P(335, 220), stroke: oc)
  draw.bezier(P(330, 200), P(300, 200), P(315, 195), P(305, 195), stroke: oc)
  draw.circle(P(318, 240), radius: 0.055, fill: rgb("#c0302a"), stroke: 1pt + black)
  // 脑神经（连接线）
  draw.bezier(P(330, 255), P(375, 250), P(350, 255), P(365, 252), stroke: 1.8pt + black)
  draw.bezier(P(325, 265), P(385, 258), P(355, 268), P(372, 264), stroke: 1.8pt + black)
  draw.bezier(P(335, 275), P(370, 285), P(350, 280), P(362, 284), stroke: 1.8pt + black)

  // ---------- 右：冠状脑切面 + 延髓 ----------
  // 冠状切面（米色）
  draw.bezier(P(810, 110), P(870, 60), P(830, 80), P(850, 65), stroke: oc)
  draw.bezier(P(870, 60), P(950, 70), P(910, 55), P(935, 62), stroke: oc)
  draw.bezier(P(950, 70), P(1010, 110), P(985, 80), P(1005, 95), stroke: oc)
  draw.bezier(P(1010, 110), P(1010, 190), P(1015, 140), P(1015, 165), stroke: oc)
  draw.bezier(P(1010, 190), P(950, 215), P(990, 205), P(970, 215), stroke: oc)
  draw.bezier(P(950, 215), P(870, 210), P(915, 220), P(890, 216), stroke: oc)
  draw.bezier(P(870, 210), P(810, 190), P(840, 205), P(822, 200), stroke: oc)
  draw.bezier(P(810, 190), P(810, 110), P(805, 150), P(805, 130), stroke: oc)
  // 皮层褶皱
  for i in range(6) {
    draw.bezier(P(830 + i * 25, 100 + i * 4), P(840 + i * 25, 80 + i * 4), P(832 + i * 25, 92 + i * 4), P(838 + i * 25, 85 + i * 4), stroke: 1.2pt + rgb("#8a7a5a"))
  }
  // 中线
  draw.line(P(910, 60), P(910, 130), stroke: 2pt + black)
  draw.line(P(910, 180), P(910, 215), stroke: 2pt + black)
  // 丘脑（米色椭圆）与红点
  draw.circle(P(900, 155), radius: (26 * u, 18 * u), fill: rgb("#e8d8b8"), stroke: 1.8pt + black)
  draw.circle(P(900, 150), radius: 0.06, fill: rgb("#c0302a"), stroke: 1pt + black)
  // 味觉皮层（红点，外侧裂附近）
  draw.circle(P(840, 140), radius: 0.06, fill: rgb("#c0302a"), stroke: 1pt + black)

  // 延髓横切面（下方）
  draw.bezier(P(810, 290), P(860, 260), P(825, 275), P(845, 265), stroke: oc)
  draw.bezier(P(860, 260), P(920, 265), P(890, 258), P(910, 262), stroke: oc)
  draw.bezier(P(920, 265), P(950, 300), P(940, 280), P(948, 292), stroke: oc)
  draw.bezier(P(950, 300), P(930, 350), P(945, 325), P(940, 340), stroke: oc)
  draw.bezier(P(930, 350), P(880, 360), P(915, 360), P(895, 362), stroke: oc)
  draw.bezier(P(880, 360), P(830, 350), P(860, 360), P(845, 355), stroke: oc)
  draw.bezier(P(830, 350), P(810, 290), P(815, 320), P(808, 305), stroke: oc)
  // 延髓内纹理与核团：孤束核（红点 + 蓝色）
  draw.circle(P(890, 300), radius: (20 * u, 12 * u), fill: rgb("#7fb0dc"), stroke: 1.4pt + black)
  draw.circle(P(885, 300), radius: 0.055, fill: rgb("#c0302a"), stroke: 1pt + black)
  draw.bezier(P(900, 330), P(920, 340), P(905, 335), P(915, 340), stroke: 1.2pt + rgb("#666666"))
  draw.bezier(P(850, 330), P(875, 342), P(860, 338), P(870, 342), stroke: 1.2pt + rgb("#666666"))
  // 箭头：延髓 -> 丘脑 -> 味觉皮层
  ARR(P(910, 265), P(905, 178), stroke: 2pt + black, scale: 0.45)
  ARR(P(875, 150), P(848, 140), stroke: 2pt + black, scale: 0.45)

  // ---------- 标签 ----------
  T(P(185, 390), [核], size: 9pt, anchor: "east")
  T(P(185, 416), [孤束], size: 9pt, anchor: "east")
  T(P(185, 442), [束], size: 9pt, anchor: "east")
  draw.line(P(192, 400), P(315, 252), stroke: 1.4pt + black)
  T(P(380, 330), [脑神经], size: 9pt)
  T(P(380, 356), [神经 X], size: 9pt)
  draw.line(P(375, 322), P(332, 262), stroke: 1.4pt + black)
  T(P(520, 500), [脑神经], size: 9pt)
  T(P(520, 526), [神经 VII], size: 9pt)
  draw.line(P(500, 492), P(378, 262), stroke: 1.4pt + black)
  T(P(330, 540), [脑神经], size: 9pt)
  T(P(330, 566), [神经 IX], size: 9pt)
  draw.line(P(330, 528), P(338, 288), stroke: 1.4pt + black)

  T(P(790, 130), [味觉皮层], size: 9pt, anchor: "east")
  draw.line(P(795, 128), P(835, 138), stroke: 1.4pt + black)
  T(P(790, 172), [腹后], size: 9pt, anchor: "east")
  T(P(790, 198), [内侧], size: 9pt, anchor: "east")
  T(P(790, 224), [丘脑核团], size: 9pt, anchor: "east")
  draw.line(P(795, 180), P(888, 155), stroke: 1.4pt + black)
  T(P(1020, 292), [核], size: 9pt, anchor: "start")
  T(P(1020, 318), [孤束], size: 9pt, anchor: "start")
  draw.line(P(1014, 300), P(898, 300), stroke: 1.4pt + black)
  T(P(880, 410), [延髓], size: 9pt)
})
