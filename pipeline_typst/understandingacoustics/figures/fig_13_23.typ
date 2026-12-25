// 图 13.23：波矢 k 在 (k_z, k_m) 平面中的方向（左）与两组平面波叠加的波前族（右）
#set page(width: 14cm, height: 4.68cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 952
#let H = 318
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左图：k 矢量与分量 =====
  draw.line(P(60, 255), P(60, 12), stroke: 2pt + ink)
  draw.line(P(60, 12), P(51, 32), stroke: 2pt + ink)
  draw.line(P(60, 12), P(69, 32), stroke: 2pt + ink)
  draw.line(P(60, 255), P(345, 255), stroke: 2pt + ink)
  draw.line(P(345, 255), P(325, 247), stroke: 2pt + ink)
  draw.line(P(345, 255), P(325, 263), stroke: 2pt + ink)
  // 波矢（粗线，从原点向左上）
  draw.line(P(60, 255), P(205, 88), stroke: 3.4pt + ink)
  draw.line(P(205, 88), P(184, 96), stroke: 3.4pt + ink)
  draw.line(P(205, 88), P(198, 112), stroke: 3.4pt + ink)
  // θ 圆弧
  let arc = range(0, 21).map(i => {
    let a = (255 - i / 20 * 73.5) * calc.pi / 180
    P(60 + 92 * calc.cos(a), 255 - 92 * calc.sin(a))
  })
  draw.line(..arc, stroke: 1.8pt + ink)
  draw.content(P(145, 220), anchor: "center", text(size: 20pt, fill: ink)[$theta$])
  draw.content(P(228, 66), anchor: "center", text(size: 24pt, weight: "bold", fill: ink)[$arrow(k)$])
  draw.content(P(28, 30), anchor: "center", text(size: 20pt, fill: ink)[$k_m$])
  draw.content(P(358, 268), anchor: "center", text(size: 20pt, fill: ink)[$k_z$])

  // ===== 右图：红/蓝两组平面波前（斜线族） =====
  // 蓝色斜线族（左上—右下倾斜）
  for i in range(0, 13) {
    let c = 470 + i * 34
    draw.line(P(c - 90, 45), P(c + 60, 310), stroke: 1.2pt + rgb("#3f5fb0"))
  }
  // 红色斜线族（左下—右上倾斜）
  for i in range(0, 13) {
    let c = 480 + i * 34
    draw.line(P(c - 40, 305), P(c + 80, 40), stroke: 1.2pt + rgb("#d03a3a"))
  }
  // 两条水平虚线
  draw.line(P(462, 138), P(942, 138), stroke: (paint: ink, thickness: 1.4pt, dash: (4pt, 3pt)))
  draw.line(P(462, 196), P(942, 196), stroke: (paint: ink, thickness: 1.4pt, dash: (4pt, 3pt)))
  // 波矢标注与箭头
  draw.content(P(752, 64), anchor: "center", text(size: 20pt, fill: ink)[$arrow(k)$])
  draw.line(P(742, 86), P(718, 132), stroke: 1.6pt + rgb("#d03a3a"))
  draw.line(P(718, 132), P(738, 128), stroke: 1.4pt + rgb("#d03a3a"))
  draw.line(P(718, 132), P(730, 112), stroke: 1.4pt + rgb("#d03a3a"))
  draw.content(P(700, 232), anchor: "center", text(size: 20pt, fill: ink)[$arrow(k)$])
  draw.line(P(640, 255), P(684, 232), stroke: 1.6pt + rgb("#3f5fb0"))
  draw.line(P(684, 232), P(672, 232), stroke: 1.4pt + rgb("#3f5fb0"))
  draw.line(P(684, 232), P(678, 245), stroke: 1.4pt + rgb("#3f5fb0"))
})
