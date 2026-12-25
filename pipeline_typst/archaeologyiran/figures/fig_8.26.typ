// =====================================================================
// 图 8.26 —— 5 号墓（Burial 5）平面与随葬陶器
// 原图：figures/fig_8.26.jpg（920×382）
// 左上为墓坑照片（以灰色椭圆+骨骼示意近似），中部为墓坑平面，
// 右侧为陶器线图（编号 1–12）与 0–50 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 920
#let H = 382
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#c9c9c9")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 0.95pt)

#let lab(x, y, s, sz: 7.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let pot(x, y, w, h, kind: "罐") = {
  // 以 (x,y) 为中心画简易陶器轮廓
  if kind == "罐" {
    draw.line(P(x - w * 0.3, y - h * 0.5), P(x - w * 0.45, y - h * 0.35), P(x - w * 0.5, y), P(x - w * 0.38, y + h * 0.38), P(x - w * 0.18, y + h * 0.5), P(x + w * 0.18, y + h * 0.5), P(x + w * 0.38, y + h * 0.38), P(x + w * 0.5, y), P(x + w * 0.45, y - h * 0.35), P(x + w * 0.3, y - h * 0.5), stroke: lw, fill: rgb("#f7f7f7"), close: true)
    draw.line(P(x - w * 0.3, y - h * 0.5), P(x - w * 0.2, y - h * 0.58), P(x + w * 0.2, y - h * 0.58), P(x + w * 0.3, y - h * 0.5), stroke: lw)
  } else if kind == "碗" {
    draw.line(P(x - w * 0.5, y - h * 0.3), P(x - w * 0.42, y + h * 0.15), P(x - w * 0.2, y + h * 0.42), P(x + w * 0.2, y + h * 0.42), P(x + w * 0.42, y + h * 0.15), P(x + w * 0.5, y - h * 0.3), stroke: lw, fill: rgb("#f7f7f7"), close: true)
    draw.line(P(x - w * 0.5, y - h * 0.3), P(x + w * 0.5, y - h * 0.3), stroke: lw)
  } else {
    // 小杯
    draw.line(P(x - w * 0.35, y - h * 0.5), P(x - w * 0.45, y + h * 0.2), P(x - w * 0.2, y + h * 0.5), P(x + w * 0.2, y + h * 0.5), P(x + w * 0.45, y + h * 0.2), P(x + w * 0.35, y - h * 0.5), stroke: lw, fill: rgb("#f7f7f7"), close: true)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：照片示意 =================
  draw.rect(P(16, 16), P(214, 172), fill: rgb("#9c8f7a"), stroke: lw)
  draw.circle(P(115, 94), radius: (88 * u, 68 * u), fill: rgb("#c9b79a"), stroke: thin)
  // 骨骼示意
  draw.circle(P(160, 100), radius: 16 * u, fill: rgb("#e8e0d0"), stroke: thin)
  draw.line(P(144, 104), P(110, 118), P(70, 132), stroke: (paint: rgb("#ddd4c0"), thickness: 3pt))
  for i in range(5) { draw.line(P(138 - i * 12, 106 + i * 2), P(130 - i * 12, 122 + i * 2), stroke: (paint: rgb("#ddd4c0"), thickness: 1.4pt)) }
  draw.line(P(112, 118), P(80, 94), stroke: (paint: rgb("#ddd4c0"), thickness: 2pt))
  draw.line(P(110, 122), P(74, 148), stroke: (paint: rgb("#ddd4c0"), thickness: 2pt))
  draw.circle(P(86, 70), radius: 14 * u, fill: rgb("#b9aca0"), stroke: thin)
  lab(115, 190, "(a) 墓葬 5", sz: 7.0pt)

  // ================= 中部：墓坑平面 =================
  draw.line(P(250, 40), P(360, 26), P(460, 50), P(500, 110), P(480, 180), P(410, 210), P(320, 220), P(260, 180), P(236, 110), close: true, stroke: lw, fill: rgb("#f4f4f4"))
  // 骨架
  draw.circle(P(420, 120), radius: 16 * u, fill: gray, stroke: thin)
  draw.line(P(404, 122), P(360, 136), P(310, 148), stroke: (paint: ink, thickness: 3pt))
  for i in range(5) { draw.line(P(398 - i * 14, 124 + i * 2), P(388 - i * 14, 142 + i * 2), stroke: thin) }
  draw.line(P(370, 134), P(350, 96), P(336, 78), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(368, 140), P(340, 172), P(320, 190), stroke: (paint: ink, thickness: 2pt))
  // 随葬品位置
  for (x, y, s, r) in ((280, 70, "1", 18), (300, 170, "2", 15), (380, 60, "3", 14), (450, 170, "4", 16), (410, 60, "5", 12), (280, 130, "6", 13), (480, 100, "7", 12), (330, 60, "8", 10)) {
    draw.circle(P(x, y), radius: r * u, fill: rgb("#e8e8e8"), stroke: thin)
    lab(x, y, s, sz: 6.4pt)
  }
  lab(370, 246, "(b)", sz: 7.2pt)
  // 比例尺 0–50 cm
  for i in range(0, 5) { draw.rect(P(260 + i * 16, 268), P(276 + i * 16, 273), fill: if calc.even(i) { ink } else { white }, stroke: thin) }
  draw.content(P(260, 260), text(size: 5.8pt)[0], anchor: "center")
  draw.content(P(340, 260), text(size: 5.8pt)[50 cm], anchor: "center")

  // ================= 右侧：陶器 1–12 =================
  // 上排 1–4
  pot(570, 80, 50, 80, kind: "罐"); lab(570, 136, "1")
  pot(640, 78, 44, 64, kind: "碗"); lab(640, 122, "2")
  pot(710, 82, 48, 70, kind: "罐"); lab(710, 130, "3")
  pot(784, 84, 42, 60, kind: "碗"); lab(784, 126, "4")
  // 中排 5–8
  pot(560, 190, 46, 66, kind: "罐"); lab(560, 234, "5")
  pot(624, 190, 52, 58, kind: "碗"); lab(624, 228, "6")
  pot(690, 192, 42, 70, kind: "小"); lab(690, 238, "7")
  pot(756, 190, 48, 62, kind: "罐"); lab(756, 232, "8")
  pot(824, 194, 44, 60, kind: "碗"); lab(824, 232, "9")
  // 下排 10–12
  pot(590, 300, 54, 72, kind: "罐"); lab(590, 348, "10")
  pot(670, 302, 50, 60, kind: "碗"); lab(670, 342, "11")
  pot(750, 304, 44, 66, kind: "罐"); lab(750, 348, "12")
})