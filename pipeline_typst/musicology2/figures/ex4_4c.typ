// ex4_4c（CeTZ 重绘，乐谱/图表）
// 原图：ex4_4c（911×288 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 3.79363cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 911
#let H = 288
#let u = 12/911
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (18, 24, 31, 36, 42, 88, 102, 108, 152, 158, 164, 170, 176, 181, 234, 239, 246, 252, 258)
#let bars = ((54, 0, 245), (883, 0, 246), (887, 0, 245), (48, 32, 64), (341, 33, 211), (523, 33, 212), (687, 33, 212))
#let yel = ()
#let bl = ()
#let notes = (
  (x: 125.2, y: 17.6, rx: 5.0, ry: 4.2, hollow: false),
  (x: 359.1, y: 18.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 541.1, y: 18.3, rx: 5.0, ry: 3.7, hollow: false),
  (x: 72.3, y: 33.0, rx: 7.0, ry: 4.7, hollow: false),
  (x: 587.5, y: 39.0, rx: 4.5, ry: 3.7, hollow: false),
  (x: 703.4, y: 39.2, rx: 5.0, ry: 3.7, hollow: false),
  (x: 86.5, y: 88.7, rx: 4.0, ry: 3.2, hollow: false),
  (x: 125.8, y: 97.2, rx: 5.0, ry: 4.2, hollow: false),
  (x: 358.9, y: 97.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 541.3, y: 97.5, rx: 5.0, ry: 4.2, hollow: false),
  (x: 72.3, y: 99.5, rx: 7.0, ry: 5.2, hollow: false),
  (x: 703.8, y: 97.9, rx: 5.0, ry: 3.7, hollow: false),
  (x: 896.5, y: 104.9, rx: 6.0, ry: 5.2, hollow: false),
  (x: 248.3, y: 142.9, rx: 5.0, ry: 5.2, hollow: false),
  (x: 126.3, y: 149.2, rx: 4.5, ry: 3.7, hollow: false),
  (x: 143.1, y: 152.2, rx: 5.0, ry: 3.7, hollow: false),
  (x: 159.7, y: 155.2, rx: 4.5, ry: 4.2, hollow: false),
  (x: 190.1, y: 155.3, rx: 5.0, ry: 4.2, hollow: false),
  (x: 232.5, y: 155.5, rx: 5.0, ry: 4.2, hollow: false),
  (x: 388.9, y: 155.4, rx: 5.0, ry: 4.2, hollow: false),
  (x: 418.3, y: 155.7, rx: 5.0, ry: 4.2, hollow: false),
  (x: 210.5, y: 158.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 262.9, y: 158.3, rx: 5.0, ry: 3.7, hollow: false),
  (x: 275.3, y: 161.5, rx: 5.0, ry: 4.2, hollow: false),
  (x: 301.0, y: 161.4, rx: 5.0, ry: 4.2, hollow: false),
  (x: 287.9, y: 164.8, rx: 5.0, ry: 3.7, hollow: false),
  (x: 326.5, y: 164.8, rx: 4.5, ry: 4.2, hollow: false),
  (x: 313.4, y: 167.6, rx: 5.0, ry: 4.2, hollow: false),
  (x: 359.4, y: 167.6, rx: 5.0, ry: 4.2, hollow: false),
  (x: 541.5, y: 168.0, rx: 5.0, ry: 4.2, hollow: false),
  (x: 94.8, y: 168.1, rx: 4.0, ry: 3.7, hollow: false),
  (x: 704.4, y: 168.2, rx: 5.0, ry: 4.2, hollow: false),
  (x: 137.3, y: 173.5, rx: 18.5, ry: 5.7, hollow: false),
  (x: 371.9, y: 184.0, rx: 16.5, ry: 9.2, hollow: false),
  (x: 142.8, y: 218.0, rx: 4.5, ry: 4.2, hollow: false),
  (x: 377.5, y: 218.5, rx: 5.0, ry: 4.7, hollow: false),
  (x: 125.2, y: 220.4, rx: 5.5, ry: 3.7, hollow: false),
  (x: 263.2, y: 220.3, rx: 5.0, ry: 3.7, hollow: false),
  (x: 360.4, y: 221.1, rx: 5.5, ry: 3.7, hollow: false),
  (x: 417.9, y: 222.2, rx: 5.0, ry: 5.7, hollow: false),
  (x: 437.5, y: 224.8, rx: 5.0, ry: 4.2, hollow: false),
  (x: 477.4, y: 227.1, rx: 5.5, ry: 3.7, hollow: false),
  (x: 541.4, y: 230.8, rx: 4.5, ry: 4.2, hollow: false),
  (x: 614.2, y: 234.7, rx: 5.0, ry: 5.2, hollow: false),
  (x: 658.6, y: 234.0, rx: 5.0, ry: 3.7, hollow: false),
  (x: 631.1, y: 237.0, rx: 5.0, ry: 3.7, hollow: false),
  (x: 363.5, y: 243.4, rx: 10.5, ry: 5.7, hollow: false),
  (x: 422.4, y: 244.0, rx: 11.0, ry: 5.2, hollow: false),
  (x: 704.6, y: 240.0, rx: 5.5, ry: 3.7, hollow: false),
  (x: 769.8, y: 240.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 130.0, y: 247.1, rx: 11.0, ry: 8.2, hollow: false),
  (x: 753.5, y: 242.5, rx: 5.5, ry: 4.2, hollow: false),
  (x: 642.0, y: 254.8, rx: 15.5, ry: 6.7, hollow: false),
  (x: 897.2, y: 253.2, rx: 6.0, ry: 5.2, hollow: false),
  (x: 757.1, y: 262.1, rx: 10.5, ry: 8.7, hollow: false),
  (x: 61.0, y: 163.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 291.0, y: 191.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 60.0, y: 103.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 315.0, y: 189.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 164.0, y: 176.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 83.0, y: 238.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 63.0, y: 90.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 61.0, y: 31.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 278.0, y: 193.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 61.0, y: 114.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 148.0, y: 169.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 306.0, y: 182.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 277.0, y: 182.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 64.0, y: 244.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 220.0, y: 178.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 268.0, y: 194.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 180.0, y: 175.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 62.0, y: 21.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 748.0, y: 262.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 413.0, y: 247.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 251.0, y: 162.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 60.0, y: 173.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 135.0, y: 216.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 621.0, y: 256.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 266.0, y: 182.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 201.0, y: 178.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 80.0, y: 19.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 61.0, y: 47.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 60.0, y: 153.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 151.0, y: 186.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 131.0, y: 163.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 442.0, y: 248.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 195.0, y: 169.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 763.0, y: 235.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 109.0, y: 114.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 62.0, y: 79.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 733.0, y: 263.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 381.0, y: 244.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 350.0, y: 98.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 134.0, y: 185.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 885.0, y: 96.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 215.0, y: 169.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 95.0, y: 240.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 73.0, y: 166.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 132.0, y: 227.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 131.0, y: 237.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 82.0, y: 154.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 695.0, y: 245.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 350.0, y: 240.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 885.0, y: 170.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 693.0, y: 43.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 589.0, y: 175.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 349.0, y: 169.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 190.0, y: 178.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 175.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 72.0, y: 156.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 592, y: 8, t: "ire C.", size: 4.8),
  (x: 18, y: 58, t: "vons", size: 4.2),
  (x: 147, y: 63, t: "sur la touche", size: 4.8),
  (x: 20, y: 246, t: "velle", size: 5.1),
  (x: 134, y: 270, t: "sempref", size: 6.6),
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
