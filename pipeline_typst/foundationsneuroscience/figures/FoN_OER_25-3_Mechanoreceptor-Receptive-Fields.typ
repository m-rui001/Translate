// ============================================================
//  图：皮肤表面感受野与深部机械感受器（FoN_OER_25-3_Mechanoreceptor-Receptive-Fields，1281x~620）
//  3D 皮肤块：顶面感受野（黄色大/绿色中/紫色小点），
//  深部标注 Meissner 小体、Merkel 细胞、Pacinian 小体、Ruffini 终末。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  // ---------- 3D 皮肤块 ----------
  // 正面
  draw.rect(P(280, 210), P(900, 610), fill: rgb("#e8e8e8"), stroke: 2.2pt + black)
  // 顶面（平行四边形）
  draw.line(..(P(280, 210), P(360, 140), P(1010, 140), P(900, 210)), close: true, fill: rgb("#f4f4f4"), stroke: 2.2pt + black)
  // 右侧面
  draw.line(..(P(900, 210), P(1010, 140), P(1010, 520), P(900, 610)), close: true, fill: rgb("#d8d8d8"), stroke: 2.2pt + black)
  // 顶面感受野：黄色大椭圆、绿色长椭圆、紫色小点
  draw.circle(P(445, 180), radius: (45 * u, 22 * u), fill: rgb("#f2e060"), stroke: 1.6pt + black)
  draw.circle(P(560, 170), radius: (26 * u, 40 * u), fill: rgb("#8fd8a0"), stroke: 1.6pt + black)
  draw.circle(P(640, 165), radius: (10 * u, 8 * u), fill: rgb("#b08ad0"), stroke: 1.2pt + black)
  draw.circle(P(710, 160), radius: (8 * u, 6 * u), fill: rgb("#b08ad0"), stroke: 1.2pt + black)
  // 表皮紫色波浪（正面顶部）
  draw.line(..(P(280, 210), P(360, 210), P(380, 260), P(400, 210), P(480, 210), P(510, 285), P(540, 210), P(630, 210), P(660, 270), P(690, 210), P(780, 210), P(810, 265), P(840, 210), P(900, 210), P(900, 300), P(840, 300), P(810, 260), P(780, 290), P(690, 290), P(660, 255), P(630, 295), P(540, 295), P(510, 245), P(480, 290), P(400, 290), P(380, 245), P(360, 290), P(280, 290)), close: true, fill: rgb("#d8a0d0"), stroke: 1.8pt + black)
  // 侧面表皮
  draw.line(..(P(900, 210), P(1010, 140), P(1010, 200), P(900, 290)), close: true, fill: rgb("#c890c0"), stroke: 1.4pt + black)
  // 皮下层灰块
  for i in range(10) {
    draw.circle(P(310 + i * 62, 592), radius: (26 * u, 16 * u), fill: rgb("#9a9a9a"), stroke: 1.2pt + black)
  }

  // Meissner 小体（乳头内的蓝色盘堆）
  for x in (400, 665) {
    draw.circle(P(x, 258), radius: 0.24, fill: LBLUE, stroke: 1.4pt + DBLUE)
    for j in range(3) {
      draw.line(P(x - 14, 248 + j * 8), P(x + 14, 245 + j * 8), stroke: 1.2pt + DBLUE)
    }
  }
  // Merkel 细胞（表皮底部蓝色小点）
  for x in (540, 720) {
    for j in range(4) {
      draw.circle(P(x + (calc.rem(j, 2) * 8 - 4), 272 + calc.quo(j, 2) * 10), radius: 0.065, fill: rgb("#3f8fd0"), stroke: 0.7pt + DBLUE)
    }
  }
  // Ruffini 终末（绿色分支）
  draw.line(..(P(600, 470), P(618, 450), P(630, 442), P(642, 450), P(660, 470), P(640, 474), P(630, 484), P(620, 474)), close: true, fill: rgb("#7fc8a0"), stroke: 1.4pt + rgb("#2f6e4a"))
  // Pacinian 小体（左下黄色同心圆）
  for r in (34, 26, 18, 10) {
    draw.circle(P(370, 470), radius: r * u, fill: none, stroke: 1.6pt + rgb("#c8a020"))
  }

  // 标签
  T(P(640, 50), [皮肤表面的感受野], size: 12pt)
  ARR(P(660, 70), P(600, 130), stroke: 0.9pt + black, scale: 0.42)
  T(P(650, 340), [迈斯纳], size: 10.5pt)
  T(P(650, 368), [小体], size: 10.5pt)
  T(P(745, 400), [默克尔], size: 10.5pt)
  T(P(745, 428), [细胞], size: 10.5pt)
  ARR(P(740, 410), P(725, 300), stroke: 0.9pt + black, scale: 0.42)
  T(P(250, 450), [帕西尼], size: 10.5pt, anchor: "end")
  T(P(250, 478), [小体], size: 10.5pt, anchor: "end")
  ARR(P(255, 455), P(335, 455), stroke: 0.9pt + black, scale: 0.42)
  T(P(545, 500), [鲁菲尼], size: 10.5pt)
  T(P(545, 528), [末梢], size: 10.5pt)
  ARR(P(590, 510), P(625, 480), stroke: 0.9pt + black, scale: 0.42)
})
