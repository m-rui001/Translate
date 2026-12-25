// ============================================================
//  图：舌与味蕾解剖（FoN_OER_32-1_Tongue-Anatomy，1281x~500）
//  左：舌背（轮廓乳头与菌状乳头）；中：乳头剖面（侧壁味蕾）；
//  右：味蕾剖面——味觉细胞、基细胞、微绒毛、味孔与传入味觉轴突。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  let oc = 2.2pt + black
  // ---------- 左：舌背 ----------
  // 牙齿（顶部一排白色方块）
  for i in range(8) {
    draw.rect(P(14 + i * 13, 8), P(26 + i * 13, 32), radius: 0.03, fill: white, stroke: 1.4pt + black)
  }
  // 舌轮廓（粉色）
  draw.bezier(P(15, 60), P(20, 20), P(15, 45), P(18, 32), stroke: oc)
  draw.bezier(P(20, 20), P(115, 45), P(65, 20), P(95, 32), stroke: oc)
  draw.bezier(P(115, 45), P(125, 300), P(122, 170), P(125, 240), stroke: oc)
  draw.bezier(P(125, 300), P(115, 380), P(122, 340), P(120, 365), stroke: oc)
  draw.bezier(P(115, 380), P(70, 395), P(95, 392), P(82, 396), stroke: oc)
  draw.bezier(P(70, 395), P(22, 380), P(45, 396), P(32, 390), stroke: oc)
  draw.bezier(P(22, 380), P(15, 300), P(18, 350), P(16, 330), stroke: oc)
  draw.bezier(P(15, 300), P(15, 60), P(12, 180), P(12, 120), stroke: oc)
  // 舌中沟
  draw.line(P(68, 50), P(68, 360), stroke: 1.4pt + black)
  // 轮廓乳头（大圆点，后部）
  for (x, y) in ((36, 140), (52, 160), (76, 160), (94, 140), (30, 175), (48, 190), (70, 192), (90, 176)) {
    draw.circle(P(x, y), radius: 0.055, fill: rgb("#b06060"), stroke: 1pt + black)
  }
  // 菌状乳头（小点，前部）
  for i in range(18) {
    let x = 28 + calc.rem(i * 37, 76)
    let y = 230 + calc.rem(i * 53, 120)
    draw.circle(P(x, y), radius: 0.028, fill: rgb("#a05050"), stroke: 0.8pt + black)
  }
  // 放大框与引线
  draw.rect(P(84, 128), P(100, 146), fill: none, stroke: 1.6pt + black)
  draw.line(P(100, 128), P(200, 20), stroke: 1.6pt + black)
  draw.line(P(100, 146), P(200, 380), stroke: 1.6pt + black)

  // ---------- 中：乳头剖面 ----------
  draw.rect(P(185, 130), P(360, 330), fill: rgb("#f0c0c0"), stroke: oc)
  // 乳头中央突起（左右两个脊 + 中间沟）
  draw.bezier(P(220, 130), P(230, 170), P(222, 150), P(226, 165), stroke: oc)
  draw.bezier(P(230, 170), P(260, 180), P(240, 178), P(252, 180), stroke: oc)
  draw.bezier(P(260, 180), P(280, 150), P(270, 170), P(278, 160), stroke: oc)
  draw.bezier(P(280, 150), P(290, 130), P(285, 142), P(288, 136), stroke: oc)
  draw.line(P(185, 205), P(220, 205), stroke: oc)
  draw.line(P(290, 205), P(360, 205), stroke: oc)
  // 味蕾（乳头侧壁的小椭圆）
  for (x, y) in ((225, 250), (285, 250)) {
    draw.circle(P(x, y), radius: (9 * u, 16 * u), fill: rgb("#e8a0b8"), stroke: 1.4pt + black)
  }
  // 传入味觉轴突（下方树状）
  for i in range(6) {
    draw.bezier(P(255, 300), P(215 + i * 15, 250), P(235, 280), P(225 + i * 15, 262), stroke: 1.6pt + black)
  }
  draw.line(P(255, 300), P(255, 340), stroke: 2pt + black)

  // ---------- 右：味蕾 ----------
  // 周围组织
  draw.rect(P(420, 80), P(700, 270), fill: rgb("#e8c0c0"), stroke: 1.4pt + rgb("#999999"))
  // 味蕾（大椭圆）
  draw.circle(P(560, 180), radius: (60 * u, 75 * u), fill: rgb("#f4b8c8"), stroke: oc)
  // 味孔（右侧凹陷）
  draw.bezier(P(600, 140), P(625, 180), P(620, 155), P(625, 170), stroke: oc)
  draw.bezier(P(625, 180), P(600, 220), P(625, 195), P(615, 210), stroke: oc)
  // 味觉细胞（长条，蓝色/粉）
  for i in range(4) {
    draw.bezier(P(520 + i * 12, 120), P(620, 140 + i * 14), P(570 + i * 12, 122), P(600, 134 + i * 14), stroke: 1.6pt + black)
    draw.bezier(P(520 + i * 12, 120), P(500 + i * 10, 200), P(505 + i * 10, 150), P(500 + i * 10, 180), stroke: 1.6pt + black)
  }
  // 微绒毛（味孔处的小毛）
  for i in range(6) {
    draw.line(P(618, 150 + i * 11), P(635, 148 + i * 11), stroke: 1.2pt + black)
  }
  // 基细胞（底部蓝色小细胞）
  for (x, y) in ((510, 230), (530, 240), (555, 243)) {
    draw.circle(P(x, y), radius: 0.09, fill: rgb("#8ab0d8"), stroke: 1.2pt + black)
  }
  // 传入味觉轴突（左侧进入）
  for i in range(4) {
    draw.bezier(P(430, 190 + i * 8), P(505, 190 + i * 5), P(460, 200 + i * 6), P(490, 195 + i * 5), stroke: 1.8pt + black)
  }
  draw.line(P(420, 210), P(430, 210), stroke: 2.2pt + black)

  // ---------- 标签 ----------
  T(P(260, 55), [乳头], size: 13pt)
  T(P(260, 430), [传入], size: 13pt)
  T(P(260, 458), [味觉轴突], size: 13pt)
  draw.line(P(260, 415), P(255, 342), stroke: 1.8pt + black)
  T(P(560, 60), [味觉蕾], size: 14pt)
  T(P(660, 60), [微绒毛], size: 13pt)
  draw.line(P(660, 72), P(628, 150), stroke: 1.8pt + black)
  T(P(660, 220), [味觉孔], size: 13pt, anchor: "start")
  draw.line(P(640, 210), P(622, 185), stroke: 1.8pt + black)
  draw.line(P(640, 210), P(640, 235), stroke: 1.8pt + black)
  draw.line(P(640, 235), P(630, 235), stroke: 1.8pt + black)
  T(P(490, 310), [传入], size: 13pt)
  T(P(490, 338), [味觉轴突], size: 13pt)
  draw.line(P(490, 300), P(450, 250), stroke: 1.8pt + black)
  T(P(470, 450), [基底细胞], size: 13pt)
  draw.line(P(470, 440), P(505, 245), stroke: 1.8pt + black)
  T(P(590, 450), [味觉细胞], size: 13pt)
  draw.line(P(590, 440), P(560, 300), stroke: 1.8pt + black)
})
