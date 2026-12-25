// 图 22.4：学科先修关系的另一有向图（含 analysis↔statistics 双向边）
#set page(width: 11cm, height: (11 * 370 / 331) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 331
#let H = 370
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let oval(x, y, w, h, body, size: 9pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), radius: (h / 2) * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  oval(58, 130, 92, 32, [力学], size: 9pt)
  oval(250, 24, 88, 30, [分析], size: 9pt)
  oval(292, 136, 82, 30, [统计学], size: 9pt)
  oval(170, 248, 78, 30, [代数], size: 9pt)
  oval(108, 348, 78, 30, [向量], size: 9pt)
  darr(P(72, 146), P(150, 234))
  darr(P(78, 146), P(98, 333))
  darr(P(238, 40), P(180, 233))
  darr(P(212, 108), P(282, 62))
  darr(P(250, 39), P(290, 121))
  darr(P(284, 151), P(200, 234))
  darr(P(158, 261), P(116, 333))
})
