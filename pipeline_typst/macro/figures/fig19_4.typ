// =====================================================================
// 图 19.4 —— (b, m) 相图：ḃ = 0 与 ṁ = 0 两条零值线
// 原图：pipeline_typst/macro/figures/fig19_4.png（1334×592 px）
// 四条角落箭头指示各象限的调整方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 592 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 25, 25)
#let green = rgb(20, 150, 50)

#let h-arrow(x1, x2, y) = {
  draw.line(P(x1, y), P(x2, y), stroke: 0.9pt)
  let d = if x2 > x1 { 1 } else { -1 }
  draw.line(P(x2 - d * 9, y - 4), P(x2, y), P(x2 - d * 9, y + 4), close: true, fill: black, stroke: none)
}
#let v-arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: 0.9pt)
  let d = if y2 > y1 { 1 } else { -1 }
  draw.line(P(x - 4, y2 - d * 9), P(x, y2), P(x + 4, y2 - d * 9), close: true, fill: black, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 592), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(461, 499), P(461, 30), stroke: 0.7pt)
  draw.line(P(455, 42), P(461, 28), P(467, 42), close: true, fill: black, stroke: none)
  draw.line(P(461, 499), P(930, 499), stroke: 0.7pt)
  draw.line(P(918, 494), P(931, 499), P(918, 504), close: true, fill: black, stroke: none)
  draw.content(P(443, 35), text(size: 12pt, style: "italic")[m], anchor: "center")
  draw.content(P(928, 520), text(size: 12pt, style: "italic")[b], anchor: "center")

  // 两条零值线
  draw.line(P(461, 283), P(828, 283), stroke: 1pt + green)
  draw.line(P(496, 402), P(840, 165), stroke: 1pt + red)
  draw.content(P(845, 283), text(size: 12pt)[#text(style: "italic")[ṁ] = 0], anchor: "west")
  draw.content(P(868, 165), text(size: 12pt)[#text(style: "italic")[ḃ] = 0], anchor: "west")

  // 左上象限
  v-arrow(555, 200, 168)
  h-arrow(555, 524, 188)
  // 右上象限
  v-arrow(812, 250, 210)
  h-arrow(812, 848, 242)
  // 左下象限
  h-arrow(525, 494, 320)
  v-arrow(522, 328, 348)
  // 右下象限
  h-arrow(730, 768, 358)
  v-arrow(738, 368, 386)
})
