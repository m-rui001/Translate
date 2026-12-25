// 图 14.7　各数据集被引用的召回率（黑柱，左轴）与出现次数（灰柱，右轴）
// 横轴 13 个数据集；左轴 Recall 0–1，右轴 Occurences 0–15。
#set page(width: 15cm, height: 15cm * 760 / 1223, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1223
#let H = 760
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 95
  let x1 = 1150
  let y0 = 95
  let y1 = 680
  let Y(v) = y1 - v / 1.05 * (y1 - y0)
  let YR(v) = y1 - v / 16.0 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.2pt + luma(15))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.2pt + luma(15))
  let yl = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    let v = k * 0.2
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(size: 8.0pt, fill: luma(20))[#(yl.at(k))])
  }
  for k in range(0, 8) {
    let v = k * 2
    draw.content(P(x1 + 14, YR(v)), anchor: "west", text(size: 8.0pt, fill: luma(20))[#v])
  }
  draw.content(P(32, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(15))[Recall]))
  draw.content(P(x1 + 55, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(15))[Occurences]))
  // 图例
  draw.rect(P(390, 45), P(440, 65), fill: luma(35), stroke: none)
  draw.content(P(448, 55), anchor: "west", text(size: 8.4pt, fill: luma(15))[Recall])
  draw.rect(P(540, 45), P(590, 65), fill: luma(120), stroke: none)
  draw.content(P(598, 55), anchor: "west", text(size: 8.4pt, fill: luma(15))[Occurences])

  let names = ([AWM], [CSDB], [OECD], [BIS], [Eurostat], [WDM], [German credit \ register (MiMiK)], [Data of \ Bundesbank], [Bloomberg], [SHS], [IMF], [SDW], [Eikon])
  let recall = (0.75, 1.0, 0.75, 0.80, 0.60, 1.0, 1.0, 0.57, 0.88, 1.0, 0.90, 0.92, 0.87)
  let occ = (4.3, 5.6, 4.6, 5.4, 7.0, 6.2, 7.8, 11.5, 10.0, 12.0, 13.5, 13.8, 15.5)
  for k in range(13) {
    let cx = x0 + 40 + k * 80
    draw.rect(P(cx - 26, Y(recall.at(k))), P(cx - 4, y1), fill: luma(35), stroke: none)
    draw.rect(P(cx + 4, YR(occ.at(k))), P(cx + 26, y1), fill: luma(120), stroke: none)
    draw.content(P(cx, y1 + 10), anchor: "north", text(size: 5.2pt, fill: luma(15), names.at(k)))
  }
})
