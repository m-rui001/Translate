// 图 18.6：吸烟、焦油、石棉与癌症的因果图
#set page(width: 11cm, height: (11 * 364 / 557) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 557
#let H = 364
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let boxl(x, y, w, h, body, size: 9pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  boxl(258, 22, 108, 34, [吸烟], size: 10pt)
  boxl(80, 138, 118, 32, [黄牙], size: 9.5pt)
  boxl(288, 138, 118, 32, [肺中焦油], size: 9.5pt)
  boxl(476, 138, 106, 32, [石棉], size: 9.5pt)
  boxl(408, 318, 108, 32, [癌症], size: 10pt)
  arr(220, 38, 108, 120)
  arr(298, 38, 288, 120)
  arr(304, 154, 392, 300)
  arr(462, 154, 422, 300)
})
