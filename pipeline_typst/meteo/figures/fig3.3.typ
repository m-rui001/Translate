// =====================================================================
// 图 3.3 —— 欧拉前向时间积分示意（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig3.3.png（961×800 px）
//
// 画面要素：
//   * 黑色坐标轴 t（横）与 u（纵），绿色精确解 u(t)；
//   * 蓝色切线（Tangent line）经 (n, u^n) 延伸到 n+1 处给出近似数值解；
//   * 竖直双向箭头标出 Error ε；水平箭头标出 Δt 与欧拉前向时间积分区间。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 961
#let H = 800
#let u = 12.5 / W
#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#222222")
#let c-red = rgb("#d62728")
#let c-blue = rgb("#2f5597")
#let c-green = rgb("#2ca02c")
#let c-orange = rgb("#ff7f0e")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(78, 720), P(78, 25), stroke: 1.3pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.line(P(35, 713), P(942, 713), stroke: 1.3pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))

  // ---- 虚线辅助线 ----
  let dash = (paint: c-ink, thickness: 0.9pt, dash: (array: (4pt, 4pt)))
  draw.line(P(82, 122), P(795, 122), stroke: dash)
  draw.line(P(82, 385), P(420, 385), stroke: dash)
  draw.line(P(420, 385), P(420, 712), stroke: dash)
  draw.line(P(795, 82), P(795, 712), stroke: dash)

  // ---- 精确解 u(t)：绿色曲线 ----
  let exact = (
    (108, 705), (150, 655), (200, 595), (260, 533), (320, 481), (380, 436),
    (420, 410), (460, 385), (500, 362), (540, 342), (580, 322), (620, 303),
    (660, 286), (700, 268), (740, 252), (780, 238), (808, 230), (820, 226)
  )
  draw.line(..exact.map(((x, y)) => P(x, y)), stroke: 1.3pt + c-green)

  // ---- 切线 / 数值解：蓝色直线 ----
  draw.line(P(120, 594), P(795, 82), stroke: 1.3pt + c-blue)

  // ---- 关键点 ----
  draw.circle(P(420, 385), radius: 5.5 * u, fill: c-blue, stroke: none)
  draw.circle(P(795, 82), radius: 5.5 * u, fill: c-blue, stroke: none)
  draw.circle(P(820, 226), radius: 5.5 * u, fill: c-green, stroke: none)

  // ---- 误差竖直双向箭头 ----
  draw.line(P(800, 88), P(800, 222), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))

  // ---- Δt 水平双向箭头 ----
  draw.line(P(425, 670), P(793, 670), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))

  // ---- 欧拉前向积分区间（红色） ----
  draw.line(P(421, 777), P(803, 777), stroke: 1.2pt + c-red,
    mark: (start: (symbol: ">", fill: c-red), end: (symbol: ">", fill: c-red)))

  // ---- 文字标签 ----
  draw.content(P(72, 120), text(size: 10.5pt)[$u^(n+1)$])
  draw.content(P(68, 385), text(size: 10.5pt)[$u^n$])
  draw.content(P(420, 738), text(size: 10.5pt)[$n$])
  draw.content(P(808, 738), text(size: 10.5pt)[$n + 1$])
  draw.content(P(600, 690), text(size: 10.5pt)[$Delta t$])
  draw.content(P(608, 755), text(size: 9.5pt, fill: c-red)[Euler 前向时间积分])
  draw.content(P(548, 296), rtext(-38deg, text(size: 9.5pt, fill: c-blue)[切线]))
  draw.content(P(232, 605), text(size: 10.5pt, fill: c-orange)[$u(t)$])
  draw.content(P(826, 98), text(size: 9.5pt, fill: c-blue)[近似], anchor: "west")
  draw.content(P(826, 122), text(size: 9.5pt, fill: c-blue)[数值], anchor: "west")
  draw.content(P(826, 146), text(size: 9.5pt, fill: c-blue)[解], anchor: "west")
  draw.content(P(826, 176), text(size: 9.5pt)[误差], anchor: "west")
  draw.content(P(818, 205), text(size: 13pt)[$epsilon$], anchor: "west")
  draw.content(P(830, 245), text(size: 9.5pt, fill: c-orange)[精确], anchor: "west")
  draw.content(P(830, 269), text(size: 9.5pt, fill: c-orange)[解], anchor: "west")
})
