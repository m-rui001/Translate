// ============================================================
//  图：咽喉解剖（FoN_OER_32-9_Throat-Anatomy，1281x~600）
//  头颈部矢状切面：鼻腔、腭、舌、咽与会厌。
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
  // 头部轮廓（灰色，面朝右）
  draw.bezier(P(300, 60), P(420, 70), P(350, 50), P(390, 60), stroke: oc)
  draw.bezier(P(420, 70), P(540, 150), P(480, 90), P(520, 120), stroke: oc)
  draw.bezier(P(540, 150), P(570, 230), P(560, 180), P(568, 210), stroke: oc)
  // 鼻子（突出的外形）
  draw.bezier(P(570, 230), P(600, 300), P(585, 260), P(600, 285), stroke: oc)
  draw.bezier(P(600, 300), P(560, 320), P(585, 315), P(570, 322), stroke: oc)
  // 嘴与下巴
  draw.bezier(P(560, 320), P(570, 360), P(568, 335), P(570, 350), stroke: oc)
  draw.bezier(P(570, 360), P(530, 400), P(555, 385), P(545, 398), stroke: oc)
  draw.bezier(P(530, 400), P(510, 480), P(520, 430), P(515, 460), stroke: oc)
  // 下颌与颈部
  draw.bezier(P(510, 480), P(430, 560), P(475, 530), P(455, 550), stroke: oc)
  draw.bezier(P(430, 560), P(300, 560), P(360, 565), P(330, 565), stroke: oc)
  draw.bezier(P(300, 560), P(250, 500), P(280, 540), P(260, 525), stroke: oc)
  draw.bezier(P(250, 500), P(250, 120), P(245, 350), P(245, 250), stroke: oc)
  draw.bezier(P(250, 120), P(300, 60), P(265, 85), P(280, 68), stroke: oc)

  // 鼻腔（粉色，右上方）
  draw.bezier(P(400, 170), P(500, 170), P(450, 165), P(480, 168), stroke: oc)
  draw.bezier(P(500, 170), P(560, 250), P(540, 200), P(555, 225), stroke: oc)
  draw.bezier(P(560, 250), P(530, 280), P(550, 265), P(540, 278), stroke: oc)
  draw.bezier(P(530, 280), P(430, 290), P(480, 295), P(455, 292), stroke: oc)
  draw.bezier(P(430, 290), P(400, 170), P(415, 240), P(405, 210), stroke: oc)
  // 鼻甲（内部弧线）
  draw.bezier(P(450, 200), P(520, 210), P(480, 200), P(505, 205), stroke: 1.6pt + black)
  draw.bezier(P(440, 240), P(510, 245), P(470, 235), P(495, 242), stroke: 1.6pt + black)
  // 腭（浅灰带）
  draw.bezier(P(420, 295), P(520, 295), P(460, 290), P(495, 292), stroke: 1.8pt + black)
  draw.bezier(P(520, 295), P(560, 320), P(545, 310), P(555, 318), stroke: 1.8pt + black)
  draw.bezier(P(430, 320), P(500, 315), P(460, 322), P(485, 318), stroke: 1.8pt + black)
  // 舌（紫色）
  draw.bezier(P(420, 370), P(500, 350), P(450, 355), P(480, 350), stroke: oc)
  draw.bezier(P(500, 350), P(540, 380), P(525, 360), P(535, 372), stroke: oc)
  draw.bezier(P(540, 380), P(510, 420), P(530, 400), P(520, 415), stroke: oc)
  draw.bezier(P(510, 420), P(430, 430), P(480, 430), P(455, 432), stroke: oc)
  draw.bezier(P(430, 430), P(420, 370), P(415, 400), P(418, 385), stroke: oc)
  // 咽（粉色通道，向下）
  draw.bezier(P(380, 295), P(390, 300), P(380, 380), P(392, 380), stroke: oc)
  draw.bezier(P(390, 300), P(400, 420), P(398, 360), P(402, 395), stroke: oc)
  draw.bezier(P(380, 500), P(400, 420), P(385, 460), P(395, 440), stroke: oc)
  draw.bezier(P(380, 500), P(370, 500), P(375, 505), P(372, 502), stroke: oc)
  draw.bezier(P(370, 380), P(380, 380), P(372, 470), P(392, 470), stroke: oc)
  // 会厌（小舌状）
  draw.bezier(P(400, 400), P(420, 390), P(408, 393), P(415, 390), stroke: oc)
  draw.bezier(P(420, 390), P(430, 425), P(427, 405), P(430, 418), stroke: oc)
  draw.bezier(P(430, 425), P(405, 435), P(420, 432), P(412, 436), stroke: oc)
  draw.bezier(P(405, 435), P(400, 400), P(398, 420), P(399, 410), stroke: oc)

  // ---------- 标签 ----------
  T(P(560, 150), [鼻腔], size: 9pt, anchor: "start")
  draw.line(P(570, 160), P(520, 205), stroke: 1.8pt + black)
  T(P(180, 330), [腭], size: 9pt, anchor: "east")
  draw.line(P(190, 340), P(440, 322), stroke: 1.8pt + black)
  T(P(640, 330), [舌], size: 9pt, anchor: "start")
  draw.line(P(635, 335), P(525, 385), stroke: 1.8pt + black)
  T(P(180, 390), [咽], size: 9pt, anchor: "east")
  draw.line(P(190, 400), P(380, 410), stroke: 1.8pt + black)
  T(P(530, 480), [会厌], size: 9pt, anchor: "start")
  draw.line(P(525, 485), P(425, 420), stroke: 1.8pt + black)
})
