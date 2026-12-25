// =====================================================================
// 图 3.2 —— 欧拉后向、前向与中心有限差分近似（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig3.2.png（1065×484 px）
//
// 画面要素：
//   * 黑色曲线 u(x)，三个格点 j-1、j、j+1 处带黑色圆点；
//   * 红色割线（backward 后向差分）、绿色割线（forward 前向差分）、
//     蓝色割线（centred 中心差分），以及一条黑色 "real" 切线；
//   * 虚线网格与水平/垂直辅助线，x 轴上标出 (j-1)Δx、jΔx、(j+1)Δx 与 Δx。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1065
#let H = 484
#let u = 13.2 / W
#set page(width: 13.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#222222")
#let c-red = rgb("#d62728")
#let c-blue = rgb("#2f5597")
#let c-green = rgb("#2ca02c")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(70, 398), P(70, 45), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.line(P(70, 396), P(1045, 396), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))

  // ---- 虚线网格 ----
  let dash = (paint: c-ink, thickness: 0.8pt, dash: (array: (4pt, 4pt)))
  draw.line(P(75, 130), P(828, 130), stroke: dash)
  draw.line(P(75, 183), P(585, 183), stroke: dash)
  draw.line(P(75, 229), P(492, 229), stroke: dash)
  for x in (215, 355, 485, 625, 770, 900, 1040) {
    draw.line(P(x, 70), P(x, 396), stroke: dash)
  }

  // ---- 函数曲线 u(x) ----
  let curve = (
    (78, 306), (92, 330), (108, 350), (128, 366), (150, 375), (168, 376),
    (188, 370), (210, 358), (235, 345), (262, 331), (290, 313), (320, 292),
    (350, 272), (380, 249), (410, 228), (440, 210), (470, 194), (500, 182),
    (530, 165), (560, 148), (590, 136), (615, 131), (633, 131), (650, 136),
    (665, 141), (680, 149), (700, 157), (720, 170), (740, 188), (760, 208),
    (780, 228), (800, 248), (820, 270), (845, 297), (870, 318), (890, 330),
    (915, 340), (940, 344), (965, 340), (990, 325), (1015, 310), (1040, 290)
  )
  draw.line(..curve.map(((x, y)) => P(x, y)), stroke: 1.3pt + c-ink)

  // ---- 三条割线 / 切线 ----
  draw.line(P(422, 210), P(691, 106), stroke: 1.2pt + c-red)   // 后向差分
  draw.line(P(595, 112), P(802, 270), stroke: 1.2pt + c-green) // 前向差分
  draw.line(P(422, 181), P(828, 242), stroke: 1.2pt + c-blue)  // 中心差分
  draw.line(P(372, 118), P(800, 143), stroke: 1.1pt + c-ink)   // real 切线

  // ---- 三个格点 ----
  for p in ((485, 185), (625, 132), (770, 230)) {
    draw.circle(P(..p), radius: 5.5 * u, fill: c-ink, stroke: none)
  }

  // ---- Δx 双向箭头 ----
  draw.line(P(80, 455), P(200, 455), stroke: 1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))

  // ---- 文字标签 ----
  draw.content(P(62, 35), text(size: 12pt)[$u$])
  draw.content(P(25, 130), text(size: 9.5pt)[$u_j$])
  draw.content(P(25, 185), text(size: 9.5pt)[$u_(j-1)$])
  draw.content(P(25, 230), text(size: 9.5pt)[$u_(j+1)$])
  draw.content(P(485, 437), text(size: 9.5pt)[$(j - 1)Delta x$])
  draw.content(P(625, 437), text(size: 9.5pt)[$j Delta x$])
  draw.content(P(770, 437), text(size: 9.5pt)[$(j + 1)Delta x$])
  draw.content(P(135, 455), text(size: 9.5pt)[$Delta x$])
  draw.content(P(1035, 455), text(size: 9.5pt)[$x$])
  draw.content(P(715, 125), text(size: 9.5pt)[真实])
  draw.content(P(505, 165), rtext(-25deg, text(size: 9.5pt, fill: c-red)[后向]))
  draw.content(P(660, 205), rtext(38deg, text(size: 9.5pt, fill: c-green)[前向]))
  draw.content(P(610, 258), rtext(8deg, text(size: 9.5pt, fill: c-blue)[中心]))
})
