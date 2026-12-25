// ============================================================
//  图：外耳（FoN_OER_29-1_Outer-Ear，1281x~750）
//  耳廓（米色）、外耳道（粉色）、鼓膜（蓝色卵圆）与内耳
//  （灰色半规管与耳蜗）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 750 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 750), fill: white, stroke: none)

  // ---------- 耳廓（米色不规则外形） ----------
  let oc = 2pt + black
  draw.bezier(P(330, 700), P(240, 730), P(280, 740), P(255, 735), stroke: oc)
  draw.bezier(P(240, 730), P(200, 560), P(210, 650), P(200, 600), stroke: oc)
  draw.bezier(P(200, 560), P(250, 380), P(210, 470), P(225, 420), stroke: oc)
  draw.bezier(P(250, 380), P(330, 260), P(275, 320), P(300, 285), stroke: oc)
  draw.bezier(P(330, 260), P(420, 180), P(370, 210), P(400, 190), stroke: oc)
  draw.bezier(P(420, 180), P(490, 200), P(455, 185), P(475, 190), stroke: oc)
  draw.bezier(P(490, 200), P(510, 300), P(505, 240), P(512, 270), stroke: oc)
  draw.bezier(P(510, 300), P(470, 400), P(495, 350), P(482, 380), stroke: oc)
  draw.bezier(P(470, 400), P(430, 470), P(452, 430), P(440, 455), stroke: oc)
  draw.bezier(P(430, 470), P(450, 560), P(438, 510), P(448, 540), stroke: oc)
  draw.bezier(P(450, 560), P(490, 640), P(465, 600), P(480, 625), stroke: oc)
  draw.bezier(P(490, 640), P(430, 700), P(465, 675), P(448, 692), stroke: oc)
  draw.bezier(P(430, 700), P(330, 700), P(380, 705), P(355, 702), stroke: oc)
  // 耳廓内侧褶（棕色阴影）
  draw.bezier(P(350, 620), P(290, 610), P(320, 640), P(300, 630), stroke: 6pt + rgb("#c8a070"))
  draw.bezier(P(320, 600), P(330, 420), P(310, 520), P(320, 460), stroke: 6pt + rgb("#c8a070"))
  draw.bezier(P(340, 400), P(420, 320), P(370, 360), P(400, 335), stroke: 6pt + rgb("#c8a070"))

  // ---------- 外耳道（粉色管道，向右） ----------
  draw.line(..(P(430, 330), P(620, 360), P(700, 370), P(760, 375), P(760, 470), P(700, 468), P(620, 462), P(430, 490)), close: true, fill: rgb("#e8a8a8"), stroke: 2pt + black)
  // 耳道口阴影
  draw.circle(P(450, 410), radius: (50 * u, 80 * u), fill: rgb("#d89898"), stroke: 1.4pt + black)

  // ---------- 鼓膜（蓝色卵圆） ----------
  draw.circle(P(790, 420), radius: (36 * u, 74 * u), fill: rgb("#5a9fd0"), stroke: 2pt + black)
  draw.circle(P(785, 420), radius: (22 * u, 58 * u), fill: rgb("#7fb8e0"), stroke: 1pt + DBLUE)

  // ---------- 内耳（灰色半规管 + 耳蜗） ----------
  draw.circle(P(900, 400), radius: (80 * u, 90 * u), fill: rgb("#c9c9c9"), stroke: 2pt + black)
  // 半规管（三个环）
  for (cx, cy, r) in ((860, 300, 46), (930, 290, 44), (980, 350, 40)) {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 8pt + rgb("#b0b0b0"))
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 1.4pt + black)
  }
  // 耳蜗（螺旋）
  draw.circle(P(920, 420), radius: 50 * u, fill: rgb("#b0b0b0"), stroke: 1.8pt + black)
  for i in range(3) {
    draw.arc(P(920, 420), start: 0deg, stop: 300deg, radius: (42 - i * 12) * u, stroke: 2.4pt + black)
  }
  // 前庭蜗神经（向下伸出）
  draw.bezier(P(900, 500), P(860, 600), P(880, 550), P(870, 580), stroke: 4pt + rgb("#c9c9c9"))
  draw.bezier(P(900, 500), P(860, 600), P(880, 550), P(870, 580), stroke: 0.9pt + black)

  // ---------- 标签 ----------
  T(P(110, 180), [耳廓], size: 12pt)
  ARR(P(200, 190), P(330, 230), stroke: 1pt + black, scale: 0.45)
  T(P(590, 650), [听觉], size: 12pt)
  T(P(590, 682), [管], size: 12pt)
  ARR(P(590, 630), P(590, 480), stroke: 1pt + black, scale: 0.45)
  T(P(880, 650), [鼓], size: 12pt)
  T(P(880, 682), [膜], size: 12pt)
  ARR(P(870, 630), P(795, 480), stroke: 1pt + black, scale: 0.45)
  // 外耳括号
  draw.line(P(330, 730), P(330, 760), stroke: 1.4pt + black)
  draw.line(P(330, 760), P(880, 760), stroke: 1.4pt + black)
  draw.line(P(880, 760), P(880, 730), stroke: 1.4pt + black)
  T(P(600, 790), [外耳], size: 12pt)
})
