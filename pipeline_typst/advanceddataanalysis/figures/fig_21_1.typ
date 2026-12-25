// 图 21.1：阶层 经 吸烟、工作、牙科护理 影响癌症与黄牙的因果图（含 tar→细胞损伤 的正向边）
#set page(width: 11cm, height: (11 * 855 / 603) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 603
#let H = 855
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
#let sign(x, y, s) = draw.content(P(x, y), text(size: 10pt, fill: ink, s), anchor: "center")
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  oval(310, 32, 96, 36, [阶层])
  boxl(112, 208, 118, 36, [吸烟])
  boxl(310, 208, 60, 36, [工作])
  boxl(54, 388, 112, 38, [肺中焦油])
  boxl(232, 388, 114, 38, [石棉])
  boxl(492, 388, 132, 38, [牙科护理])
  boxl(176, 572, 150, 38, [细胞损伤])
  boxl(492, 572, 136, 38, [黄牙])
  boxl(176, 752, 96, 38, [癌症])
  // 箭头与 + 号
  darr(P(288, 50), P(135, 190)); sign(190, 105, [+])
  darr(P(310, 50), P(310, 190)); sign(330, 130, [+])
  darr(P(342, 50), P(465, 369)); sign(430, 178, [+])
  darr(P(118, 226), P(62, 369)); sign(72, 292, [+])
  darr(P(305, 226), P(242, 369)); sign(258, 292, [+])
  darr(P(340, 222), P(465, 370)); sign(415, 292, [+])
  darr(P(66, 407), P(155, 553)); sign(92, 485, [+])
  darr(P(240, 407), P(190, 553)); sign(228, 485, [+])
  darr(P(492, 407), P(492, 553)); sign(512, 485, [+])
  darr(P(176, 591), P(176, 733)); sign(196, 665, [+])
})
