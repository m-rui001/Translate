// =====================================================================
// 图 3.25 —— 试验台主要部件照片：(a) 桁架与电磁摩擦制动器、(b) 压电弹性支承梁、
// (c) 应变片传感杆
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-25.png（1000×396 px）
// 画面：三幅灰度示意照片，分别标出 电磁摩擦制动器、导向元件、压电弹性支承、
// 梁、应变片传感元件、传感杆，各带 100 mm 标尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1000
#set page(width: 14cm, height: 396 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#cccccc")
#let g2 = rgb("#9a9a9a")

// 灰度照片底板
#let photo(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#f2f2f2"), stroke: rgb("#cccccc"))
}

// 标尺（100 mm）
#let scalebar(x, y) = {
  draw.line(P(x, y), P(x + 80, y), stroke: 1.0pt + ink)
  draw.line(P(x, y - 4), P(x, y + 4), stroke: 0.9pt + ink)
  draw.line(P(x + 80, y - 4), P(x + 80, y + 4), stroke: 0.9pt + ink)
  draw.content(P(x + 40, y + 14), text(size: 7.5pt)[100 mm], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1000, 396), fill: white, stroke: none)

  // ============ (a) 桁架 + 电磁摩擦制动器 ============
  photo(20, 20, 320, 330)
  // 桁架杆件
  draw.line(P(70, 90), P(250, 90), stroke: 3.0pt + g2)
  draw.line(P(70, 280), P(250, 280), stroke: 3.0pt + g2)
  draw.line(P(70, 90), P(70, 280), stroke: 3.0pt + g2)
  draw.line(P(250, 90), P(250, 280), stroke: 3.0pt + g2)
  for i in range(4) {
    draw.line(P(70 + i * 60, 280), P(130 + i * 60, 90), stroke: 2.4pt + g2)
    draw.line(P(70 + i * 60, 90), P(130 + i * 60, 280), stroke: 1.2pt + g2)
  }
  // 制动器（顶部圆柱）
  draw.rect(P(120, 50), P(200, 85), fill: g1, stroke: 1.0pt + ink)
  draw.circle(P(160, 48), radius: 14 * u, fill: g2, stroke: 0.8pt + ink)
  // 导向元件
  draw.rect(P(60, 170), P(80, 210), fill: ink, stroke: none)
  draw.rect(P(240, 170), P(260, 210), fill: ink, stroke: none)
  // 标注
  draw.content(P(130, 28), text(size: 7.5pt)[电磁摩擦制动器], anchor: "center")
  draw.line(P(130, 36), P(145, 55), stroke: 0.7pt + ink)
  draw.content(P(30, 150), text(size: 7.5pt)[导向元件], anchor: "center")
  draw.line(P(55, 160), P(70, 175), stroke: 0.7pt + ink)
  scalebar(100, 310)
  draw.content(P(170, 360), text(size: 9.5pt)[(a)], anchor: "center")

  // ============ (b) 压电弹性支承梁 ============
  photo(350, 20, 650, 330)
  // 竖直梁
  draw.rect(P(480, 70), P(520, 300), fill: g1, stroke: 1.0pt + ink)
  // 上下压电弹性支承（层叠）
  for i in range(4) {
    draw.rect(P(455, 45 + i * 9), P(545, 50 + i * 9), fill: g2, stroke: 0.6pt + ink)
    draw.rect(P(455, 295 + i * 9), P(545, 300 + i * 9), fill: g2, stroke: 0.6pt + ink)
  }
  // 标注
  draw.content(P(430, 35), text(size: 7.5pt)[压电弹性支承], anchor: "center")
  draw.line(P(455, 48), P(465, 48), stroke: 0.7pt + ink)
  draw.content(P(560, 180), text(size: 7.5pt)[梁], anchor: "center")
  draw.line(P(540, 180), P(520, 180), stroke: 0.7pt + ink)
  scalebar(430, 330)
  draw.content(P(500, 368), text(size: 9.5pt)[(b)], anchor: "center")

  // ============ (c) 应变片传感杆 ============
  photo(690, 20, 980, 330)
  // 水平传感杆
  draw.rect(P(710, 150), P(950, 210), fill: g1, stroke: 1.0pt + ink)
  // 应变片（贴片）
  draw.rect(P(790, 165), P(870, 195), fill: g2, stroke: 0.8pt + ink)
  for i in range(4) {
    draw.line(P(800 + i * 18, 170), P(800 + i * 18, 190), stroke: 0.6pt + ink)
  }
  // 引线
  draw.line(P(830, 165), P(815, 100), stroke: 0.8pt + ink)
  // 标注
  draw.content(P(830, 80), text(size: 7.5pt)[应变片传感元件], anchor: "center")
  draw.content(P(830, 240), text(size: 7.5pt)[传感杆], anchor: "center")
  draw.line(P(830, 220), P(830, 212), stroke: 0.7pt + ink)
  scalebar(770, 300)
  draw.content(P(835, 360), text(size: 9.5pt)[(c)], anchor: "center")
})
