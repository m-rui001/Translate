// =====================================================================
// 图 8.21 —— Eclipse 中错误报告时间与首次响应时间的小提琴图
// 原图：figures/8.21.png（760×550 px）
// 纵轴（对数）：秒（4–18 即 1e+04–1e+18）；黄色小提琴 + 黑箱 + 红点；
// 顶部标题为品红色 “GitHub–Local”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 760
#set page(width: W*1cm, height: 550 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let YEL = rgb("#FFFF8C")
#let MAG = rgb("#FF00FF")
#let RD = rgb("#FF0000")

#context canvas({
  draw.rect(P(0, 0), P(760, 550), fill: white, stroke: none)
  draw.line(P(90, 20), P(90, 470), stroke: 1.1pt + K)
  draw.line(P(90, 470), P(730, 470), stroke: 1.1pt + K)
  for (i, t) in ("18", "16", "14", "12", "10", "8", "6", "4").enumerate() {
    let y = 40 + i * 60
    draw.line(P(83, y), P(90, y), stroke: 1pt + K)
    draw.content(P(77, y), [#t], anchor: "east")
  }
  draw.content(P(408, 505), text(size: 13pt, fill: MAG)[GitHub–Local], anchor: "center")
  // 小提琴外形（左右对称贝塞尔）
  draw.bezier(P(408, 40), P(408, 470), P(500, 90), P(480, 440), stroke: 1.5pt + K, fill: YEL)
  draw.bezier(P(408, 40), P(408, 470), P(316, 90), P(336, 440), stroke: 1.5pt + K, fill: YEL)
  // 内部黑箱须
  draw.line(P(408, 100), P(408, 300), stroke: 3pt + K)
  draw.rect(P(400, 120), P(416, 430), fill: none, stroke: 2pt + K)
  draw.circle(P(408, 270), radius: 5 * u, fill: RD, stroke: none)
})
