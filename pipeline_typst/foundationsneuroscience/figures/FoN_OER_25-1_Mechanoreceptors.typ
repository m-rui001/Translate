// ============================================================
//  图：皮肤中的机械感受器（FoN_OER_25-1_Mechanoreceptors，1281x~650）
//  皮肤剖面：表皮（紫色波浪）、真皮（灰色）、皮下层（底部灰块）；
//  标注 Meissner 小体、Merkel 细胞、Ruffini 终末、Pacinian 小体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // 皮肤块轮廓
  draw.rect(P(200, 70), P(1050, 600), fill: rgb("#e8e8e8"), stroke: 2pt + black)
  // 皮肤表面（多层细线）
  for i in range(4) {
    draw.line(P(200, 62 + i * 6), P(1050, 62 + i * 6), stroke: 1.2pt + black)
  }
  // 表皮（紫色波浪带，含真皮乳头凹陷）
  draw.line(..(P(200, 90), P(300, 90), P(340, 130), P(380, 90), P(470, 90), P(520, 150), P(560, 90), P(650, 90), P(700, 150), P(740, 90), P(830, 90), P(880, 140), P(920, 90), P(1050, 90), P(1050, 175), P(920, 175), P(880, 120), P(830, 170), P(740, 170), P(700, 110), P(650, 170), P(560, 170), P(520, 110), P(470, 170), P(380, 170), P(340, 115), P(300, 170), P(200, 170)), close: true, fill: rgb("#d8a0d0"), stroke: 1.6pt + black)
  // 皮下层（底部灰块）
  for i in range(10) {
    draw.circle(P(230 + i * 82, 585), radius: (38 * u, 26 * u), fill: rgb("#9a9a9a"), stroke: 1.2pt + black)
  }

  // Meissner 小体（真皮乳头内的蓝色小盘堆）
  for x in (345, 715, 890) {
    draw.circle(P(x, 135), radius: 0.22, fill: LBLUE, stroke: 1.2pt + DBLUE)
    for j in range(3) {
      draw.line(P(x - 14, 125 + j * 8), P(x + 14, 122 + j * 8), stroke: 1.2pt + DBLUE)
    }
  }
  // Merkel 细胞（表皮底部的蓝色小点簇）
  for x in (520, 690, 760) {
    for j in range(4) {
      draw.circle(P(x + (calc.rem(j, 2) * 8 - 4), 160 + calc.quo(j, 2) * 10), radius: 0.06, fill: rgb("#3f8fd0"), stroke: 0.7pt + DBLUE)
    }
  }
  // Ruffini 终末（绿色分支小体）
  for x in (620, 900) {
    draw.line(..(P(x - 26, 290), P(x - 10, 275), P(x, 268), P(x + 10, 275), P(x + 26, 290), P(x + 8, 292), P(x, 300), P(x - 8, 292)), close: true, fill: rgb("#7fc8a0"), stroke: 1.2pt + rgb("#2f6e4a"))
  }
  // Pacinian 小体（左下黄色同心圆）
  for r in (36, 28, 20, 12) {
    draw.circle(P(320, 430), radius: r * u, fill: none, stroke: 1.6pt + rgb("#c8a020"))
  }
  draw.circle(P(320, 430), radius: 5 * u, fill: rgb("#e8c040"), stroke: 1pt + black)
  // 传入神经纤维（虚线）汇聚向右侧
  draw.bezier(P(345, 150), P(500, 340), P(400, 220), P(700, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(520, 175), P(700, 350), P(600, 260), P(800, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(700, 175), P(850, 350), P(760, 250), P(900, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(715, 165), P(950, 350), P(800, 250), P(1000, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(890, 165), P(1050, 350), P(960, 250), P(1040, 355), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(620, 292), P(900, 355), P(750, 320), P(1000, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(900, 292), P(1040, 360), P(950, 320), P(1030, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))
  draw.bezier(P(350, 430), P(800, 360), P(500, 420), P(900, 360), stroke: (paint: black, thickness: 1.6pt, dash: (3pt, 3pt)))

  // 标签
  T(P(625, 35), [皮肤表面], size: 12pt)
  T(P(1080, 120), [表皮], size: 11pt, anchor: "start")
  ARR(P(1075, 130), P(1055, 140), stroke: 0.9pt + black, scale: 0.42)
  T(P(1080, 320), [真皮], size: 11pt, anchor: "start")
  ARR(P(1075, 325), P(1055, 330), stroke: 0.9pt + black, scale: 0.42)
  T(P(1080, 530), [皮下], size: 11pt, anchor: "start")
  T(P(1080, 560), [层], size: 11pt, anchor: "start")
  ARR(P(1075, 540), P(1050, 560), stroke: 0.9pt + black, scale: 0.42)
  T(P(195, 240), [迈斯纳], size: 10pt, anchor: "end")
  T(P(195, 268), [小体], size: 10pt, anchor: "end")
  ARR(P(200, 248), P(335, 160), stroke: 0.9pt + black, scale: 0.42)
  T(P(470, 245), [默克尔], size: 10pt, anchor: "end")
  T(P(470, 273), [细胞], size: 10pt, anchor: "end")
  ARR(P(475, 250), P(515, 175), stroke: 0.9pt + black, scale: 0.42)
  T(P(720, 320), [鲁菲尼], size: 10pt, anchor: "start")
  T(P(720, 348), [末梢], size: 10pt, anchor: "start")
  ARR(P(715, 325), P(650, 295), stroke: 0.9pt + black, scale: 0.42)
  T(P(250, 410), [帕西尼], size: 10pt, anchor: "end")
  T(P(250, 438), [小体], size: 10pt, anchor: "end")
  ARR(P(255, 418), P(285, 400), stroke: 0.9pt + black, scale: 0.42)
})
