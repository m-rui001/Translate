// =====================================================================
// 图 12.2 —— 固定深度层坐标的 B 网格与 C 网格有限差分单元（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig12.2.png（1063×484 px）
//
// 左：B 网格单元，w 位于单元中心，uv 位于水平/垂直界面；
// 右：C 网格单元，u、v、w 分别位于东/西面心、南/北面心与单元中心。
// 亮黄色为顶面/侧面，浅黄色为底面；Δx、Δy、Δz 标出网格步长。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1063
#let H = 484
#let u = 13.2 / W
#set page(width: 13.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-yel = rgb("#fff200")
#let c-pale = rgb("#fff68f")
#let c-red = rgb("#d62728")

// 画一个立方体单元（dx 为水平整体偏移）：顶面、侧面亮黄，底面浅黄
#let cube(dx) = {
  // 底面（浅黄）：前底边 (95,398)-(368,398)，后底边 (192,265)-(465,265)
  draw.line(
    P(95 + dx, 398), P(368 + dx, 398), P(465 + dx, 265), P(192 + dx, 265),
    fill: c-pale, stroke: 1.3pt + c-ink, close: true)
  // 顶面（亮黄）：(95,155),(213,22),(476,22),(368,155)
  draw.line(
    P(95 + dx, 155), P(213 + dx, 22), P(476 + dx, 22), P(368 + dx, 155),
    fill: c-yel, stroke: 1.3pt + c-ink, close: true)
  // 前侧面（亮黄）
  draw.line(
    P(95 + dx, 155), P(368 + dx, 155), P(368 + dx, 398), P(95 + dx, 398),
    fill: c-yel, stroke: 1.3pt + c-ink, close: true)
  // 右侧面（亮黄）
  draw.line(
    P(368 + dx, 155), P(476 + dx, 22), P(476 + dx, 265), P(368 + dx, 398),
    fill: c-yel, stroke: 1.3pt + c-ink, close: true)
  // 内部可见边
  draw.line(P(192 + dx, 155), P(192 + dx, 265), stroke: 1.2pt + c-ink)
  draw.line(P(192 + dx, 265), P(368 + dx, 265), stroke: 1.2pt + c-ink)
  draw.line(P(95 + dx, 398), P(192 + dx, 265), stroke: 1.2pt + c-ink)
  draw.line(P(368 + dx, 265), P(368 + dx, 155), stroke: 1.2pt + c-ink)
}

// 白底标签（盖住其下线条）
#let lab(x, y, body) = {
  draw.rect(P(x - 38, y - 13), P(x + 40, y + 13), fill: white, stroke: none)
  draw.content(P(x, y), body)
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：B 网格 =================
  cube(0)
  draw.content(P(80, 65), text(size: 15pt)[B 网格])
  lab(270, 80, text(size: 10pt)[$w_(i,j,k)$])
  lab(200, 172, text(size: 10pt)[$u v_(i-1,1,k)$])
  lab(455, 150, text(size: 10pt)[$u v_(i,j,k)$])
  lab(112, 275, text(size: 10pt)[$u v_(i-1,j-1,k)$])
  lab(330, 275, text(size: 10pt)[$u v_(i,j-1,k)$])
  draw.content(P(270, 340), text(size: 10pt, fill: rgb("#555555"))[$w_(i,j,k-1)$])
  // 步长标注
  draw.line(P(60, 155), P(60, 398), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(38, 275), text(size: 13pt)[$Delta z$])
  draw.line(P(95, 430), P(360, 430), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(220, 462), text(size: 13pt)[$Delta x$])
  draw.line(P(378, 392), P(500, 268), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(470, 320), text(size: 13pt)[$Delta y$])

  // ================= 右侧：C 网格 =================
  cube(538)
  draw.content(P(610, 65), text(size: 15pt)[C 网格])
  lab(795, 75, text(size: 10pt)[$w_(i,j,k)$])
  lab(820, 125, text(size: 10pt)[$v_(i,j,k)$])
  lab(660, 210, text(size: 10pt)[$u_(i-1,j,k)$])
  lab(765, 245, text(size: 10pt)[$v_(i-1,j,k)$])
  lab(940, 210, text(size: 10pt)[$u_(i,j,k)$])
  draw.content(P(785, 335), text(size: 10pt, fill: rgb("#555555"))[$w_(i,j,k-1)$])
  // 步长标注
  draw.line(P(598, 155), P(598, 398), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(576, 275), text(size: 13pt)[$Delta z$])
  draw.line(P(638, 430), P(905, 430), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(755, 462), text(size: 13pt)[$Delta x$])
  draw.line(P(915, 392), P(1038, 268), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(1015, 320), text(size: 13pt)[$Delta y$])
})
