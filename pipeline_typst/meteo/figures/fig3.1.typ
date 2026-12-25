// =====================================================================
// 图 3.1 —— 割线趋于切线的导数示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig3.1.png（991×592 px）
//
// 画面要素：
//   * 黑色曲线 u(x)，蓝色切线（x 处导数），红色割线（x 与 x+Δx 之间）；
//   * 两条虚线标出 u(x) 与 u(x+Δx) 的水平位置及 x、x+Δx 的垂直位置；
//   * 红色竖直双向箭头标出差值 ε（Exact solution 的误差位置）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 991
#let H = 592
#let u = 13 / W
#set page(width: 13cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
// 旋转文字辅助（顶层定义，避免与 CeTZ 的 rotate 同名）
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#222222")
#let c-red = rgb("#d62728")
#let c-blue = rgb("#2f5597")
#let c-green = rgb("#2ca02c")

#context canvas({
  import draw: *
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(153, 520), P(153, 50), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.line(P(110, 515), P(975, 515), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))

  // ---- 虚线辅助线 ----
  let dash = (paint: c-ink, thickness: 0.8pt, dash: (array: (4pt, 4pt)))
  draw.line(P(157, 164), P(843, 164), stroke: dash)
  draw.line(P(157, 414), P(465, 414), stroke: dash)
  draw.line(P(465, 414), P(465, 595), stroke: dash)
  draw.line(P(843, 164), P(843, 595), stroke: dash)

  // ---- 函数曲线 u(x)：绿色 ----
  let curve = (
    (224, 486), (270, 477), (320, 465), (380, 446), (465, 419), (540, 385),
    (620, 342), (700, 296), (770, 238), (845, 166), (895, 99), (925, 55), (942, 19)
  )
  draw.line(..curve.map(((x, y)) => P(x, y)), stroke: 1.3pt + c-green)

  // ---- 割线（红）与切线（蓝） ----
  draw.line(P(330, 505), P(932, 106), stroke: 1.2pt + c-red)
  draw.line(P(275, 486), P(869, 270), stroke: 1.2pt + c-blue)

  // ---- 关键点：黑色圆点 ----
  draw.circle(P(465, 414), radius: 5.2 * u, fill: c-ink, stroke: none)
  draw.circle(P(843, 164), radius: 5.2 * u, fill: c-ink, stroke: none)

  // ---- 误差竖直双向箭头 ----
  draw.line(P(843, 172), P(843, 268), stroke: 1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))

  // ---- Δx 水平双向箭头 ----
  draw.line(P(465, 468), P(843, 468), stroke: 1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))

  // ---- 文字标签 ----
    draw.content(P(52, 164), text(size: 9.5pt)[$u(x + Delta x)$])
  draw.content(P(52, 414), text(size: 9.5pt)[$u(x)$])
  draw.content(P(483, 550), text(size: 9.5pt)[$x$])
  draw.content(P(868, 550), text(size: 9.5pt)[$x + Delta x$])
  draw.content(P(650, 492), text(size: 9.5pt)[$Delta x$])
  draw.content(P(902, 195), text(size: 9.5pt)[误差], anchor: "west")
  draw.content(P(888, 228), text(size: 11pt)[$epsilon$], anchor: "west")
  draw.content(P(608, 282), rtext(-24deg, text(size: 9.5pt, fill: c-red)[割线]))
  draw.content(P(628, 345), rtext(-20deg, text(size: 9.5pt, fill: c-blue)[切线]))
})
