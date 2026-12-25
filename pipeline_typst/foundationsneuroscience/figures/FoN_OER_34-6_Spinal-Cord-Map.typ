// ============================================================
//  图：脊髓横切面的运动定位（FoN_OER_34-6_Spinal-Cord-Map，1281x~430）
//  脊髓前角（蓝色蝴蝶）存在躯体定位：内侧→躯干/近端肌，外侧→远端肌；
//  前部→伸肌，后部→屈肌。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 430 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 430), fill: white, stroke: none)

  let oc = 2.4pt + black
  // ---------- 左：脊髓横切面 ----------
  draw.circle(P(220, 200), radius: (170 * u, 140 * u), fill: rgb("#d8d8d8"), stroke: oc)
  // 灰质蝴蝶（浅蓝）
  draw.bezier(P(150, 100), P(220, 150), P(170, 115), P(200, 140), stroke: 2pt + black)
  draw.bezier(P(220, 150), P(290, 100), P(240, 140), P(270, 115), stroke: 2pt + black)
  draw.bezier(P(290, 100), P(300, 160), P(300, 120), P(302, 140), stroke: 2pt + black)
  draw.bezier(P(300, 160), P(240, 170), P(280, 160), P(260, 168), stroke: 2pt + black)
  draw.bezier(P(240, 170), P(240, 200), P(235, 185), P(238, 195), stroke: 2pt + black)
  draw.bezier(P(240, 200), P(310, 280), P(280, 230), P(305, 260), stroke: 2pt + black)
  draw.bezier(P(310, 280), P(230, 300), P(290, 295), P(260, 300), stroke: 2pt + black)
  draw.bezier(P(230, 300), P(150, 280), P(190, 300), P(170, 292), stroke: 2pt + black)
  draw.bezier(P(150, 280), P(240, 200), P(160, 250), P(200, 215), stroke: 2pt + black)
  draw.bezier(P(240, 200), P(240, 170), P(245, 190), P(242, 180), stroke: 2pt + black)
  draw.bezier(P(240, 170), P(150, 160), P(210, 170), P(180, 162), stroke: 2pt + black)
  draw.bezier(P(150, 160), P(150, 100), P(145, 135), P(146, 118), stroke: 2pt + black)
  // 蓝色前角区（下半蝴蝶）
  draw.circle(P(220, 235), radius: (80 * u, 70 * u), fill: rgb("#7fb0dc"), stroke: none)
  draw.circle(P(220, 150), radius: (55 * u, 40 * u), fill: rgb("#7fb0dc"), stroke: none)
  draw.line(P(220, 80), P(220, 175), stroke: 2pt + black)
  draw.line(P(220, 225), P(220, 310), stroke: 2pt + black)

  // ---------- 右：放大框（前角躯体定位） ----------
  draw.bezier(P(430, 60), P(560, 30), P(490, 40), P(530, 34), stroke: oc)
  draw.bezier(P(560, 30), P(560, 380), P(565, 200), P(562, 300), stroke: oc)
  draw.bezier(P(560, 380), P(760, 400), P(650, 395), P(720, 400), stroke: oc)
  draw.bezier(P(760, 400), P(790, 330), P(775, 380), P(790, 355), stroke: oc)
  draw.bezier(P(790, 330), P(720, 200), P(780, 260), P(760, 230), stroke: oc)
  draw.bezier(P(720, 200), P(960, 60), P(820, 130), P(900, 90), stroke: oc)
  draw.bezier(P(960, 60), P(930, 40), P(950, 45), P(940, 40), stroke: oc)
  draw.bezier(P(930, 40), P(430, 60), P(680, 35), P(560, 45), stroke: oc)
  // 放大框内填充（浅蓝）
  draw.bezier(P(450, 75), P(560, 45), P(500, 55), P(535, 48), stroke: none)
  draw.bezier(P(560, 45), P(560, 360), P(565, 200), P(562, 290), stroke: none)
  draw.bezier(P(560, 360), P(750, 380), P(640, 375), P(710, 380), stroke: none)
  draw.bezier(P(750, 380), P(760, 220), P(765, 320), P(770, 260), stroke: none)
  draw.bezier(P(760, 220), P(930, 60), P(830, 140), P(890, 100), stroke: none)
  draw.bezier(P(930, 60), P(450, 75), P(700, 55), P(580, 65), stroke: none)
  // 引线（前角 -> 放大框）
  draw.line(P(260, 260), P(450, 60), stroke: oc)
  draw.line(P(290, 250), P(450, 75), stroke: oc)

  // 框内箭头十字
  draw.line(P(650, 200), P(650, 110), stroke: 2.4pt + black)
  ARR(P(650, 110), P(650, 95), stroke: 2.4pt + black, scale: 0.45)
  draw.line(P(650, 200), P(650, 290), stroke: 2.4pt + black)
  ARR(P(650, 290), P(650, 305), stroke: 2.4pt + black, scale: 0.45)
  draw.line(P(650, 200), P(530, 200), stroke: 2.4pt + black)
  ARR(P(530, 200), P(515, 200), stroke: 2.4pt + black, scale: 0.45)
  draw.line(P(650, 200), P(770, 200), stroke: 2.4pt + black)
  ARR(P(770, 200), P(785, 200), stroke: 2.4pt + black, scale: 0.45)
  T(P(720, 120), [屈肌], size: 14pt)
  T(P(720, 310), [伸肌], size: 14pt)
  T(P(480, 190), [近端], size: 14pt)
  T(P(480, 218), [肌肉], size: 14pt)
  T(P(830, 190), [远端], size: 14pt)
  T(P(830, 218), [肌肉], size: 14pt)
})
