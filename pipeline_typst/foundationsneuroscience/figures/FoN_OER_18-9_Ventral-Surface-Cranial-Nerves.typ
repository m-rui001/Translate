// ============================================================
//  图：脑腹侧面与颅神经（FoN_OER_18-9_Ventral-Surface-Cranial-Nerves，1281x713）
//  腹侧面：嗅神经（紫色）、视交叉（黄色）、下丘脑与乳头体（粉色）、
//  脑干两侧的颅神经（黄色条带）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 713 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 713), fill: white, stroke: none)

  // 大脑外轮廓（腹面）
  let outer = (
    P(640, 70), P(560, 76), P(480, 102), P(420, 148), P(385, 208), P(375, 282),
    P(390, 347), P(415, 402), P(455, 442), P(450, 492), P(500, 542), P(580, 572),
    P(640, 578), P(700, 572), P(780, 542), P(830, 492), P(825, 442), P(865, 402),
    P(890, 347), P(905, 282), P(895, 208), P(860, 148), P(800, 102), P(720, 76),
  )
  draw.line(..outer, close: true, fill: white, stroke: 2.4pt + black)
  draw.line(P(640, 70), P(640, 260), stroke: 3pt + black)
  // 脑沟纹理
  for i in range(6) {
    let y = 120 + i * 26
    draw.bezier(P(440 + i * 6, y), P(500 + i * 4, y + 16), P(465 + i * 5, y + 12), P(495 + i * 4, y + 4), stroke: 1pt + black)
    draw.bezier(P(760 - i * 4, y), P(830 - i * 6, y + 14), P(795 - i * 5, y + 4), P(825 - i * 6, y + 12), stroke: 1pt + black)
  }
  for i in range(5) {
    let y = 360 + i * 32
    draw.bezier(P(430 + i * 2, y), P(500 + i * 4, y + 14), P(460 + i * 3, y + 10), P(490 + i * 4, y + 2), stroke: 1pt + black)
    draw.bezier(P(850 - i * 2, y), P(780 - i * 4, y + 14), P(820 - i * 3, y + 4), P(790 - i * 4, y + 12), stroke: 1pt + black)
  }
  // 小脑（底部，横纹）
  for s in (-1, 1) {
    draw.line(..(P(640, 520), P(640 + s * 70, 520), P(640 + s * 150, 550), P(640 + s * 160, 600), P(640 + s * 110, 640), P(640 + s * 40, 650), P(640, 650)), close: true, fill: white, stroke: 2pt + black)
    for i in range(7) {
      let yy = 535 + i * 15
      draw.bezier(P(640 + s * 10, yy), P(640 + s * 100, yy + 8), P(640 + s * 55, yy + 4), P(640 + s * 140, yy + 6), stroke: 0.9pt + DGRAY)
    }
  }
  // 脑干（脑桥 + 延髓）
  draw.circle(P(640, 380), radius: (70 * u, 55 * u), fill: white, stroke: 2pt + black)
  for i in range(7) {
    draw.bezier(P(580, 350 + i * 10), P(700, 350 + i * 10), P(620, 346 + i * 10), P(660, 354 + i * 10), stroke: 0.9pt + DGRAY)
  }
  draw.line(..(P(600, 430), P(680, 430), P(672, 520), P(656, 580), P(640, 595), P(624, 580), P(608, 520)), close: true, fill: white, stroke: 2pt + black)
  draw.rect(P(628, 590), P(652, 695), fill: white, stroke: 1.6pt + black)

  // ---------- 彩色结构 ----------
  // 嗅神经/嗅球（紫色，位于额叶腹侧中线两旁）
  draw.line(P(620, 165), P(620, 250), stroke: 7pt + rgb("#c04fb0"))
  draw.line(P(660, 165), P(660, 250), stroke: 7pt + rgb("#c04fb0"))
  draw.circle(P(620, 160), radius: 0.09, fill: rgb("#c04fb0"), stroke: none)
  draw.circle(P(660, 160), radius: 0.09, fill: rgb("#c04fb0"), stroke: none)
  // 视交叉（黄色横向小块）
  draw.line(..(P(610, 290), P(670, 290), P(670, 310), P(610, 310)), close: true, fill: rgb("#f2c94c"), stroke: 1.2pt + black)
  // 下丘脑（粉色）与乳头体（粉色小圆）
  draw.circle(P(640, 270), radius: (40 * u, 26 * u), fill: rgb("#f0a0c0"), stroke: 1.2pt + black)
  draw.circle(P(640, 345), radius: 0.14, fill: rgb("#f0a0c0"), stroke: 1pt + black)
  // 颅神经（脑干两侧黄色条带）
  for i in range(5) {
    let yy = 340 + i * 24
    for s in (-1, 1) {
      draw.line(P(640 + s * 75, yy), P(640 + s * 150, yy + 12), stroke: 4.5pt + rgb("#f2c94c"))
    }
  }

  // ---------- 标签 ----------
  T(P(95, 150), [嗅神经], size: 10.5pt, anchor: "start")
  ARR(P(235, 158), P(605, 210), stroke: 0.9pt + black, scale: 0.45)
  T(P(205, 245), [视交叉], size: 10.5pt)
  ARR(P(300, 245), P(600, 278), stroke: 0.9pt + black, scale: 0.45)
  T(P(105, 340), [脑神经], size: 10.5pt, anchor: "start")
  ARR(P(265, 348), P(555, 400), stroke: 0.9pt + black, scale: 0.45)
  T(P(930, 190), [下丘脑], size: 10.5pt, anchor: "start")
  ARR(P(925, 195), P(680, 268), stroke: 0.9pt + black, scale: 0.45)
  T(P(900, 370), [乳头], size: 10.5pt, anchor: "start")
  T(P(900, 400), [胞体], size: 10.5pt, anchor: "start")
  ARR(P(895, 378), P(660, 350), stroke: 0.9pt + black, scale: 0.45)
})
