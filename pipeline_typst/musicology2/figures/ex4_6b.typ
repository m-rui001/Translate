// ex4_6b（CeTZ 重绘，乐谱/图表）
// 原图：ex4_6b（1281×146 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 1.36768cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1281
#let H = 146
#let u = 12/1281
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (24, 33, 41, 50, 57, 100)
#let bars = ((975, 39, 49), (1268, 38, 108), (424, 41, 49), (726, 40, 49), (93, 42, 104), (97, 42, 104))
#let yel = ()
#let bl = ()
#let notes = (
  (x: 118.9, y: 17.1, rx: 5.0, ry: 5.2, hollow: false),
  (x: 1169.2, y: 25.9, rx: 4.0, ry: 4.2, hollow: false),
  (x: 1216.3, y: 36.7, rx: 5.5, ry: 6.2, hollow: false),
  (x: 291.1, y: 42.4, rx: 7.0, ry: 5.2, hollow: false),
  (x: 270.8, y: 46.4, rx: 7.0, ry: 5.2, hollow: false),
  (x: 314.0, y: 46.2, rx: 6.5, ry: 5.7, hollow: false),
  (x: 830.0, y: 49.9, rx: 11.5, ry: 7.2, hollow: false),
  (x: 994.1, y: 47.3, rx: 4.5, ry: 3.7, hollow: false),
  (x: 1163.1, y: 47.9, rx: 7.0, ry: 4.7, hollow: false),
  (x: 165.7, y: 50.2, rx: 6.5, ry: 5.2, hollow: false),
  (x: 250.1, y: 50.4, rx: 6.5, ry: 5.2, hollow: false),
  (x: 340.6, y: 50.1, rx: 7.0, ry: 5.7, hollow: false),
  (x: 997.0, y: 52.5, rx: 5.5, ry: 5.7, hollow: false),
  (x: 383.5, y: 57.6, rx: 8.5, ry: 5.2, hollow: false),
  (x: 446.2, y: 57.3, rx: 7.0, ry: 5.2, hollow: false),
  (x: 972.9, y: 57.8, rx: 7.5, ry: 5.2, hollow: false),
  (x: 405.2, y: 61.1, rx: 6.5, ry: 5.7, hollow: false),
  (x: 466.6, y: 60.9, rx: 6.0, ry: 5.7, hollow: false),
  (x: 745.3, y: 60.2, rx: 5.5, ry: 5.2, hollow: false),
  (x: 857.0, y: 57.9, rx: 8.0, ry: 3.2, hollow: false),
  (x: 488.2, y: 67.2, rx: 7.0, ry: 5.7, hollow: false),
  (x: 539.5, y: 66.2, rx: 7.5, ry: 5.2, hollow: false),
  (x: 575.5, y: 65.4, rx: 8.0, ry: 5.2, hollow: false),
  (x: 977.9, y: 76.8, rx: 16.5, ry: 4.7, hollow: false),
  (x: 245.2, y: 77.3, rx: 9.0, ry: 3.7, hollow: false),
  (x: 1199.7, y: 99.1, rx: 8.5, ry: 5.7, hollow: false),
  (x: 1254.4, y: 99.0, rx: 11.5, ry: 5.7, hollow: false),
  (x: 864.5, y: 100.7, rx: 7.5, ry: 5.2, hollow: false),
  (x: 1164.6, y: 99.6, rx: 7.5, ry: 5.2, hollow: false),
  (x: 1181.0, y: 99.5, rx: 6.5, ry: 5.2, hollow: false),
  (x: 1217.6, y: 99.8, rx: 7.0, ry: 5.2, hollow: false),
  (x: 1235.3, y: 99.7, rx: 7.5, ry: 5.2, hollow: false),
  (x: 307.4, y: 102.7, rx: 7.5, ry: 5.2, hollow: false),
  (x: 323.5, y: 102.9, rx: 6.5, ry: 5.7, hollow: false),
  (x: 341.5, y: 102.7, rx: 7.5, ry: 5.2, hollow: false),
  (x: 383.6, y: 102.6, rx: 7.0, ry: 5.2, hollow: false),
  (x: 514.3, y: 102.3, rx: 16.5, ry: 5.7, hollow: false),
  (x: 611.3, y: 101.8, rx: 8.0, ry: 5.7, hollow: false),
  (x: 638.9, y: 101.8, rx: 17.5, ry: 5.7, hollow: false),
  (x: 664.7, y: 101.7, rx: 7.5, ry: 5.2, hollow: false),
  (x: 680.7, y: 101.4, rx: 9.5, ry: 5.2, hollow: false),
  (x: 698.1, y: 101.5, rx: 7.5, ry: 5.2, hollow: false),
  (x: 165.4, y: 103.5, rx: 7.0, ry: 5.2, hollow: false),
  (x: 200.7, y: 103.2, rx: 8.0, ry: 4.7, hollow: false),
  (x: 219.4, y: 103.5, rx: 9.5, ry: 5.2, hollow: false),
  (x: 925.6, y: 126.4, rx: 17.5, ry: 3.2, hollow: false),
  (x: 115.0, y: 53.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 118.0, y: 40.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 101.0, y: 41.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 643.0, y: 36.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 477.0, y: 37.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 573.0, y: 44.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 359.0, y: 36.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 287.0, y: 29.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 376.0, y: 37.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 595.0, y: 31.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 310.0, y: 29.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 101.0, y: 53.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 597.0, y: 45.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 461.0, y: 44.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 106.0, y: 32.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 552.0, y: 44.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 154.0, y: 56.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 281.0, y: 45.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1211.0, y: 122.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 677.0, y: 35.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 415.0, y: 39.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 99.0, y: 109.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 677.0, y: 46.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 261.0, y: 48.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1023.0, y: 123.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 773.0, y: 124.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 675.0, y: 124.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 659.0, y: 36.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 584.0, y: 31.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 482.0, y: 126.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 193.0, y: 126.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1197.0, y: 122.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 857.0, y: 124.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 663.0, y: 125.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 397.0, y: 39.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 375.0, y: 56.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1104.0, y: 123.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 885.0, y: 117.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 569.0, y: 125.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 350.0, y: 53.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 299.0, y: 29.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 296.0, y: 120.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 266.0, y: 31.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1172.0, y: 44.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1169.0, y: 115.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1140.0, y: 61.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 608.0, y: 37.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 571.0, y: 31.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 447.0, y: 32.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 359.0, y: 47.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 285.0, y: 126.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 277.0, y: 30.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 30, y: 36, t: "1° Fl.", size: 5.4),
  (x: 32, y: 114, t: "Tamb.", size: 5.4),
  (x: 55, y: 82, t: "pp", size: 5.6),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 黄色高亮底块
  for (x, y, w, h) in yel { draw.rect(P(x, y), P(x + w, y + h), fill: rgb(255, 249, 180), stroke: none) }
  // 谱线
  for y in staffs { draw.line(P(0, y), P(W, y), stroke: 0.45pt + ink) }
  // 小节线
  for (x, y, h) in bars { draw.line(P(x, y), P(x, y + h), stroke: 0.7pt + ink) }
  // 蓝色分析线
  for (x0, y0, x1, y1) in bl { draw.line(P(x0, y0), P(x1, y1), stroke: 1.2pt + rgb(30, 80, 190), mark: (end: "stealth", fill: rgb(30, 80, 190), scale: 0.5)) }
  // 符头
  for n in notes {
    if n.hollow { draw.circle(P(n.x, n.y), radius: (n.rx * u, n.ry * u), fill: white, stroke: 0.8pt + ink) }
    else { draw.circle(P(n.x, n.y), radius: (n.rx * u, n.ry * u), fill: ink, stroke: none) }
  }
  // 文字与批注
  for l in labels { draw.content(P(l.x, l.y), anchor: "center", text(size: l.size * 1pt, fill: ink, l.t)) }
})
