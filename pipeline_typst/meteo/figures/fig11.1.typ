// =====================================================================
// 图 11.1 —— 中心差分格式的稳定区域与半拉格朗日格式（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig11.1.png（1053×506 px）
//
// 绿色三角区（|μ| ≤ 1）为稳定区：在一个时间步 Δt 内传播距离不超过
// 一个网格长度 Δx；粉红色为不稳定区（μ > 1 或 μ < -1）。
// 红色点线表示 c = (4/3) Δx/Δt 的平流（红线 μ = 4/3），它落在不稳定
// 区中但仍可用半拉格朗日格式求解；α、p 为水平插值距离。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1053
#let H = 506
#let u = 13.2 / W
#set page(width: 13.2cm + 1pt, height: H * u * 1cm + 1pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#1a1a1a")
#let c-pink = rgb("#f7c6bd")
#let c-green = rgb("#6aa56a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")

#let xj = (90, 204, 319, 433, 548, 662, 777, 891, 1006)
#let yt = (30, 168, 303, 441)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 不稳定区（粉红底色） ----
  draw.rect(P(90, 30), P(1006, 441), fill: c-pink, stroke: none)
  // ---- 稳定区（绿色三角形） ----
  draw.line(P(204, 441), P(548, 30), P(891, 441), fill: c-green, stroke: none, close: true)

  // ---- 网格线 ----
  for x in xj { draw.line(P(x, 30), P(x, 441), stroke: 1.2pt + c-ink) }
  for y in yt { draw.line(P(90, y), P(1006, y), stroke: 1.2pt + c-ink) }
  draw.rect(P(90, 30), P(1006, 441), stroke: 1.4pt + c-ink)

  // ---- 红色点线：c = (4/3) Δx/Δt ----
  draw.line(P(90, 441), P(548, 30), stroke: (paint: c-red, thickness: 2pt, dash: (array: (2pt, 4pt))))
  draw.content(P(170, 405), rtext(56deg, text(size: 16pt, fill: c-red)[$mu = 4 \/ 3$]))

  // ---- 关键点 ----
  draw.circle(P(548, 30), radius: 11 * u, fill: c-red, stroke: none)
  draw.circle(P(400, 168), radius: 9 * u, fill: none, stroke: 2.4pt + c-red)
  draw.circle(P(428, 168), radius: 7 * u, fill: c-red, stroke: none)

  // ---- 蓝色插值箭头 ----
  draw.line(P(430, 168), P(493, 168), stroke: 1.6pt + c-blue,
    mark: (start: (symbol: ">", fill: c-blue), end: (symbol: ">", fill: c-blue)))
  draw.line(P(493, 168), P(560, 168), stroke: 1.6pt + c-blue,
    mark: (start: (symbol: ">", fill: c-blue), end: (symbol: ">", fill: c-blue)))
  draw.content(P(462, 150), text(size: 15pt, fill: c-blue)[$alpha$])
  draw.content(P(548, 150), text(size: 15pt, fill: c-blue)[$p$])

  // ---- 区域与坐标标注 ----
  draw.content(P(110, 82), text(size: 17pt)[$mu > 1$])
  draw.content(P(900, 82), text(size: 17pt)[$mu < -1$])
  draw.content(P(585, 260), text(size: 21pt)[$|mu| <= 1$])
  let yl = ("n+1", "n", "n-1", "n-2")
  for (i, y) in yt.enumerate() {
    draw.content(P(72, y), text(size: 14pt)[#yl.at(i)], anchor: "east")
  }
  let xl = ("j-4", "j-3", "j-2", "j-1", "j", "j+1", "j+2", "j+3", "j+4")
  for (i, x) in xj.enumerate() {
    draw.content(P(x, 470), text(size: 14pt)[#xl.at(i)])
  }
})
