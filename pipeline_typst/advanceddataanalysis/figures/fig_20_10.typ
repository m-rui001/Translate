// 图 20.10：阶层 作为共同原因，经 吸烟、工作、牙科护理 影响癌症与黄牙
#set page(width: 11cm, height: (11 * 682 / 526) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 526
#let H = 682
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let oval(x, y, w, h, body, size: 9.5pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), radius: (h / 2) * u, fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#let boxl(x, y, w, h, body, size: 9.5pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  oval(285, 30, 72, 32, [阶层])
  boxl(100, 182, 104, 30, [吸烟])
  boxl(285, 182, 50, 30, [工作])
  boxl(48, 340, 110, 30, [肺中焦油])
  boxl(212, 340, 82, 30, [石棉])
  boxl(445, 340, 108, 30, [牙科护理])
  boxl(160, 500, 128, 30, [细胞损伤])
  boxl(455, 500, 118, 30, [黄牙])
  boxl(160, 660, 90, 30, [癌症])
  darr(P(262, 50), P(120, 166))
  darr(P(285, 65), P(285, 166))
  darr(P(315, 50), P(430, 324))
  darr(P(105, 198), P(52, 324))
  darr(P(280, 198), P(218, 324))
  darr(P(310, 195), P(420, 326))
  darr(P(52, 356), P(140, 484))
  darr(P(212, 356), P(168, 484))
  darr(P(445, 356), P(455, 484))
  darr(P(160, 516), P(160, 644))
})
