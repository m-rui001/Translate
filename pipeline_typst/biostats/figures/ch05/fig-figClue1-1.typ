// 聚类稳定性分析：一致性箱线图（左）与隶属概率（右，E3.25/E3.5 分面）（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12.8cm, height: 6.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let u = 12.8 / 1280
#context canvas({
  bg(u, 1280, 640)
  // ---- 左图：箱线图 ----
  gpanel(u, 70, 30, 330, 500, fill: rgb("#EBEBEB"), gx: (110, 250), gy: (120, 220, 320, 420))
  gaxis(u, 70, 30, 330, 500, xticks: ((150, "E3.25"), (310, "E3.5")), yticks: ((520, "0.45"), (440, "0.55"), (360, "0.65"), (280, "0.75"), (200, "0.85"), (120, "0.95")), xlab: "day", ylab: "agreement", xoff: 8, yoff: 4, xlab-off: 22, ylab-off: 40, tick: 7pt, lab: 9pt)
  // E3.25：中位数约 0.62，离群点稀疏分布于 0.50–0.72
  let blue = rgb("#3B3BD6")
  draw.rect(P(u, 120, 300), P(u, 185, 240), fill: rgb("#B9C4F2"), stroke: 1pt + blue)
  ln(u, 120, 270, 185, 270, stroke: 2pt + blue)
  ln(u, 152, 300, 152, 360, stroke: 1pt + blue); ln(u, 138, 360, 166, 360, stroke: 1pt + blue)
  ln(u, 152, 240, 152, 175, stroke: 1pt + blue); ln(u, 138, 175, 166, 175, stroke: 1pt + blue)
  for (i, dy) in ((0, 405), (1, 395), (2, 385), (3, 378), (4, 372), (5, 420), (6, 350), (7, 410)) { dot(u, 152 + (calc.rem(i, 3) - 1) * 8, dy, r: 2.2, fill: blue) }
  // E3.5：箱体约 0.80–0.90，中位数 0.86
  draw.rect(P(u, 270, 210), P(u, 335, 125), fill: rgb("#B9C4F2"), stroke: 1pt + blue)
  ln(u, 270, 155, 335, 155, stroke: 2pt + blue)
  ln(u, 302, 210, 302, 260, stroke: 1pt + blue); ln(u, 288, 260, 316, 260, stroke: 1pt + blue)
  ln(u, 302, 125, 302, 110, stroke: 1pt + blue); ln(u, 288, 110, 316, 110, stroke: 1pt + blue)
  for (i, dy) in ((0, 280), (1, 290), (2, 270), (3, 300), (4, 310), (5, 325), (6, 330), (7, 340), (8, 355)) { dot(u, 302 + (calc.rem(i, 3) - 1) * 8, dy, r: 2.2, fill: blue) }
  // ---- 右侧两个分面：隶属概率 ----
  let fac = ((480, "E3.25", rgb("#F8766D")), (810, "E3.5", rgb("#00BFC4")))
  for (fx, label, col) in fac {
    rect(u, fx, 45, 290, 505, fill: rgb("#EBEBEB"), stroke: none)
    for j in range(6) { pl(u, ((fx, 90 + j * 90), (fx + 290, 90 + j * 90)), stroke: 0.6pt + white) }
    for j in range(5) { pl(u, ((fx + j * 72, 45), (fx + j * 72, 550)), stroke: 0.6pt + white) }
    rect(u, fx, 45, 290, 505, fill: none, stroke: 1pt + rgb("#555555"))
    txt(u, fx + 145, 22, label, size: 9pt)
    for i in range(0, 26) {
      let p = 0.02 + 0.97 * calc.pow(i / 25, 1.6)
      if label == "E3.5" { p = if i < 10 { 0.02 + 0.01 * (i / 10) } else { 0.88 + 0.11 * (i - 10) / 15 } }
      dot(u, fx + 20 + i * 9.6, 550 - p * 460, r: 2.6, fill: col)
    }
  }
  txt(u, 565, 625, "x", size: 9pt)
  txtr(u, 425, 300, "y", size: 9pt)
  txt(u, 1110, 200, "day", size: 8pt)
  draw.rect(P(u, 1100, 235), P(u, 1108, 243), fill: rgb("#F8766D"), stroke: none); txt(u, 1113, 240, "E3.25", size: 7pt)
  draw.rect(P(u, 1100, 265), P(u, 1108, 273), fill: rgb("#00BFC4"), stroke: none); txt(u, 1113, 270, "E3.5", size: 7pt)
})
