// ============================================================
//  图：来自面部的触觉通路（FoN_OER_26-5_Touch-Pathway-from-Face，1281x~700）
//  左：头面部侧面（三叉神经节、三叉神经 CN V）；中：脑桥内三叉神经核
//  （蓝色）与交叉；右：丘脑腹后内侧核与躯体感觉皮层。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let rcol = rgb("#c02a2a")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 左：头面部侧面 ----------
  let oc = 1.8pt + black
  // 头颅轮廓（面朝左）
  draw.bezier(P(240, 90), P(330, 80), P(270, 75), P(310, 75), stroke: oc)
  draw.bezier(P(330, 80), P(380, 130), P(360, 100), P(375, 115), stroke: oc)
  draw.bezier(P(380, 130), P(390, 230), P(390, 180), P(390, 210), stroke: oc)
  draw.bezier(P(390, 230), P(350, 270), P(380, 250), P(365, 265), stroke: oc)
  draw.bezier(P(350, 270), P(300, 300), P(330, 285), P(315, 295), stroke: oc)
  draw.bezier(P(300, 300), P(250, 320), P(280, 315), P(260, 320), stroke: oc)
  // 面部（左侧轮廓：额、鼻、唇、下颌）
  draw.bezier(P(240, 90), P(200, 140), P(220, 110), P(205, 125), stroke: oc)
  draw.bezier(P(200, 140), P(175, 185), P(190, 165), P(180, 180), stroke: oc)
  draw.bezier(P(175, 185), P(195, 205), P(180, 195), P(190, 200), stroke: oc)
  draw.bezier(P(195, 205), P(215, 225), P(205, 215), P(210, 220), stroke: oc)
  draw.bezier(P(240, 300), P(265, 350), P(250, 330), P(260, 345), stroke: oc)
  // 颈部
  draw.line(P(280, 300), P(280, 420), stroke: oc)
  draw.line(P(370, 260), P(380, 420), stroke: oc)
  // 脑（颅内灰白色）
  draw.circle(P(300, 140), radius: (70 * u, 52 * u), fill: rgb("#d8d8d8"), stroke: 1.4pt + black)
  // 脑干
  draw.line(..(P(330, 190), P(355, 220), P(350, 340), P(330, 380), P(315, 370), P(320, 280), P(315, 220)), close: true, fill: rgb("#c9c9c9"), stroke: 1.4pt + black)
  // 三叉神经节（红色小圆）与三叉神经分支
  draw.circle(P(250, 290), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.bezier(P(250, 290), P(210, 240), P(230, 265), P(215, 250), stroke: 2pt + rgb("#3f6fa8"))
  draw.bezier(P(250, 290), P(215, 300), P(235, 295), P(220, 298), stroke: 2pt + rgb("#3f6fa8"))
  draw.bezier(P(250, 290), P(225, 340), P(240, 315), P(230, 330), stroke: 2pt + rgb("#3f6fa8"))
  draw.bezier(P(250, 290), P(320, 280), P(280, 285), P(305, 280), stroke: 2.4pt + rgb("#3f6fa8"))
  T(P(110, 295), [三叉], size: 10.5pt, anchor: "end")
  T(P(110, 320), [神经节], size: 10.5pt, anchor: "end")
  ARR(P(115, 305), P(242, 290), stroke: 0.9pt + black, scale: 0.4)
  T(P(150, 420), [感觉], size: 10.5pt)
  T(P(150, 448), [神经元], size: 10.5pt)
  ARR(P(200, 410), P(245, 305), stroke: 0.9pt + black, scale: 0.4)
  T(P(240, 490), [三叉神经], size: 10.5pt)
  T(P(240, 518), [CN V], size: 10.5pt)
  ARR(P(300, 480), P(310, 390), stroke: 0.9pt + black, scale: 0.4)
  // A/B 定位字母
  T(P(60, 230), [A], size: 11pt, weight: "bold")
  T(P(220, 60), [B], size: 11pt, weight: "bold")

  // ---------- 中：脑桥横断面 ----------
  draw.circle(P(690, 360), radius: (160 * u, 135 * u), fill: rgb("#c9c9c9"), stroke: 2pt + black)
  // 第四脑室（底部倒 V 形白腔）
  draw.line(..(P(690, 470), P(640, 430), P(690, 490), P(740, 430)), close: true, fill: white, stroke: 1.5pt + black)
  // 三叉神经核（蓝色小椭圆，位于脑桥内）
  draw.circle(P(720, 350), radius: (50 * u, 24 * u), fill: rgb("#3f6fa8"), stroke: 1.4pt + black)
  // 三叉神经根进入
  draw.bezier(P(520, 360), P(650, 355), P(580, 360), P(630, 355), stroke: 3pt + rgb("#3f6fa8"))
  draw.bezier(P(640, 340), P(680, 340), P(660, 342), P(672, 340), stroke: 2pt + rgb("#3f6fa8"))
  // 三叉丘系（上行交叉）
  draw.bezier(P(720, 326), P(760, 260), P(740, 290), P(755, 270), stroke: 3pt + rgb("#3f6fa8"))
  draw.line(P(770, 250), P(850, 130), stroke: 2.4pt + rgb("#3f6fa8"))
  T(P(600, 290), [三叉], size: 10.5pt, anchor: "end")
  T(P(600, 318), [核团], size: 10.5pt, anchor: "end")
  ARR(P(605, 300), P(685, 340), stroke: 0.9pt + black, scale: 0.4)
  T(P(810, 450), [A], size: 12pt, weight: "bold")
  T(P(850, 430), [脑桥], size: 10.5pt, anchor: "start")
  T(P(850, 458), [(交叉)], size: 10.5pt, anchor: "start")
  ARR(P(845, 440), P(780, 420), stroke: 0.9pt + black, scale: 0.4)

  // ---------- 右：丘脑与皮层（水平切面） ----------
  draw.circle(P(1090, 160), radius: (130 * u, 100 * u), fill: rgb("#e6d2b8"), stroke: 2pt + black)
  for i in range(9) {
    let a = i * 40deg
    let x0 = 1090 + calc.cos(a) * 112
    let y0 = 160 + calc.sin(a) * 86
    let x1 = 1090 + calc.cos(a + 0.3rad) * 82
    let y1 = 160 + calc.sin(a + 0.3rad) * 60
    draw.bezier(P(x0, y0), P((x0 + x1) / 2 + 8, (y0 + y1) / 2 - 8), P((x0 + x1) / 2 - 8, (y0 + y1) / 2 + 8), P(x1, y1), stroke: 1.2pt + black)
  }
  // 丘脑腹后内侧核（红色圆）与皮层代表区（红点）
  draw.circle(P(900, 290), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.circle(P(1180, 200), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.line(P(900, 290), P(1180, 200), stroke: 2pt + black)
  T(P(1010, 90), [躯体感觉皮层], size: 10.5pt)
  ARR(P(1080, 105), P(1168, 194), stroke: 0.9pt + black, scale: 0.4)
  T(P(950, 440), [腹后内侧], size: 10.5pt, anchor: "start")
  T(P(950, 470), [丘脑核团], size: 10.5pt, anchor: "start")
  ARR(P(945, 435), P(910, 305), stroke: 0.9pt + black, scale: 0.4)
  T(P(1030, 310), [B], size: 12pt, weight: "bold")
  T(P(1070, 300), [丘脑], size: 10.5pt, anchor: "start")
  ARR(P(1065, 300), P(930, 292), stroke: 0.9pt + black, scale: 0.4)
})
