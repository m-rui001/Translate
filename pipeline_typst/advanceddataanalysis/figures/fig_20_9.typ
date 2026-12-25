// 图 20.9：Irene 与 Joey 的潜在特质、肥胖与朋友关系图（含 ??? 边）
#set page(width: 11cm, height: (11 * 684 / 1001) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 1001
#let H = 684
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  dcirc(P(195, 120), 110 * u, [Irene 的潜在特征], size: 11pt)
  dcirc(P(745, 120), 110 * u, [Joey 的潜在特征], size: 11pt)
  dbox(P(175, 360), 95 * u, 53 * u, [Irene 去年肥胖吗？], size: 10pt)
  dbox(P(461, 352), 132 * u, 40 * u, [Joey 是 Irene 的朋友吗？], size: 10pt)
  dbox(P(745, 352), 92 * u, 53 * u, [Joey 去年肥胖吗？], size: 10pt)
  dbox(P(318, 585), 90 * u, 60 * u, [Irene 今年肥胖吗？], size: 10pt)
  dbox(P(852, 585), 90 * u, 60 * u, [Joey 今年肥胖吗？], size: 10pt)
  darr(P(180, 226), P(175, 305))
  darr(P(247, 210), P(392, 314))
  dcurve(P(88, 160), P(240, 585), bend: -0.20)
  darr(P(190, 416), P(285, 525))
  darr(P(703, 210), P(510, 324))
  darr(P(745, 226), P(745, 305))
  dcurve(P(853, 160), P(870, 525), bend: 0.18)
  darr(P(750, 410), P(830, 525))
  darr(P(420, 393), P(330, 525))
  darr(P(640, 393), P(385, 560))
  draw.content(P(556, 448), text(size: 9pt)[???], anchor: "center")
})
