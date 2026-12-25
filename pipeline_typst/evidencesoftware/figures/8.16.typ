// =====================================================================
// 图 8.16 —— 某些测量量的对数直方图
// 原图：figures/8.16.png（769×724 px）
// 横轴：log(数量)（0–3）；纵轴：计数（0–3000）。
// 棕褐色柱为直方图（由原图柱顶量取）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 769
#set page(width: W*1cm, height: 724 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#CD6F53")
#let bars = ((164,196,80), (201,233,369), (238,270,473), (275,307,410), (312,344,493), (349,381,535), (386,418,537), (423,455,561), (460,492,570), (497,529,580), (534,566,587))

#context canvas({
  draw.rect(P(0, 0), P(769, 724), fill: white, stroke: none)
  draw.line(P(162, 15), P(162, 604), stroke: 1.1pt + K)
  draw.line(P(162, 604), P(745, 604), stroke: 1.1pt + K)
  for (i, t) in ("0.0", "0.5", "1.0", "1.5", "2.0", "2.5", "3.0").enumerate() {
    let x = 172 + i * 92
    draw.line(P(x, 604), P(x, 611), stroke: 1pt + K)
    draw.content(P(x, 638), [#t], anchor: "center")
  }
  for (y, t) in ((604, "0"), (431, "1000"), (258, "2000"), (85, "3000")) {
    draw.line(P(155, y), P(162, y), stroke: 1pt + K)
    draw.content(P(149, y), [#t], anchor: "east")
  }
  draw.content(P(440, 678), [log(数量)], anchor: "center")
  draw.content(P(50, 310), text(rotate(-90deg, reflow: true)[计数]), anchor: "center")
  for (x0, x1, y) in bars {
    draw.rect(P(x0, y), P(x1, 604), fill: BR, stroke: 0.8pt + K)
  }
})
