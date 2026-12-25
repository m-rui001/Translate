// ============================================================
//  图：小脑的分叶（FoN_OER_37-1_Cerebellar-Lobes，1281x~600）
//  左：小脑展开图（前叶绿、后叶蓝、绒球小结叶深绿）；
//  右：相应分区示意。标注前叶、后叶与绒球小结叶。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  let oc = 2.4pt + black
  // ---------- 左：小脑展开（三色区） ----------
  // 前叶（浅绿，顶部）
  draw.bezier(P(250, 170), P(330, 60), P(280, 110), P(310, 75), stroke: oc)
  draw.bezier(P(330, 60), P(500, 40), P(400, 40), P(460, 38), stroke: oc)
  draw.bezier(P(500, 40), P(640, 70), P(580, 40), P(620, 55), stroke: oc)
  draw.bezier(P(640, 70), P(690, 150), P(670, 100), P(685, 125), stroke: oc)
  draw.bezier(P(690, 150), P(500, 155), P(600, 160), P(550, 158), stroke: oc)
  draw.bezier(P(500, 155), P(250, 170), P(380, 165), P(320, 170), stroke: oc)
  // 后叶（浅蓝，左右两半球）
  draw.bezier(P(150, 300), P(180, 180), P(155, 240), P(165, 200), stroke: oc)
  draw.bezier(P(180, 180), P(260, 170), P(210, 170), P(240, 170), stroke: oc)
  draw.bezier(P(260, 170), P(380, 200), P(320, 180), P(360, 190), stroke: oc)
  draw.bezier(P(380, 200), P(480, 210), P(430, 210), P(460, 210), stroke: oc)
  draw.bezier(P(480, 210), P(500, 290), P(492, 245), P(498, 270), stroke: oc)
  draw.bezier(P(500, 290), P(450, 380), P(480, 340), P(465, 370), stroke: oc)
  draw.bezier(P(450, 380), P(360, 430), P(410, 410), P(380, 428), stroke: oc)
  draw.bezier(P(360, 430), P(280, 420), P(330, 435), P(300, 428), stroke: oc)
  draw.bezier(P(280, 420), P(240, 360), P(265, 400), P(250, 380), stroke: oc)
  draw.bezier(P(240, 360), P(300, 300), P(260, 330), P(280, 310), stroke: oc)
  // 右半球后叶
  draw.bezier(P(520, 210), P(650, 160), P(560, 180), P(610, 165), stroke: oc)
  draw.bezier(P(650, 160), P(720, 170), P(690, 160), P(710, 165), stroke: oc)
  draw.bezier(P(720, 170), P(760, 290), P(745, 210), P(758, 250), stroke: oc)
  draw.bezier(P(760, 290), P(730, 390), P(755, 340), P(745, 375), stroke: oc)
  draw.bezier(P(730, 390), P(660, 430), P(700, 415), P(680, 428), stroke: oc)
  draw.bezier(P(660, 430), P(560, 420), P(610, 435), P(585, 428), stroke: oc)
  draw.bezier(P(560, 420), P(520, 360), P(545, 400), P(530, 385), stroke: oc)
  draw.bezier(P(520, 360), P(560, 300), P(530, 330), P(545, 315), stroke: oc)
  // 绒球小结叶（深绿，底部中线两侧小团）
  for (cx, cy) in ((450, 440), (560, 440)) {
    draw.circle(P(cx, cy), radius: (30 * u, 22 * u), fill: rgb("#2a7a5a"), stroke: oc)
  }
  // 小脑叶片纹（若干弧线）
  for i in range(5) {
    draw.bezier(P(280 + i * 8, 120 + i * 6), P(520, 100 + i * 10), P(390, 110 + i * 8), P(450, 105 + i * 9), stroke: 1.2pt + rgb("#555555"))
    draw.bezier(P(200 + i * 6, 260 + i * 14), P(450, 230 + i * 14), P(300, 245 + i * 14), P(380, 240 + i * 14), stroke: 1.2pt + rgb("#555555"))
    draw.bezier(P(540, 230 + i * 14), P(740 - i * 6, 260 + i * 14), P(620, 240 + i * 14), P(680, 245 + i * 14), stroke: 1.2pt + rgb("#555555"))
  }
  // 灰底框（绒球小结叶虚线框）
  draw.rect(P(390, 200), P(600, 240), fill: none, stroke: 2pt + black, radius: 0.1)

  // ---------- 右：分区示意 ----------
  // 前叶（浅绿）
  draw.bezier(P(780, 200), P(860, 80), P(800, 140), P(830, 95), stroke: oc)
  draw.bezier(P(860, 80), P(1000, 60), P(900, 60), P(950, 55), stroke: oc)
  draw.bezier(P(1000, 60), P(1080, 80), P(1040, 60), P(1065, 70), stroke: oc)
  draw.bezier(P(1080, 80), P(1150, 200), P(1130, 120), P(1145, 160), stroke: oc)
  draw.bezier(P(1150, 200), P(1000, 235), P(1080, 225), P(1040, 232), stroke: oc)
  draw.bezier(P(1000, 235), P(780, 200), P(880, 220), P(830, 212), stroke: oc)
  // 后叶（浅蓝）
  draw.bezier(P(740, 360), P(760, 230), P(740, 290), P(750, 255), stroke: oc)
  draw.bezier(P(760, 230), P(1000, 235), P(860, 230), P(940, 232), stroke: oc)
  draw.bezier(P(1000, 235), P(1190, 270), P(1100, 225), P(1160, 245), stroke: oc)
  draw.bezier(P(1190, 270), P(1170, 400), P(1185, 330), P(1178, 370), stroke: oc)
  draw.bezier(P(1170, 400), P(1000, 460), P(1100, 440), P(1050, 460), stroke: oc)
  draw.bezier(P(1000, 460), P(790, 400), P(900, 450), P(840, 425), stroke: oc)
  draw.bezier(P(790, 400), P(740, 360), P(760, 385), P(745, 375), stroke: oc)
  // 绒球小结叶（底部长条）
  draw.rect(P(820, 470), P(1130, 500), fill: rgb("#888888"), stroke: oc, radius: 0.1)

  // ---------- 标签 ----------
  T(P(700, 110), [前叶], size: 8.5pt, anchor: "start")
  draw.line(P(695, 120), P(640, 140), stroke: 1.8pt + black)
  draw.line(P(695, 120), P(760, 150), stroke: 1.8pt + black)
  T(P(760, 440), [后叶], size: 8.5pt, anchor: "east")
  draw.line(P(765, 430), P(700, 380), stroke: 1.8pt + black)
  draw.line(P(765, 430), P(810, 430), stroke: 1.8pt + black)
  T(P(230, 390), [绒球小结], size: 8.5pt, anchor: "start")
  T(P(230, 418), [叶], size: 8.5pt, anchor: "start")
  draw.line(P(340, 380), P(450, 285), stroke: 1.8pt + black)
  T(P(1000, 540), [绒球小结叶], size: 8.5pt)
  draw.line(P(1000, 525), P(1000, 505), stroke: 1.8pt + black)
})
