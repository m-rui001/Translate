// 图 4.18：大图整体与其中一条边 uv 的示意（n-1 个顶点、m 条边）
#set page(width: 12cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 400.0
#let PH = 267.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 表示剩余图的大圆
  draw.circle(P(155, 140), radius: 105 * u, stroke: 1.2pt, fill: white)
  draw.content(P(155, 135), anchor: "center", text(size: 12pt)[
    $n-1$ vertices \
    $m$ edges
  ])

  // 边上的顶点 u 与外部顶点 v
  draw.circle(P(260, 135), radius: 8 * u, fill: black)
  draw.circle(P(330, 135), radius: 8 * u, fill: black)
  draw.line(P(268, 135), P(322, 135), stroke: 1.2pt)
  draw.content(P(258, 95), anchor: "center", text(size: 14pt)[$u$])
  draw.content(P(332, 95), anchor: "center", text(size: 14pt)[$v$])
})
