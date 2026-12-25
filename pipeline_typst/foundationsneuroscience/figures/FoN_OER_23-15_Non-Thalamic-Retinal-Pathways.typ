// ============================================================
//  图：非丘脑视网膜通路（FoN_OER_23-15_Non-Thalamic-Retinal-Pathways，1281x~656）
//  矢状面脑：绿色标注视交叉上核、顶盖前区、外侧膝状体与上丘，
//  蓝色窄条为初级视觉皮层；左上有定位小图。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 656 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 656), fill: white, stroke: none)

  // 左上定位小图
  draw.circle(P(120, 110), radius: (85 * u, 60 * u), fill: rgb("#b9b9b9"), stroke: 1.4pt + black)
  draw.circle(P(150, 150), radius: 28 * u, fill: rgb("#8a8a8a"), stroke: 1pt + black)
  for i in range(5) {
    draw.bezier(P(50, 80 + i * 14), P(120, 70 + i * 14), P(80, 76 + i * 14), P(110, 66 + i * 14), stroke: 0.8pt + black)
  }

  // 主图：矢状面脑（米棕色基底）
  draw.bezier(P(280, 330), P(320, 200), P(280, 270), P(300, 230), stroke: 2.4pt + black)
  draw.bezier(P(320, 200), P(500, 100), P(400, 145), P(450, 112), stroke: 2.4pt + black)
  draw.bezier(P(500, 100), P(720, 95), P(600, 92), P(680, 88), stroke: 2.4pt + black)
  draw.bezier(P(720, 95), P(900, 140), P(800, 105), P(860, 122), stroke: 2.4pt + black)
  draw.bezier(P(900, 140), P(1010, 260), P(980, 185), P(1000, 225), stroke: 2.4pt + black)
  draw.bezier(P(1010, 260), P(1020, 370), P(1020, 310), P(1022, 345), stroke: 2.4pt + black)
  draw.bezier(P(1020, 370), P(980, 450), P(1010, 415), P(1000, 435), stroke: 2.4pt + black)
  draw.bezier(P(980, 450), P(820, 500), P(920, 480), P(870, 492), stroke: 2.4pt + black)
  draw.bezier(P(820, 500), P(560, 500), P(700, 505), P(620, 502), stroke: 2.4pt + black)
  draw.bezier(P(560, 500), P(400, 470), P(480, 495), P(440, 485), stroke: 2.4pt + black)
  draw.bezier(P(400, 470), P(280, 330), P(350, 420), P(310, 380), stroke: 2.4pt + black)
  // 填充米棕色（盖住内部再用曲线纹理）
  // 脑干与小脑
  draw.line(..(P(640, 500), P(780, 520), P(820, 590), P(800, 645), P(740, 640), P(700, 580), P(660, 560)), close: true, fill: rgb("#d8c8b0"), stroke: 2pt + black)
  draw.circle(P(900, 520), radius: (88 * u, 62 * u), fill: rgb("#d8c8b0"), stroke: 2pt + black)
  for i in range(5) {
    draw.bezier(P(830, 500 + i * 12), P(900, 492 + i * 12), P(860, 498 + i * 12), P(900, 488 + i * 12), stroke: 0.8pt + black)
    draw.bezier(P(900, 488 + i * 12), P(970, 506 + i * 12), P(935, 494 + i * 12), P(965, 502 + i * 12), stroke: 0.8pt + black)
  }
  // 脑回纹理（内部曲线）
  for i in range(14) {
    let a = 200deg + i * 12deg
    draw.bezier(P(490 + calc.cos(a) * 180, 300 + calc.sin(a) * 150), P(490 + calc.cos(a + 0.2rad) * 210, 300 + calc.sin(a + 0.2rad) * 175), P(490 + calc.cos(a + 0.1rad) * 190, 300 + calc.sin(a + 0.1rad) * 160), P(490 + calc.cos(a + 0.25rad) * 215, 300 + calc.sin(a + 0.25rad) * 180), stroke: 1.2pt + black)
  }

  // 结构色块：初级视觉皮层（蓝色窄条，后部）
  draw.line(..(P(995, 270), P(1015, 290), P(1012, 330), P(1014, 360), P(1000, 400), P(985, 405), P(992, 350), P(990, 310)), close: true, fill: rgb("#3f8fd0"), stroke: 1.2pt + black)
  // 外侧膝状体 LGN（绿色小圆）
  draw.circle(P(850, 280), radius: 0.12, fill: rgb("#2f9b4f"), stroke: 1pt + black)
  // 上丘（绿色小圆）
  draw.circle(P(800, 420), radius: 0.10, fill: rgb("#2f9b4f"), stroke: 1pt + black)
  // 视交叉上核 SCN（绿色小圆，下丘脑前下方）
  draw.circle(P(640, 390), radius: 0.10, fill: rgb("#2f9b4f"), stroke: 1pt + black)
  // 顶盖前区（绿色小圆）
  draw.circle(P(760, 360), radius: 0.10, fill: rgb("#2f9b4f"), stroke: 1pt + black)

  // 标签
  T(P(1035, 320), [初级视觉], size: 10pt, anchor: "start")
  T(P(1035, 350), [皮层], size: 10pt, anchor: "start")
  ARR(P(1030, 340), P(1012, 335), stroke: 0.8pt + black, scale: 0.4)
  T(P(470, 490), [视交叉上核], size: 10pt, anchor: "end")
  T(P(520, 520), [(下丘脑)], size: 10pt, anchor: "end")
  ARR(P(530, 500), P(636, 400), stroke: 0.8pt + black, scale: 0.4)
  T(P(470, 560), [外侧膝状体], size: 10pt, anchor: "end")
  T(P(510, 590), [核团 (丘脑)], size: 10pt, anchor: "end")
  ARR(P(520, 565), P(840, 290), stroke: 0.8pt + black, scale: 0.4)
  T(P(640, 630), [顶盖前区], size: 10pt)
  ARR(P(690, 615), P(756, 368), stroke: 0.8pt + black, scale: 0.4)
  T(P(920, 600), [上丘], size: 10pt)
  ARR(P(900, 585), P(808, 428), stroke: 0.8pt + black, scale: 0.4)
})
