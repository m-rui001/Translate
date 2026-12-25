// ============================================================
//  图：嗅觉转导（FoN_OER_33-3_Olfactory-Transduction，1281x~550）
//  气味分子结合受体 -> G αolf -> 腺苷酸环化酶 -> ATP 生成 cAMP ->
//  开放 cAMP 门控阳离子通道（Na+、Ca2+ 内流）-> 开放钙门控氯通道
//  （Cl- 外流）-> 去极化。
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

  // ---------- 脂双层 ----------
  for i in range(42) {
    let x = 140 + i * 24
    draw.circle(P(x, 210), radius: 0.05, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.circle(P(x, 250), radius: 0.05, fill: rgb("#a8b8e8"), stroke: 0.5pt + black)
    draw.line(P(x - 4, 217), P(x - 4, 243), stroke: 0.7pt + rgb("#7a7a7a"))
    draw.line(P(x + 4, 217), P(x + 4, 243), stroke: 0.7pt + rgb("#7a7a7a"))
  }

  // ---------- 嗅觉受体（紫色 7TM） ----------
  draw.rect(P(180, 170), P(270, 290), radius: 0.1, fill: rgb("#8a3a9a"), stroke: 2pt + black)
  // 受体内部螺旋线
  for i in range(4) {
    draw.line(P(195 + i * 18, 190), P(195 + i * 18, 270), stroke: 1.4pt + rgb("#d0a0e0"))
  }
  T(P(225, 205), [气味], size: 9pt, fill: white)
  T(P(225, 235), [受体], size: 9pt, fill: white)
  // 气味分子（五边形）
  draw.line(..(P(225, 120), P(240, 130), P(235, 148), P(215, 148), P(210, 130)), close: true, fill: rgb("#c8b070"), stroke: 1.4pt + black)
  T(P(225, 70), [激活], size: 11pt)
  T(P(225, 98), [受体], size: 11pt)

  // G 蛋白三聚体
  draw.circle(P(200, 300), radius: 0.14, fill: rgb("#3a8a8a"), stroke: 1.4pt + black)
  T(P(200, 300), [γ], size: 9pt, fill: white)
  draw.circle(P(220, 300), radius: 0.14, fill: rgb("#3a8a8a"), stroke: 1.4pt + black)
  T(P(220, 300), [β], size: 9pt, fill: white)
  // G αolf（蓝绿色椭圆）
  draw.circle(P(310, 255), radius: (32 * u, 18 * u), fill: rgb("#3a9a9a"), stroke: 1.6pt + black)
  T(P(310, 240), [Gα#sub[嗅]], size: 9pt, fill: white)
  // 激活箭头
  ARR(P(275, 240), P(292, 248), stroke: 2pt + rgb("#c0302a"), scale: 0.4)

  // 腺苷酸环化酶（黄色椭圆）
  draw.circle(P(360, 245), radius: (28 * u, 30 * u), fill: rgb("#f0c040"), stroke: 2pt + black)
  T(P(360, 180), [激活], size: 11pt)
  T(P(360, 205), [腺苷酸环化酶], size: 11pt)

  // ATP -> cAMP
  // ATP（菱形黑）
  draw.line(..(P(400, 320), P(412, 330), P(400, 340), P(388, 330)), close: true, fill: rgb("#222222"), stroke: 1pt + black)
  T(P(420, 310), [ATP], size: 11pt, anchor: "start")
  // cAMP（三角形黑）
  for (x, y) in ((390, 380), (410, 370), (430, 380), (405, 360)) {
    draw.line(..(P(x, y - 8), P(x + 8, y + 6), P(x - 8, y + 6)), close: true, fill: rgb("#222222"), stroke: 1pt + black)
  }
  T(P(400, 410), [cAMP], size: 11pt)
  // 箭头：腺苷酸环化酶 -> ATP -> cAMP
  ARR(P(370, 290), P(385, 310), stroke: 2pt + rgb("#c0302a"), scale: 0.4)
  ARR(P(402, 345), P(405, 355), stroke: 2pt + rgb("#c0302a"), scale: 0.4)

  // ---------- cAMP 门控阳离子通道（紫色） ----------
  draw.rect(P(640, 200), P(670, 265), radius: 0.08, fill: rgb("#a040a0"), stroke: 1.8pt + black)
  T(P(655, 150), [开放], size: 11pt)
  T(P(655, 178), [cAMP 门控], size: 11pt)
  T(P(655, 96), [阳离子通道], size: 11pt)
  T(P(655, 68), [cAMP 门控], size: 11pt)
  // Na+ / Ca2+ 进入
  draw.circle(P(645, 80), radius: 0.075, fill: rgb("#2a4a9a"), stroke: 1pt + black)
  T(P(645, 80), [Na#super[+]], size: 7pt, fill: white)
  draw.circle(P(700, 80), radius: 0.075, fill: rgb("#7a3a9a"), stroke: 1pt + black)
  T(P(700, 80), [Ca#super[2+]], size: 7pt, fill: white)
  ARR(P(660, 100), P(660, 195), stroke: 2pt + rgb("#c0302a"), scale: 0.4)
  // 内部 Na+/Ca2+ 小点
  draw.circle(P(650, 320), radius: 0.055, fill: rgb("#2a4a9a"), stroke: 1pt + black)
  draw.circle(P(670, 340), radius: 0.055, fill: rgb("#7a3a9a"), stroke: 1pt + black)
  // cAMP 到通道的箭头
  draw.bezier(P(440, 390), P(640, 350), P(540, 395), P(610, 360), stroke: 2pt + rgb("#c0302a"))
  ARR(P(640, 350), P(640, 285), stroke: 2pt + rgb("#c0302a"), scale: 0.4)

  // ---------- 钙门控氯通道（黄色） ----------
  draw.rect(P(900, 200), P(935, 265), radius: 0.08, fill: rgb("#f0d040"), stroke: 1.8pt + black)
  T(P(918, 60), [开放], size: 11pt)
  T(P(918, 88), [钙门控], size: 11pt)
  T(P(918, 116), [氯通道], size: 11pt)
  // Cl- 外流（黄色圈，向上）
  draw.circle(P(918, 160), radius: 0.075, fill: rgb("#f0e060"), stroke: 1.2pt + black)
  T(P(918, 160), [Cl#super[−]], size: 7pt)
  ARR(P(918, 195), P(918, 110), stroke: 2pt + rgb("#c0302a"), scale: 0.4)
  draw.circle(P(918, 300), radius: 0.075, fill: rgb("#f0e060"), stroke: 1.2pt + black)
  T(P(918, 300), [Cl#super[−]], size: 7pt)
  // Ca2+ 到氯通道的箭头
  draw.bezier(P(720, 330), P(900, 310), P(800, 330), P(870, 320), stroke: 2pt + rgb("#c0302a"))
  ARR(P(900, 310), P(900, 280), stroke: 2pt + rgb("#c0302a"), scale: 0.4)

  // ---------- 去极化 ----------
  T(P(980, 380), [去极化], size: 13pt)
  ARR(P(950, 360), P(1000, 385), stroke: 2pt + rgb("#c0302a"), scale: 0.5)
  ARR(P(950, 420), P(1000, 390), stroke: 2pt + rgb("#c0302a"), scale: 0.5)

  // ---------- 图例 ----------
  draw.line(..(P(240, 500), P(255, 510), P(250, 528), P(230, 528), P(225, 510)), close: true, fill: white, stroke: 1.4pt + black)
  T(P(275, 515), [气味], size: 12pt, anchor: "start")
  draw.line(..(P(400, 492), P(412, 515), P(388, 515)), close: true, fill: rgb("#222222"), stroke: 1pt + black)
  T(P(430, 515), [cAMP], size: 12pt, anchor: "start")
  draw.line(..(P(530, 512), P(545, 502), P(560, 512), P(545, 522)), close: true, fill: rgb("#222222"), stroke: 1pt + black)
  T(P(580, 515), [ATP], size: 12pt, anchor: "start")
})
