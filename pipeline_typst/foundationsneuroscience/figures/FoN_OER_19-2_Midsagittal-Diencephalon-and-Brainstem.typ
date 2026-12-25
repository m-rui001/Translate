// ============================================================
//  图：正中矢状面上的间脑与脑干（FoN_OER_19-2_Midsagittal-Diencephalon-and-Brainstem，1281x824）
//  标注穹窿、侧脑室、前连合、下丘脑、视交叉、乳头体、丘脑、
//  上丘/下丘、第四脑室、网状结构与胼胝体等。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 824 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 824), fill: white, stroke: none)

  // ---------- 矢状面脑轮廓 ----------
  let oc = 2.4pt + black
  // 大脑半球外轮廓（左侧为额叶）
  draw.bezier(P(170, 360), P(200, 220), P(170, 290), P(190, 250), stroke: oc)
  draw.bezier(P(200, 220), P(360, 110), P(270, 150), P(320, 120), stroke: oc)
  draw.bezier(P(360, 110), P(580, 100), P(450, 100), P(530, 92), stroke: oc)
  draw.bezier(P(580, 100), P(780, 130), P(680, 105), P(740, 118), stroke: oc)
  draw.bezier(P(780, 130), P(930, 220), P(860, 165), P(900, 195), stroke: oc)
  draw.bezier(P(930, 220), P(980, 350), P(965, 280), P(975, 320), stroke: oc)
  draw.bezier(P(980, 350), P(960, 450), P(975, 400), P(970, 430), stroke: oc)
  draw.bezier(P(960, 450), P(880, 520), P(930, 480), P(900, 510), stroke: oc)
  draw.bezier(P(880, 520), P(700, 560), P(800, 545), P(750, 560), stroke: oc)
  // 颞叶底部
  draw.bezier(P(700, 560), P(520, 540), P(620, 560), P(560, 552), stroke: oc)
  draw.bezier(P(520, 540), P(400, 500), P(460, 530), P(420, 515), stroke: oc)
  draw.bezier(P(400, 500), P(300, 450), P(350, 480), P(320, 470), stroke: oc)
  draw.bezier(P(300, 450), P(170, 360), P(240, 420), P(200, 395), stroke: oc)
  // 小脑（右下）
  draw.circle(P(860, 590), radius: (110 * u, 90 * u), fill: rgb("#e8e2f0"), stroke: oc)
  for i in range(5) {
    draw.bezier(P(780, 560 + i * 16), P(860, 550 + i * 16), P(820, 556 + i * 16), P(860, 546 + i * 16), stroke: 1pt + DGRAY)
    draw.bezier(P(860, 546 + i * 16), P(940, 570 + i * 16), P(900, 556 + i * 16), P(935, 565 + i * 16), stroke: 1pt + DGRAY)
  }
  // 脑干（自间脑向下后方延伸至延髓）
  draw.line(..(P(680, 480), P(800, 520), P(840, 600), P(830, 700), P(790, 800), P(720, 800), P(700, 690), P(680, 590)), close: true, fill: rgb("#f4efe6"), stroke: oc)

  // ---------- 彩色结构 ----------
  // 胼胝体（深灰色弓形带）
  draw.bezier(P(430, 300), P(600, 235), P(480, 250), P(700, 230), stroke: 22pt + rgb("#4a4a4a"))
  draw.bezier(P(600, 235), P(740, 300), P(690, 245), P(720, 280), stroke: 22pt + rgb("#4a4a4a"))
  // 侧脑室（淡紫色，沿胼胝体下方）
  draw.bezier(P(450, 330), P(600, 285), P(500, 300), P(700, 285), stroke: 16pt + rgb("#b9a8e0"))
  draw.bezier(P(600, 285), P(740, 320), P(690, 290), P(720, 310), stroke: 16pt + rgb("#b9a8e0"))
  // 穹窿（紫色细弧）
  draw.bezier(P(460, 360), P(560, 300), P(510, 330), P(640, 300), stroke: 6pt + rgb("#8e4fa8"))
  draw.bezier(P(560, 300), P(660, 330), P(630, 300), P(650, 315), stroke: 6pt + rgb("#8e4fa8"))
  // 丘脑（绿色椭圆）
  draw.circle(P(650, 385), radius: (58 * u, 42 * u), fill: rgb("#3f9e6a"), stroke: 1.6pt + black)
  // 下丘脑（粉红色，丘脑前下方）
  draw.line(..(P(520, 390), P(600, 370), P(640, 420), P(610, 470), P(540, 450)), close: true, fill: rgb("#e88a9a"), stroke: 1.4pt + black)
  // 前连合（小紫块）
  draw.circle(P(500, 370), radius: 0.11, fill: rgb("#8e4fa8"), stroke: 1pt + black)
  // 视交叉（青色小条）
  draw.circle(P(560, 490), radius: 0.10, fill: rgb("#3fc0c8"), stroke: 1pt + black)
  // 乳头体（粉红小圆）
  draw.circle(P(630, 505), radius: 0.14, fill: rgb("#f0a0c0"), stroke: 1.1pt + black)
  // 上丘 / 下丘（棕黄色小块）
  draw.circle(P(790, 360), radius: (26 * u, 18 * u), fill: rgb("#c98a5a"), stroke: 1.2pt + black)
  draw.circle(P(810, 420), radius: (24 * u, 17 * u), fill: rgb("#c98a5a"), stroke: 1.2pt + black)
  // 第四脑室（小脑与脑干之间，浅色腔）
  draw.line(..(P(800, 520), P(860, 560), P(830, 620), P(790, 600), P(780, 560)), close: true, fill: rgb("#bfe0f0"), stroke: 1.4pt + black)
  // 网状结构（延髓内的点状带）
  for i in range(12) {
    draw.circle(P(748 + calc.rem(i * 11, 30), 680 + i * 9), radius: 0.045, fill: rgb("#b07a3a"), stroke: none)
  }

  // ---------- 标签与引线 ----------
  T(P(250, 330), [侧脑室], size: 10pt, anchor: "end")
  ARR(P(255, 340), P(540, 310), stroke: 0.9pt + black, scale: 0.42)
  T(P(210, 430), [前连合], size: 10pt, anchor: "end")
  ARR(P(215, 430), P(495, 378), stroke: 0.9pt + black, scale: 0.42)
  T(P(190, 540), [下丘脑], size: 10pt, anchor: "end")
  ARR(P(195, 535), P(520, 410), stroke: 0.9pt + black, scale: 0.42)
  T(P(330, 690), [视交叉], size: 10pt, anchor: "end")
  ARR(P(335, 680), P(555, 495), stroke: 0.9pt + black, scale: 0.42)
  T(P(520, 735), [乳头体], size: 10pt)
  ARR(P(640, 700), P(632, 515), stroke: 0.9pt + black, scale: 0.42)
  T(P(720, 50), [穹窿], size: 10pt)
  ARR(P(720, 70), P(600, 300), stroke: 0.9pt + black, scale: 0.42)
  T(P(1080, 70), [丘脑], size: 10pt, anchor: "start")
  ARR(P(1075, 75), P(670, 360), stroke: 0.9pt + black, scale: 0.42)
  T(P(1110, 185), [上丘], size: 10pt, anchor: "start")
  ARR(P(1105, 190), P(800, 355), stroke: 0.9pt + black, scale: 0.42)
  T(P(1110, 345), [下丘], size: 10pt, anchor: "start")
  ARR(P(1105, 350), P(820, 418), stroke: 0.9pt + black, scale: 0.42)
  T(P(1100, 470), [第四脑室], size: 10pt, anchor: "start")
  ARR(P(1095, 475), P(840, 555), stroke: 0.9pt + black, scale: 0.42)
  T(P(1110, 600), [网状结构], size: 10pt, anchor: "start")
  ARR(P(1105, 605), P(770, 700), stroke: 0.9pt + black, scale: 0.42)
})
