// ============================================================
//  图：脑干腹侧面（FoN_OER_20-1_Brainstem，1281x751）
//  自上而下：丘脑（蓝色）、下丘脑（粉色）、漏斗、视交叉、视束、
//  乳头体、脑桥（棕色横纹）、延髓、脊髓（黄色）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 751 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 751), fill: white, stroke: none)

  // 丘脑（左右两个蓝色卵圆）
  draw.line(..(P(510, 130), P(540, 75), P(600, 60), P(630, 110), P(625, 170), P(570, 190), P(520, 175)), close: true, fill: rgb("#5fa8c8"), stroke: 2pt + black)
  draw.line(..(P(770, 130), P(740, 75), P(680, 60), P(650, 110), P(655, 170), P(710, 190), P(760, 175)), close: true, fill: rgb("#5fa8c8"), stroke: 2pt + black)
  // 侧脑室/第三脑室区域（浅色）
  draw.rect(P(610, 120), P(670, 180), fill: white, stroke: 1.4pt + black)
  // 下丘脑（粉色带）
  draw.line(..(P(480, 200), P(560, 185), P(640, 195), P(720, 185), P(800, 200), P(790, 250), P(720, 245), P(640, 260), P(560, 245), P(490, 250)), close: true, fill: rgb("#e88ab0"), stroke: 1.6pt + black)
  // 视交叉（黄色小块）
  draw.circle(P(640, 215), radius: (26 * u, 16 * u), fill: rgb("#f2c94c"), stroke: 1.2pt + black)
  // 漏斗与乳头体
  draw.rect(P(628, 235), P(652, 275), fill: rgb("#e8c070"), stroke: 1.2pt + black)
  draw.circle(P(640, 290), radius: 0.13, fill: rgb("#e88ab0"), stroke: 1.1pt + black)
  // 视束（白/灰条带向两侧）
  draw.bezier(P(610, 225), P(500, 290), P(560, 260), P(520, 285), stroke: 8pt + rgb("#d8d0e8"))
  draw.bezier(P(670, 225), P(780, 290), P(720, 260), P(760, 285), stroke: 8pt + rgb("#d8d0e8"))
  // 脑桥（棕色，横纹）
  draw.line(..(P(500, 310), P(570, 285), P(640, 280), P(710, 285), P(780, 310), P(800, 400), P(760, 450), P(640, 460), P(520, 450), P(480, 400)), close: true, fill: rgb("#b07a3a"), stroke: 2pt + black)
  for i in range(7) {
    draw.bezier(P(500, 320 + i * 18), P(640, 315 + i * 18), P(570, 312 + i * 18), P(710, 318 + i * 18), stroke: 1pt + rgb("#5a3a1a"))
  }
  // 延髓（向下变细，棕黄色）
  draw.line(..(P(560, 450), P(640, 460), P(720, 450), P(710, 560), P(680, 640), P(660, 670), P(640, 680), P(620, 670), P(600, 640), P(570, 560)), close: true, fill: rgb("#9a6a3a"), stroke: 2pt + black)
  // 脊髓（黄色）
  draw.rect(P(615, 660), P(665, 740), fill: rgb("#f2c94c"), stroke: 2pt + black)
  for i in range(5) {
    draw.line(P(615, 670 + i * 14), P(665, 670 + i * 14), stroke: 0.8pt + rgb("#8a6a1a"))
  }

  // 标签
  T(P(640, 30), [视交叉], size: 10.5pt)
  ARR(P(640, 50), P(640, 198), stroke: 0.9pt + black, scale: 0.45)
  T(P(1030, 115), [丘脑], size: 10.5pt, anchor: "start")
  ARR(P(1025, 120), P(760, 130), stroke: 0.9pt + black, scale: 0.45)
  T(P(420, 210), [下丘脑], size: 10.5pt, anchor: "end")
  ARR(P(425, 210), P(490, 215), stroke: 0.9pt + black, scale: 0.45)
  T(P(420, 290), [视束], size: 10.5pt, anchor: "end")
  ARR(P(425, 285), P(520, 275), stroke: 0.9pt + black, scale: 0.45)
  T(P(1040, 215), [漏斗], size: 10.5pt, anchor: "start")
  ARR(P(1035, 215), P(660, 255), stroke: 0.9pt + black, scale: 0.45)
  T(P(1040, 250), [乳头], size: 10.5pt, anchor: "start")
  T(P(1040, 275), [body], size: 10.5pt, anchor: "start")
  ARR(P(1035, 265), P(670, 292), stroke: 0.9pt + black, scale: 0.45)
  T(P(420, 390), [脑桥], size: 10.5pt, anchor: "end")
  ARR(P(425, 390), P(495, 390), stroke: 0.9pt + black, scale: 0.45)
  T(P(1030, 520), [延髓], size: 10.5pt, anchor: "start")
  ARR(P(1025, 520), P(710, 540), stroke: 0.9pt + black, scale: 0.45)
  T(P(1030, 660), [脊髓], size: 10.5pt, anchor: "start")
  ARR(P(1025, 665), P(668, 690), stroke: 0.9pt + black, scale: 0.45)
})
