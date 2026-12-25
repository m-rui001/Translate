// =====================================================================
// 图 9.1 —— 泊松方程与拉普拉斯方程的网格（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig9.1.png（551×524 px）
//
// 画面要素：
//   * 矩形计算域，边界（蓝色圆点）上需给定边界值；
//   * 绿色圆点为计算红色点（j, i）时用到的四个相邻点；
//   * 橙色箭头指示迭代计算的起始/扫描方向；
//   * 右上角双向箭头标出网格步长 Δx、Δy。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 551
#let H = 524
#let u = 9.6 / W
#set page(width: 9.6cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-green = rgb("#2e8b3d")
#let c-red = rgb("#d62728")
#let c-orange = rgb("#ff7f0e")

#let xs = (68, 127, 190, 253, 316, 379, 442, 505)
#let ys = (22, 82, 142, 203, 263, 323, 383, 443, 478)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 计算域边界（实线）与内部网格线（虚线） ----
  draw.line(P(68, 22), P(505, 22), stroke: 1.5pt + c-ink)
  draw.line(P(505, 22), P(505, 478), stroke: 1.5pt + c-ink)
  draw.line(P(68, 478), P(505, 478), stroke: 1.5pt + c-ink)
  draw.line(P(68, 22), P(68, 478), stroke: 1.5pt + c-ink)
  let dash = (paint: c-ink, thickness: 0.8pt, dash: (array: (2pt, 3pt)))
  for x in xs.slice(1, -1) { draw.line(P(x, 22), P(x, 478), stroke: dash) }
  for y in ys.slice(1, -1) { draw.line(P(68, y), P(505, y), stroke: dash) }

  // ---- 边界蓝点 ----
  for x in xs {
    draw.circle(P(x, 22), radius: 4.5 * u, fill: c-blue, stroke: none)
    draw.circle(P(x, 478), radius: 4.5 * u, fill: c-blue, stroke: none)
  }
  for y in ys.slice(1, -1) {
    draw.circle(P(68, y), radius: 4.5 * u, fill: c-blue, stroke: none)
    draw.circle(P(505, y), radius: 4.5 * u, fill: c-blue, stroke: none)
  }

  // ---- 绿色相邻点与红色中心点（取中心格点 j=253?, i=263） ----
  // 中心红色点位于 (316, 263)，四邻点 (253,263)、(379,263)、(316,203)、(316,323)
  draw.circle(P(316, 263), radius: 5 * u, fill: c-red, stroke: none)
  for p in ((253, 263), (379, 263), (316, 203), (316, 323)) {
    draw.circle(P(..p), radius: 5 * u, fill: c-green, stroke: none)
  }

  // ---- 橙色迭代方向箭头 ----
  draw.line(P(128, 400), P(212, 400), stroke: 2.2pt + c-orange, mark: (end: (symbol: ">", fill: c-orange)))

  // ---- Δy、Δx 双向箭头 ----
  draw.line(P(333, 36), P(333, 100), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(372, 62), text(size: 11pt)[$Delta y$])
  draw.line(P(380, 47), P(465, 47), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(430, 75), text(size: 11pt)[$Delta x$])

  // ---- 坐标/网格标签 ----
  draw.content(P(40, 40), text(size: 11pt)[$J Y$], anchor: "east")
  draw.content(P(36, 150), text(size: 11pt)[$j + 1$], anchor: "east")
  draw.content(P(36, 268), text(size: 11pt)[$j$], anchor: "east")
  draw.content(P(36, 330), text(size: 11pt)[$j - 1$], anchor: "east")
  draw.content(P(40, 478), text(size: 11pt)[$I$], anchor: "east")
  draw.content(P(68, 508), text(size: 11pt)[$I$])
  draw.content(P(190, 508), text(size: 11pt)[$i - 1$])
  draw.content(P(316, 508), text(size: 11pt)[$i$])
  draw.content(P(379, 508), text(size: 11pt)[$i + 1$])
  draw.content(P(505, 508), text(size: 11pt)[$I X$])
})
