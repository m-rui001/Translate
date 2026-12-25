// =====================================================================
// 图 7.11 —— C 网格上的 u、v、h、ξ 点位（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig7.11.png（895×851 px）
//
// 画面为 2×3 个 C 网格单元：
//   ξ（涡度，橙）在格点，v（经向速度，蓝）在南北面心，
//   u（纬向速度，红）在东西面心，h（高度，绿）在单元中心。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 895
#let H = 851
#let u = 12.6 / W
#set page(width: 12.6cm + 1pt, height: H * u * 1cm + 1pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-green = rgb("#2e8b3d")
#let c-orange = rgb("#e67e22")

#let tag(x, y, body) = {
  draw.rect(P(x - 18, y - 16), P(x + 18, y + 16), fill: white, stroke: none)
  draw.content(P(x, y), body)
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格线（先画线，再用白底标签留白） ----
  for y in (45, 385, 720) {
    draw.line(P(175, y), P(808, y), stroke: 2pt + c-ink)
  }
  for x in (175, 500, 808) {
    draw.line(P(x, 45), P(x, 720), stroke: 2pt + c-ink)
  }

  // ---- ξ（橙）：格点 ----
  for y in (45, 385, 720) {
    for x in (175, 500, 808) {
      tag(x, y, text(fill: c-orange)[$xi$])
    }
  }
  // ---- v（蓝）：南北面心 ----
  for y in (45, 385, 720) {
    for x in (320, 690) {
      tag(x, y, text(fill: c-blue)[$v$])
    }
  }
  // ---- u（红）：东西面心 ----
  for y in (210, 550) {
    for x in (175, 500, 808) {
      tag(x, y, text(fill: c-red)[$u$])
    }
  }
  // ---- h（绿）：单元中心 ----
  for y in (210, 550) {
    for x in (320, 690) {
      tag(x, y, text(fill: c-green)[$h$])
    }
  }

  // ---- 行/列索引 ----
  draw.content(P(65, 50), text(fill: c-orange)[$j + 1$])
  draw.content(P(55, 220), text(fill: c-green)[$j + 1$])
  draw.content(P(85, 390), text(fill: c-orange)[$j$])
  draw.content(P(75, 560), text(fill: c-green)[$j$])
  draw.content(P(65, 725), text(fill: c-orange)[$j - 1$])
  draw.content(P(155, 795), text(fill: c-orange)[$i - 1$])
  draw.content(P(320, 795), text(fill: c-green)[$i$])
  draw.content(P(480, 795), text(fill: c-orange)[$i$])
  draw.content(P(690, 795), text(fill: c-green)[$i + 1$])
  draw.content(P(790, 795), text(fill: c-orange)[$i + 1$])
})
