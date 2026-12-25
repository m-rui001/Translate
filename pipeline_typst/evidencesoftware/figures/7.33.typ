// =====================================================================
// 图 7.33 —— 给定提示词下被试产生相同词的概率
// 原图：figures/7.33.png（755×715 px）
// 横轴：受试者（百分比，2–12）；纵轴（对数）：相同词（概率 0.004–20）。
// 棕褐色“+”为数据点（由原图量取）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 755
#set page(width: W*1cm, height: 715 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#CD6F53")
#let d-pts = ((220,38), (270,113), (321,156), (371,187), (421,222), (471,250), (175,302), (521,370), (571,536), (622,572), (672,600))

#context canvas({
  draw.rect(P(0, 0), P(755, 715), fill: white, stroke: none)
  draw.line(P(171, 15), P(171, 622), stroke: 1.1pt + K)
  draw.line(P(171, 622), P(735, 622), stroke: 1.1pt + K)
  for (x, t) in ((220, "2"), (321, "4"), (421, "6"), (521, "8"), (621.5, "10"), (721, "12")) {
    draw.line(P(x, 622), P(x, 629), stroke: 1pt + K)
    draw.content(P(x, 656), [#t], anchor: "center")
  }
  for (y, t) in ((88, "10.000"), (132, "5.000"), (235.5, "1.000"), (280, "0.500"), (383.5, "0.100"), (428, "0.050"), (531, "0.010"), (576, "0.005")) {
    draw.line(P(164, y), P(171, y), stroke: 1pt + K)
    draw.content(P(158, y), [#t], anchor: "east")
  }
  draw.content(P(440, 687), [受试者（百分比）], anchor: "center")
  draw.content(P(42, 320), text(rotate(-90deg, reflow: true)[相同词（概率）]), anchor: "center")
  for (x, y) in d-pts {
    draw.line(P(x - 8, y), P(x + 8, y), stroke: 1.3pt + BR)
    draw.line(P(x, y - 8), P(x, y + 8), stroke: 1.3pt + BR)
  }
})
