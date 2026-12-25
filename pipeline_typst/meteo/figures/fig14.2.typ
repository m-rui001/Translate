// =====================================================================
// 图 14.2 —— (m, n) 波数空间中的三角截断（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig14.2.png（955×501 px）
//
// 画面要素：
//   * 横轴 m、纵轴 n，原点在底部中央；
//   * 蓝色圆点：三角截断区内的球谐模态（n ≤ N = 8，|m| ≤ n）；
//   * 红色圆点：截断区外、楔形 |m| ≤ n 内的模态（9 ≤ n ≤ 14）；
//   * 两条虚线 n = ±m 给出楔形边界；水平蓝线标出 n = N；
//   * 横轴上的 -M、M 标出截断三角形底边两端。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 955
#let H = 501
#let u = 13.2 / W
#set page(width: 13.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")

// 网格参数：原点 (470, 456)，步长 dx=26.7、dy=26.75；N = 8，最大 n = 14
#let ox = 470
#let oy = 456
#let dx = 26.7
#let dy = 26.75
#let NN = 8
#let NMAX = 14

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(20, oy), P(942, oy), stroke: 1.4pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.line(P(ox, oy), P(ox, 28), stroke: 1.4pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))

  // ---- 楔形边界虚线 n = ±m ----
  let dash = (paint: c-ink, thickness: 0.9pt, dash: (array: (3pt, 3pt)))
  draw.line(P(ox - NMAX * dx - 12, oy - NMAX * dy - 12), P(ox, oy), stroke: dash)
  draw.line(P(ox, oy), P(ox + NMAX * dx + 12, oy - NMAX * dy - 12), stroke: dash)

  // ---- 蓝色模态点（三角截断区）与蓝色顶边 ----
  draw.line(P(ox - NN * dx, oy - NN * dy), P(ox + NN * dx, oy - NN * dy), stroke: 1.2pt + c-blue)
  for n in range(0, NN + 1) {
    for m in range(-n, n + 1) {
      draw.circle(P(ox + m * dx, oy - n * dy), radius: 3.4 * u, fill: c-blue, stroke: none)
    }
  }
  // ---- 红色模态点（截断区外） ----
  for n in range(NN + 1, NMAX + 1) {
    for m in range(-n, n + 1) {
      draw.circle(P(ox + m * dx, oy - n * dy), radius: 3.4 * u, fill: c-red, stroke: none)
    }
  }

  // ---- 三角形底边端点 M、-M 的竖直投影线 ----
  draw.line(P(ox - NN * dx, oy), P(ox - NN * dx, oy - NN * dy), stroke: 0.9pt + c-ink)
  draw.line(P(ox + NN * dx, oy), P(ox + NN * dx, oy - NN * dy), stroke: 0.9pt + c-ink)

  // ---- 文字标注 ----
  draw.content(P(72, 52), text(size: 12pt)[$n = -m$])
  draw.content(P(838, 58), text(size: 12pt)[$n = m$])
  draw.content(P(490, 34), text(size: 13pt)[$n$])
  draw.content(P(932, 482), text(size: 13pt)[$m$])
  draw.content(P(492, 215), text(size: 12pt)[$N$])
  draw.content(P(ox - NN * dx, 480), text(size: 11pt)[$-M$])
  draw.content(P(ox + NN * dx, 480), text(size: 11pt)[$M$])
})
