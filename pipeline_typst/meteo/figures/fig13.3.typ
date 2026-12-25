// =====================================================================
// 图 13.3 —— C 网格水平视图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig13.3.png（562×559 px）
//
// 画面为 3×3 个 C 网格单元：
//   ξ（涡度，橙）位于格点，v（经向速度，蓝）位于南北面心，
//   u（纬向速度，红）位于东西面心，h（高度，绿）位于单元中心。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 562
#let H = 559
#let u = 9.4 / W
#set page(width: 9.4cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#2e8b3d")
#let c-orange = rgb("#e67e22")

// 白底标签
#let tag(x, y, body) = {
  draw.rect(P(x - 15, y - 14), P(x + 15, y + 14), fill: white, stroke: none)
  draw.content(P(x, y), body)
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格线（先画线，再用白底标签留白） ----
  for y in (46, 265, 483) {
    draw.line(P(90, y), P(531, y), stroke: 1.4pt + c-ink)
  }
  for x in (90, 300, 531) {
    draw.line(P(x, 46), P(x, 483), stroke: 1.4pt + c-ink)
  }

  // ---- ξ（橙）：格点上的涡度 ----
  for y in (46, 265, 483) {
    for x in (90, 300, 531) {
      tag(x, y, text(fill: c-orange)[$xi$])
    }
  }
  // ---- v（蓝）：南北面心 ----
  for y in (46, 265, 483) {
    for x in (207, 435) {
      tag(x, y, text(fill: c-blue)[$v$])
    }
  }
  // ---- u（红）：东西面心 ----
  for y in (144, 372) {
    for x in (90, 300, 531) {
      tag(x, y, text(fill: c-red)[$u$])
    }
  }
  // ---- h（绿）：单元中心 ----
  for y in (144, 372) {
    for x in (207, 435) {
      tag(x, y, text(fill: c-green)[$h$])
    }
  }

  // ---- 行/列标签 ----
  draw.content(P(32, 50), text(fill: c-orange)[$j + 1$], anchor: "east")
  draw.content(P(38, 150), text(fill: c-green)[$j + 1$], anchor: "east")
  draw.content(P(40, 265), text(fill: c-orange)[$j$], anchor: "east")
  draw.content(P(44, 372), text(fill: c-green)[$j$], anchor: "east")
  draw.content(P(32, 480), text(fill: c-orange)[$j - 1$], anchor: "east")
  draw.content(P(110, 540), text(fill: c-orange)[$i - 1$])
  draw.content(P(207, 540), text(fill: c-green)[$i$])
  draw.content(P(305, 540), text(fill: c-orange)[$i$])
  draw.content(P(420, 540), text(fill: c-green)[$i + 1$])
  draw.content(P(520, 540), text(fill: c-orange)[$i + 1$])
})
