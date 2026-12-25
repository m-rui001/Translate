// ============================================================
//  图：眼球解剖（FoN_OER_22-1_Eye-Anatomy，1281x656）
//  眼球水平切面：角膜、虹膜、瞳孔、晶状体、视网膜、中央凹、
//  视盘与视神经。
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

  // 眼球外壁（巩膜）大圆
  draw.circle(P(560, 330), radius: (275 * u, 265 * u), fill: white, stroke: 2.6pt + black)
  draw.circle(P(560, 330), radius: (250 * u, 240 * u), fill: none, stroke: 1.4pt + black)
  // 角膜（左侧向前凸出的圆弧）
  draw.bezier(P(330, 160), P(240, 300), P(270, 210), P(250, 255), stroke: 2.6pt + black)
  draw.bezier(P(240, 300), P(330, 450), P(250, 360), P(275, 410), stroke: 2.6pt + black)
  draw.bezier(P(330, 160), P(360, 200), P(340, 180), P(350, 195), stroke: 2.6pt + black)
  draw.bezier(P(330, 450), P(360, 430), P(340, 440), P(350, 430), stroke: 2.6pt + black)
  // 虹膜（上下蓝色小弧）
  draw.bezier(P(360, 200), P(390, 260), P(370, 225), P(385, 245), stroke: 9pt + rgb("#3f8fd0"))
  draw.bezier(P(360, 430), P(390, 370), P(370, 405), P(385, 385), stroke: 9pt + rgb("#3f8fd0"))
  // 晶状体（灰色双凸）
  draw.bezier(P(415, 215), P(470, 330), P(450, 260), P(455, 300), stroke: 2.4pt + black)
  draw.bezier(P(470, 330), P(415, 435), P(455, 365), P(450, 405), stroke: 2.4pt + black)
  draw.bezier(P(415, 215), P(430, 260), P(420, 235), P(428, 250), stroke: 2.4pt + black)
  draw.bezier(P(415, 435), P(430, 400), P(420, 420), P(428, 408), stroke: 2.4pt + black)
  draw.bezier(P(430, 260), P(455, 330), P(445, 290), P(450, 315), stroke: 2pt + black)
  draw.bezier(P(455, 330), P(430, 400), P(450, 350), P(445, 375), stroke: 2pt + black)
  // 玻璃体腔（淡色）
  // 视网膜（红色弧线，沿后壁内侧）
  let rx0 = 560
  let ry0 = 330
  let pts = range(22).map(i => {
    let a = -70deg + i * 140deg / 21
    P(rx0 + calc.cos(a) * 252, ry0 + calc.sin(a) * 242)
  })
  draw.line(..pts, stroke: 7pt + rgb("#d63a3a"))
  // 中央凹（后极部微凹）
  draw.circle(P(808, 330), radius: (10 * u, 26 * u), fill: rgb("#b02a2a"), stroke: 1pt + black)
  // 视盘（后下方）
  draw.circle(P(790, 455), radius: (18 * u, 26 * u), fill: rgb("#e8c8a0"), stroke: 1.6pt + black)
  // 视神经（向后延伸的粗束）
  draw.line(..(P(805, 430), P(1030, 390), P(1060, 460), P(815, 485)), close: true, fill: rgb("#d8b078"), stroke: 2.2pt + black)
  for i in range(4) {
    draw.line(P(820, 440 + i * 10), P(1045, 405 + i * 12), stroke: 0.8pt + rgb("#8a6a3a"))
  }

  // 标签
  T(P(130, 330), [虹膜], size: 11pt, anchor: "end")
  ARR(P(135, 330), P(365, 255), stroke: 0.9pt + black, scale: 0.45)
  T(P(120, 365), [瞳孔], size: 11pt, anchor: "end")
  ARR(P(125, 365), P(365, 330), stroke: 0.9pt + black, scale: 0.45)
  T(P(140, 460), [角膜], size: 11pt, anchor: "end")
  ARR(P(145, 460), P(255, 345), stroke: 0.9pt + black, scale: 0.45)
  T(P(450, 330), [晶状体], size: 10pt)
  T(P(625, 110), [视网膜], size: 11pt)
  ARR(P(680, 125), P(790, 165), stroke: 0.9pt + black, scale: 0.45)
  T(P(625, 495), [视网膜], size: 11pt)
  ARR(P(650, 510), P(735, 550), stroke: 0.9pt + black, scale: 0.45)
  T(P(845, 320), [中央凹], size: 11pt, anchor: "start")
  ARR(P(840, 322), P(820, 328), stroke: 0.9pt + black, scale: 0.45)
  T(P(760, 530), [视神经盘], size: 11pt)
  ARR(P(790, 515), P(790, 482), stroke: 0.9pt + black, scale: 0.45)
  T(P(1090, 430), [视神经], size: 11pt, anchor: "start")
  ARR(P(1085, 440), P(1055, 440), stroke: 0.9pt + black, scale: 0.45)
})
