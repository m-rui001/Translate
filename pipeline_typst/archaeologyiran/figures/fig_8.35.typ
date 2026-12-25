// =====================================================================
// 图 8.35 —— 55 号墓（Burial 55）照片、平面与随葬陶器
// 原图：figures/fig_8.35.jpg（1073×309）
// 左：墓坑照片（灰褐示意）；中：墓坑平面（骨骼与器物位置）；
// 右：陶器线图 1–3 与 0–50 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1073
#let H = 309
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c8c8c8")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 0.95pt)

#let lab(x, y, s, sz: 7.2pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let pot(x, y, w, h) = {
  draw.line(P(x - w * 0.3, y - h * 0.5), P(x - w * 0.46, y - h * 0.3), P(x - w * 0.5, y + h * 0.05), P(x - w * 0.34, y + h * 0.4), P(x - w * 0.14, y + h * 0.5), P(x + w * 0.14, y + h * 0.5), P(x + w * 0.34, y + h * 0.4), P(x + w * 0.5, y + h * 0.05), P(x + w * 0.46, y - h * 0.3), P(x + w * 0.3, y - h * 0.5), stroke: lw, fill: rgb("#f7f7f7"), close: true)
  draw.line(P(x - w * 0.3, y - h * 0.5), P(x - w * 0.18, y - h * 0.56), P(x + w * 0.18, y - h * 0.56), P(x + w * 0.3, y - h * 0.5), stroke: lw)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：照片示意 =================
  draw.rect(P(14, 14), P(330, 250), fill: rgb("#8b7d6b"), stroke: lw)
  draw.line(P(40, 220), P(100, 80), P(220, 60), P(300, 180), close: true, fill: rgb("#c0b19a"), stroke: thin)
  draw.circle(P(190, 130), radius: 20 * u, fill: rgb("#e8dfce"), stroke: thin)
  draw.line(P(172, 136), P(130, 160), P(84, 178), stroke: (paint: rgb("#e3d9c5"), thickness: 3pt))
  for i in range(5) { draw.line(P(166 - i * 14, 138 + i * 3), P(156 - i * 14, 156 + i * 3), stroke: (paint: rgb("#e3d9c5"), thickness: 1.4pt)) }
  draw.line(P(140, 156), P(112, 112), stroke: (paint: rgb("#e3d9c5"), thickness: 2pt))
  draw.line(P(132, 162), P(92, 200), stroke: (paint: rgb("#e3d9c5"), thickness: 2pt))
  lab(170, 276, "(a)", sz: 7.4pt)

  // ================= 中：平面 =================
  draw.line(P(380, 120), P(430, 50), P(520, 36), P(600, 70), P(610, 150), P(560, 210), P(470, 220), P(400, 190), close: true, stroke: lw, fill: rgb("#f4f4f4"))
  draw.circle(P(530, 112), radius: 18 * u, fill: gray, stroke: thin)
  draw.line(P(514, 116), P(470, 134), P(420, 150), stroke: (paint: ink, thickness: 3pt))
  for i in range(5) { draw.line(P(508 - i * 13, 118 + i * 2), P(498 - i * 13, 136 + i * 2), stroke: thin) }
  draw.line(P(480, 132), P(450, 92), P(436, 74), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(474, 138), P(446, 174), P(428, 194), stroke: (paint: ink, thickness: 2pt))
  for (x, y, s, r) in ((430, 70, "1", 14), (410, 140, "2", 12), (456, 190, "3", 12)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#e8e8e8"), stroke: thin); lab(x, y, s, sz: 6.4pt)
  }
  lab(490, 246, "(b)", sz: 7.4pt)
  // 比例尺 0–50 cm
  for i in range(0, 5) { draw.rect(P(380 + i * 18, 268), P(398 + i * 18, 273), fill: if calc.even(i) { ink } else { white }, stroke: thin) }
  draw.content(P(380, 260), text(size: 5.8pt)[0], anchor: "center")
  draw.content(P(470, 260), text(size: 5.8pt)[50 cm], anchor: "center")

  // ================= 右：陶器 1–3 =================
  pot(720, 120, 80, 130); lab(720, 200, "1")
  pot(860, 118, 70, 100); lab(860, 182, "2")
  pot(980, 120, 64, 110); lab(980, 190, "3")
  // 比例尺
  for i in range(0, 5) { draw.rect(P(880 + i * 18, 250), P(898 + i * 18, 255), fill: if calc.even(i) { ink } else { white }, stroke: thin) }
  draw.content(P(880, 242), text(size: 5.8pt)[0], anchor: "center")
  draw.content(P(970, 242), text(size: 5.8pt)[50 cm], anchor: "center")
})