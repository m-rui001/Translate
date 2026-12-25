// ============================================================
//  图：神经元胞体及细胞器（FoN_OER_1-3_Neuron-Cell-Body，1281x734）
//  绿色高亮胞体；右上放大框展示细胞核、内质网、高尔基体、线粒体。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 734 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 734), fill: white, stroke: none)

  // 标准神经元，胞体绿色高亮
  neuron(u, hl: "soma")

  // 放大框
  draw.rect(P(915, 35), P(1265, 320), fill: white, stroke: 1.2pt + black)
  draw.line(P(555, 285), P(915, 45), stroke: 1pt + DGRAY)
  draw.line(P(585, 395), P(915, 320), stroke: 1pt + DGRAY)
  draw.rect(P(535, 275), P(585, 400), fill: none, stroke: 1.2pt + black)

  // 放大框内：细胞核（蓝色椭圆）
  draw.circle(P(1025, 185), radius: (55 * u, 72 * u), fill: rgb("#2b8fd0"), stroke: 1.4pt + DBLUE)
  draw.circle(P(1025, 185), radius: (24 * u, 32 * u), fill: rgb("#1c6ba8"), stroke: none)
  // 粗面内质网（棕红色波浪 + 核糖体小点）
  for i in range(4) {
    let r = 78 + i * 12
    draw.arc(P(1025, 185), anchor: "origin", start: 20deg + i * 10deg, stop: 160deg - i * 10deg, radius: r * u, stroke: 2.2pt + BROWN)
  }
  for i in range(10) {
    let a = 30deg + i * 14deg
    draw.circle(P(1025 + calc.cos(a) * 112, 185 + calc.sin(a) * 112), radius: 0.035, fill: BROWN, stroke: none)
  }
  // 高尔基体（左上深绿色叠层扁囊）
  for i in range(4) {
    draw.arc(P(960, 82 + i * 9), anchor: "origin", start: 170deg, stop: 350deg, radius: (36 + i * 4) * u, stroke: 2.4pt + rgb("#2d6e5a"))
  }
  // 线粒体（红色椭圆，带内嵴）
  for (mx, my) in ((1160, 105), (1160, 190)) {
    draw.circle(P(mx, my), radius: (26 * u, 14 * u), fill: rgb("#e8a0a0"), stroke: 1.2pt + DRED)
    draw.bezier(P(mx - 16, my), P(mx - 6, my - 7), P(mx + 6, my + 7), P(mx + 16, my), stroke: 0.9pt + DRED)
  }
  // 滑面内质网（下方弯曲小管，浅棕色）
  for i in range(3) {
    draw.bezier(P(985, 240 + i * 8), P(1025, 232 + i * 8), P(1060, 246 + i * 8), P(1095, 238 + i * 8), stroke: 2pt + rgb("#b98a5a"))
  }

  // 标签
  T(P(1075, 52), [高尔基体], size: 9pt)
  ARR(P(1010, 62), P(975, 82), stroke: 0.9pt + black, scale: 0.45)
  T(P(1235, 76), [线粒体], size: 8.5pt, anchor: "east")
  ARR(P(1195, 86), P(1163, 95), stroke: 0.9pt + black, scale: 0.45)
  T(P(1255, 250), [粗面内质网], size: 8.5pt, anchor: "east")
  ARR(P(1190, 232), P(1135, 198), stroke: 0.9pt + black, scale: 0.45)
  T(P(900, 185), [核团], size: 9pt, anchor: "east")
  ARR(P(905, 185), P(962, 185), stroke: 0.9pt + black, scale: 0.45)
  T(P(1000, 380), [滑面内质网], size: 9pt)
  ARR(P(1000, 328), P(1000, 260), stroke: 0.9pt + black, scale: 0.45)
  T(P(520, 470), [胞体], size: 9.5pt)
  ARR(P(520, 440), P(492, 360), stroke: 0.9pt + black, scale: 0.45)
})
