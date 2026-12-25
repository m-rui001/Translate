// ============================================================
//  图：皮肤中的伤害性感受器（FoN_OER_27-1_Nociceptors，1281x617）
//  皮肤剖面：表皮（紫色波浪）内的游离神经末梢（Free nerve endings），
//  其轴突为 Aδ 纤维（实线）与 C 纤维（虚线），向右下汇聚。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 617 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 617), fill: white, stroke: none)

  // 皮肤块
  draw.rect(P(230, 80), P(1070, 580), fill: rgb("#e8e8e8"), stroke: 2pt + black)
  // 皮肤表面分层线
  for i in range(4) {
    draw.line(P(230, 72 + i * 6), P(1070, 72 + i * 6), stroke: 1.2pt + black)
  }
  // 表皮紫色波浪（正面顶部）
  draw.line(..(P(230, 100), P(370, 100), P(400, 150), P(430, 100), P(530, 100), P(560, 160), P(590, 100), P(690, 100), P(720, 160), P(750, 100), P(860, 100), P(890, 160), P(920, 100), P(1070, 100), P(1070, 190), P(920, 190), P(890, 135), P(860, 190), P(750, 190), P(720, 130), P(690, 190), P(590, 190), P(560, 135), P(530, 190), P(430, 190), P(400, 140), P(370, 190), P(230, 190)), close: true, fill: rgb("#d8a0d0"), stroke: 1.8pt + black)
  // 皮下层灰块
  for i in range(11) {
    draw.circle(P(255 + i * 78, 570), radius: (34 * u, 22 * u), fill: rgb("#9a9a9a"), stroke: 1.2pt + black)
  }

  // 游离神经末梢（表皮内树状分支）
  for (bx, by) in ((400, 145), (560, 150), (720, 152), (890, 150)) {
    draw.line(P(bx, by), P(bx, by - 35), stroke: 1.6pt + black)
    for k in range(4) {
      let a = 30deg + k * 40deg
      draw.line(P(bx, by - 35), P(bx + calc.cos(a) * 22, by - 35 - calc.sin(a) * 22), stroke: 1.2pt + black)
    }
  }
  // Aδ 纤维（黑色实线，自右侧表皮向下再向右）
  draw.bezier(P(890, 150), P(800, 300), P(850, 220), P(760, 330), stroke: 2.2pt + black)
  draw.bezier(P(760, 330), P(850, 420), P(800, 380), P(840, 410), stroke: 2.2pt + black)
  draw.bezier(P(840, 410), P(1070, 420), P(950, 400), P(1030, 415), stroke: 2.2pt + black)
  // C 纤维（黑色虚线，自左侧表皮向下再向右）
  draw.bezier(P(560, 150), P(650, 300), P(600, 220), P(690, 330), stroke: (paint: black, thickness: 2.2pt, dash: (5pt, 4pt)))
  draw.bezier(P(650, 300), P(830, 370), P(740, 340), P(810, 365), stroke: (paint: black, thickness: 2.2pt, dash: (5pt, 4pt)))
  draw.bezier(P(830, 370), P(1070, 430), P(940, 400), P(1020, 425), stroke: (paint: black, thickness: 2.2pt, dash: (5pt, 4pt)))

  // 标签
  T(P(650, 35), [皮肤表面], size: 12pt)
  T(P(760, 108), [游离神经末梢], size: 11pt)
  T(P(275, 320), [C 纤维], size: 11pt, anchor: "end")
  ARR(P(280, 325), P(630, 305), stroke: 0.9pt + black, scale: 0.42)
  T(P(660, 330), [Aδ 纤维], size: 11pt)
  ARR(P(690, 315), P(790, 300), stroke: 0.9pt + black, scale: 0.42)
})
