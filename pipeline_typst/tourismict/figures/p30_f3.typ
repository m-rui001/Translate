// =====================================================================
// p30_f3 —— 创新扩散的钟形曲线与五类采用者（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p30_f3.png（1072×648 px）
// 对称钟形曲线 + 四条分界竖线 + 五类采用者标签 + 底部参考文献。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1072×648，宽 15.6 cm
#let u = 15.6 / 1072
#set page(width: 15.6cm, height: 648 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let curve-st = 3.2pt + rgb("#4d4d4d")
#let axis-st = 2.4pt + black

#context canvas({
  draw.rect(P(0, 0), P(1072, 648), fill: white, stroke: none)

  // 基线
  draw.line(P(112, 451), P(1030, 451), stroke: 2.2pt + rgb("#333333"))

  // 钟形曲线（左右两段三次贝塞尔，关于 x=569 对称）
  draw.bezier(P(112, 451), P(569, 109), P(330, 451), P(440, 109), stroke: curve-st)
  draw.bezier(P(569, 109), P(1030, 451), P(700, 109), P(810, 451), stroke: curve-st)

  // 四条分界竖线
  for xx in (258, 390, 569, 758) {
    draw.line(P(xx, 65), P(xx, 451), stroke: axis-st)
  }

  // 五类采用者标签
  draw.content(P(185, 479), anchor: "center", text(size: 10.4pt, fill: rgb("#202020"), "Innovators"))
  draw.content(P(315, 479), anchor: "center", text(size: 10.4pt, fill: rgb("#202020"), [Early#linebreak()adopters]))
  draw.content(P(482, 479), anchor: "center", text(size: 10.4pt, fill: rgb("#202020"), [Early#linebreak()majority]))
  draw.content(P(668, 479), anchor: "center", text(size: 10.4pt, fill: rgb("#202020"), [Late#linebreak()majority]))
  draw.content(P(868, 479), anchor: "center", text(size: 10.4pt, fill: rgb("#202020"), "Laggards"))

  // 底部来源说明（小字多行）
  let src = rgb("#3a3a3a")
  let fs = 6.2pt
  draw.content(P(20, 528), anchor: "north-west", text(size: fs, fill: src)[
    Adapted from:#linebreak()
    Rogers, E.: Diffusion of Innovations. 3rd ed. The Free Press, New York (1986).#linebreak()
    Carter, L., Bélanger, F.: The utilization of e-government services: citizen trust, innovation and acceptance factors.#linebreak()
    Information Systems Journal, vol. 15, no. 1, pp. 5-25 (2005).#linebreak()
    Albertsen, L., Wiedmann, K.-P., Schmidt, S. The impact of innovation-related perception on consumer acceptance of food innovations –#linebreak()
    Development of an integrated framework of the consumer acceptance process. Food Quality and Preference, vol. 84, p. 1039 (2020).
  ])
})
