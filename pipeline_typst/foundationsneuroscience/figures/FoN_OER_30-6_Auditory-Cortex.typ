// ============================================================
//  图：听觉皮层（FoN_OER_30-6_Auditory-Cortex，1281x~550）
//  大脑外侧面：外侧裂下方的颞上回——橙色区为初级听觉皮层，
//  深绿色区为次级听觉皮层；右下方为小脑。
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

  // 大脑轮廓
  let oc = 2.4pt + black
  draw.bezier(P(300, 420), P(350, 250), P(310, 330), P(325, 280), stroke: oc)
  draw.bezier(P(350, 250), P(500, 120), P(410, 170), P(450, 135), stroke: oc)
  draw.bezier(P(500, 120), P(700, 90), P(600, 90), P(660, 85), stroke: oc)
  draw.bezier(P(700, 90), P(870, 130), P(790, 95), P(840, 110), stroke: oc)
  draw.bezier(P(870, 130), P(980, 250), P(930, 180), P(965, 215), stroke: oc)
  draw.bezier(P(980, 250), P(950, 360), P(975, 300), P(968, 335), stroke: oc)
  draw.bezier(P(950, 360), P(830, 440), P(900, 410), P(870, 430), stroke: oc)
  draw.bezier(P(830, 440), P(650, 430), P(760, 450), P(700, 445), stroke: oc)
  draw.bezier(P(650, 430), P(560, 480), P(610, 465), P(585, 480), stroke: oc)
  draw.bezier(P(560, 480), P(460, 470), P(520, 490), P(490, 485), stroke: oc)
  draw.bezier(P(460, 470), P(370, 460), P(420, 475), P(395, 470), stroke: oc)
  draw.bezier(P(370, 460), P(300, 420), P(330, 450), P(315, 435), stroke: oc)

  // 脑回（浅灰线条）
  for i in range(8) {
    draw.bezier(P(380 + i * 60, 300 - i * 8), P(430 + i * 60, 230 - i * 8), P(400 + i * 60, 270 - i * 8), P(420 + i * 60, 245 - i * 8), stroke: 1.4pt + rgb("#666666"))
  }
  for i in range(5) {
    draw.bezier(P(400 + i * 70, 380), P(440 + i * 70, 340), P(415 + i * 70, 365), P(435 + i * 70, 350), stroke: 1.4pt + rgb("#666666"))
  }
  // 外侧裂（Sylvian fissure）
  draw.bezier(P(360, 380), P(560, 340), P(440, 375), P(500, 350), stroke: 2.4pt + black)
  draw.bezier(P(560, 340), P(760, 355), P(660, 340), P(710, 350), stroke: 2.4pt + black)
  // 初级听觉皮层（橙色，颞上回）
  draw.bezier(P(560, 345), P(700, 340), P(620, 335), P(670, 335), stroke: 1.8pt + black)
  draw.bezier(P(700, 340), P(760, 370), P(740, 350), P(755, 360), stroke: 1.8pt + black)
  draw.bezier(P(760, 370), P(700, 400), P(740, 385), P(725, 398), stroke: 1.8pt + black)
  draw.bezier(P(700, 400), P(560, 385), P(640, 400), P(600, 395), stroke: 1.8pt + black)
  draw.bezier(P(560, 385), P(560, 345), P(555, 365), P(555, 355), stroke: 1.8pt + black)
  draw.bezier(P(575, 345), P(680, 345), P(625, 342), P(655, 345), stroke: 1.8pt + black)
  draw.bezier(P(680, 345), P(740, 368), P(720, 352), P(735, 362), stroke: 1.8pt + black)
  draw.bezier(P(740, 368), P(685, 392), P(720, 382), P(705, 392), stroke: 1.8pt + black)
  draw.bezier(P(685, 392), P(575, 378), P(630, 392), P(600, 388), stroke: 1.8pt + black)
  draw.bezier(P(575, 378), P(575, 345), P(570, 360), P(570, 352), stroke: 1.8pt + black)
  // 次级听觉皮层（深绿，环绕初级区前上方）
  draw.line(..(P(580, 350), P(600, 330), P(650, 325), P(700, 335), P(680, 348), P(620, 345)), close: true, fill: rgb("#2a7a5a"), stroke: 1.6pt + black)

  // 小脑（右下方，条纹）
  draw.bezier(P(720, 430), P(820, 390), P(760, 410), P(795, 395), stroke: oc)
  draw.bezier(P(820, 390), P(920, 420), P(880, 390), P(905, 405), stroke: oc)
  draw.bezier(P(920, 420), P(960, 480), P(950, 440), P(960, 465), stroke: oc)
  draw.bezier(P(960, 480), P(880, 520), P(930, 510), P(905, 520), stroke: oc)
  draw.bezier(P(880, 520), P(770, 510), P(830, 525), P(800, 520), stroke: oc)
  draw.bezier(P(770, 510), P(720, 430), P(740, 480), P(728, 455), stroke: oc)
  // 小脑条纹
  for i in range(8) {
    draw.bezier(P(750 + i * 22, 445 + i * 5), P(770 + i * 22, 480 + i * 5), P(760 + i * 22, 462 + i * 5), P(768 + i * 22, 472 + i * 5), stroke: 1.4pt + rgb("#555555"))
  }
  // 脑干
  draw.bezier(P(740, 520), P(800, 560), P(760, 540), P(780, 552), stroke: oc)
  draw.bezier(P(800, 560), P(870, 550), P(840, 560), P(860, 558), stroke: oc)
  draw.bezier(P(870, 550), P(860, 520), P(870, 540), P(868, 528), stroke: oc)

  // ---------- 标签与引线 ----------
  T(P(900, 75), [次级], size: 12pt, anchor: "start")
  T(P(900, 103), [听觉皮层], size: 12pt, anchor: "start")
  draw.line(P(895, 90), P(640, 328), stroke: 1.6pt + black)
  T(P(1090, 250), [初级], size: 12pt, anchor: "start")
  T(P(1090, 278), [听觉皮层], size: 12pt, anchor: "start")
  draw.line(P(1080, 265), P(680, 365), stroke: 1.6pt + black)
  T(P(250, 355), [外侧], size: 12pt, anchor: "end")
  T(P(250, 383), [裂], size: 12pt, anchor: "end")
  draw.line(P(255, 365), P(470, 355), stroke: 1.6pt + black)
})
