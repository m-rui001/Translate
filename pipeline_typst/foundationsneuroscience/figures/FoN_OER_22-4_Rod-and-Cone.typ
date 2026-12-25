// ============================================================
//  图：视杆细胞与视锥细胞（FoN_OER_22-4_Rod-and-Cone，1281x556）
//  左：视杆细胞（Rod，紫色，细长外段）；右：视锥细胞（Cone，蓝色，锥形外段）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 556 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 556), fill: white, stroke: none)

  // 视杆（紫，长杆状外段）
  T(P(520, 45), [视杆细胞], size: 12pt)
  draw.rect(P(500, 80), P(544, 250), fill: rgb("#9a5aa8"), stroke: 2pt + rgb("#4a2a56"), radius: 0.10)
  for i in range(12) {
    draw.line(P(502, 96 + i * 12), P(542, 96 + i * 12), stroke: 1pt + rgb("#4a2a56"))
  }
  draw.rect(P(506, 252), P(538, 330), fill: rgb("#c9a8d8"), stroke: 2pt + rgb("#4a2a56"), radius: 0.10)
  draw.circle(P(522, 380), radius: (16 * u, 34 * u), fill: rgb("#9a5aa8"), stroke: 2pt + rgb("#4a2a56"))
  draw.line(P(522, 414), P(522, 470), stroke: 2.4pt + rgb("#4a2a56"))
  draw.circle(P(522, 485), radius: 0.13, fill: rgb("#9a5aa8"), stroke: 1.6pt + rgb("#4a2a56"))

  // 视锥（蓝，锥形外段）
  T(P(780, 45), [视锥细胞], size: 12pt)
  draw.line(..(P(770, 80), P(800, 80), P(790, 250), P(765, 250)), close: true, fill: rgb("#4f9ad0"), stroke: 2pt + rgb("#1f4a70"))
  for i in range(9) {
    draw.line(P(772 + i * 0.8, 96 + i * 14), P(796 - i * 0.8, 96 + i * 14), stroke: 1pt + rgb("#1f4a70"))
  }
  draw.rect(P(762, 252), P(794, 330), fill: rgb("#a8c8e0"), stroke: 2pt + rgb("#1f4a70"), radius: 0.10)
  draw.circle(P(778, 380), radius: (16 * u, 34 * u), fill: rgb("#4f9ad0"), stroke: 2pt + rgb("#1f4a70"))
  draw.line(P(778, 414), P(778, 470), stroke: 2.4pt + rgb("#1f4a70"))
  draw.circle(P(778, 485), radius: 0.13, fill: rgb("#4f9ad0"), stroke: 1.6pt + rgb("#1f4a70"))
})
