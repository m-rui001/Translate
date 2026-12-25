// 图 22.3：由数据学习得到的有向图（学科先修关系），底部为 R 代码
#set page(width: 11cm, height: (11 * 511 / 873) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 873
#let H = 511
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let oval(x, y, w, h, body, size: 9pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), radius: (h / 2) * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  oval(360, 80, 122, 36, [力学], size: 9.5pt)
  oval(350, 185, 92, 30, [向量], size: 9.5pt)
  oval(560, 185, 104, 30, [统计学], size: 9.5pt)
  oval(470, 290, 90, 30, [代数], size: 9.5pt)
  oval(450, 395, 98, 30, [分析], size: 9.5pt)
  // mechanics 与 vectors 双向边
  dcurve(P(336, 96), P(338, 170), bend: -0.10)
  dcurve(P(365, 170), P(380, 97), bend: -0.10)
  darr(P(368, 203), P(450, 276))
  darr(P(548, 203), P(492, 276))
  darr(P(470, 306), P(455, 380))
  draw.content(P(30, 485), box(width: 830 * u * 1cm, text(font: "Consolas", size: 8.5pt)[Rgraphviz::layoutGraph(amat)]), anchor: "north-west")
})
