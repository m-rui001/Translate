// ex4_4a（CeTZ 重绘，乐谱/图表）
// 原图：ex4_4a（885×318 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 4.31186cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 885
#let H = 318
#let u = 12/885
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (40, 46, 53, 59, 66, 104, 123, 129, 177, 183, 190, 196, 202, 256, 262, 268, 274, 279)
#let bars = ((132, 0, 267), (137, 0, 244), (861, 0, 71), (864, 0, 60), (128, 55, 61), (332, 55, 212), (462, 56, 211), (581, 56, 211), (728, 56, 211), (732, 56, 97), (865, 96, 172), (862, 102, 166), (732, 203, 64))
#let yel = ()
#let bl = ()
#let notes = (
  (x: 309.1, y: 23.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 837.4, y: 32.8, rx: 5.0, ry: 4.2, hollow: false),
  (x: 167.9, y: 44.2, rx: 8.0, ry: 4.2, hollow: false),
  (x: 151.9, y: 55.2, rx: 7.5, ry: 4.7, hollow: false),
  (x: 192.0, y: 59.8, rx: 5.5, ry: 5.2, hollow: false),
  (x: 873.0, y: 60.0, rx: 5.0, ry: 3.7, hollow: false),
  (x: 516.8, y: 180.4, rx: 5.0, ry: 4.2, hollow: false),
  (x: 596.9, y: 180.5, rx: 5.0, ry: 4.2, hollow: false),
  (x: 477.2, y: 186.8, rx: 4.5, ry: 4.2, hollow: false),
  (x: 191.8, y: 195.3, rx: 5.5, ry: 5.2, hollow: false),
  (x: 267.2, y: 252.1, rx: 5.0, ry: 4.7, hollow: false),
  (x: 241.5, y: 252.3, rx: 4.5, ry: 3.7, hollow: false),
  (x: 298.6, y: 252.6, rx: 5.0, ry: 4.7, hollow: false),
  (x: 349.2, y: 253.0, rx: 5.0, ry: 4.2, hollow: false),
  (x: 363.9, y: 252.8, rx: 4.5, ry: 4.2, hollow: false),
  (x: 393.7, y: 253.0, rx: 4.5, ry: 4.2, hollow: false),
  (x: 488.7, y: 254.1, rx: 8.0, ry: 5.7, hollow: false),
  (x: 648.7, y: 256.4, rx: 8.5, ry: 9.2, hollow: false),
  (x: 229.5, y: 255.5, rx: 4.5, ry: 3.2, hollow: false),
  (x: 378.5, y: 255.8, rx: 4.5, ry: 3.7, hollow: false),
  (x: 699.6, y: 262.6, rx: 16.5, ry: 8.2, hollow: false),
  (x: 410.0, y: 265.5, rx: 6.5, ry: 7.2, hollow: false),
  (x: 413.5, y: 271.1, rx: 6.0, ry: 4.7, hollow: false),
  (x: 231.4, y: 274.6, rx: 7.5, ry: 3.2, hollow: false),
  (x: 361.7, y: 276.7, rx: 16.0, ry: 5.7, hollow: false),
  (x: 741.1, y: 275.4, rx: 5.0, ry: 4.7, hollow: false),
  (x: 491.2, y: 277.0, rx: 5.0, ry: 3.7, hollow: false),
  (x: 518.2, y: 277.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 561.6, y: 277.1, rx: 4.5, ry: 3.7, hollow: false),
  (x: 598.1, y: 277.2, rx: 5.0, ry: 4.2, hollow: false),
  (x: 653.7, y: 276.9, rx: 5.0, ry: 3.7, hollow: false),
  (x: 828.0, y: 277.3, rx: 5.0, ry: 4.2, hollow: false),
  (x: 430.3, y: 279.9, rx: 5.0, ry: 3.7, hollow: false),
  (x: 478.6, y: 280.0, rx: 4.5, ry: 3.7, hollow: false),
  (x: 640.5, y: 280.4, rx: 4.5, ry: 3.7, hollow: false),
  (x: 682.4, y: 280.1, rx: 5.0, ry: 3.7, hollow: false),
  (x: 816.6, y: 280.6, rx: 4.5, ry: 3.7, hollow: false),
  (x: 696.6, y: 283.3, rx: 4.5, ry: 4.2, hollow: false),
  (x: 766.3, y: 283.0, rx: 4.5, ry: 3.7, hollow: false),
  (x: 711.6, y: 287.0, rx: 5.5, ry: 3.7, hollow: false),
  (x: 798.6, y: 287.6, rx: 4.5, ry: 3.7, hollow: false),
  (x: 787.6, y: 290.3, rx: 4.5, ry: 4.2, hollow: false),
  (x: 792.0, y: 264.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 141.0, y: 188.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 139.0, y: 52.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 780.0, y: 261.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 140.0, y: 118.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 735.0, y: 56.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 736.0, y: 120.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 161.0, y: 262.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 160.0, y: 42.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 142.0, y: 269.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 736.0, y: 192.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 150.0, y: 124.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 142.0, y: 108.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 222.0, y: 22.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 143.0, y: 42.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 236.0, y: 22.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 158.0, y: 112.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 735.0, y: 110.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 735.0, y: 182.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 144.0, y: 70.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 141.0, y: 134.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 181.0, y: 188.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 245.0, y: 276.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 142.0, y: 257.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 589.0, y: 179.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 194.0, y: 21.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 161.0, y: 178.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 734.0, y: 46.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 372.0, y: 251.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 341.0, y: 275.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 735.0, y: 261.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 574.0, y: 264.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 224.0, y: 278.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 185.0, y: 270.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 419.0, y: 285.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 185.0, y: 49.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 159.0, y: 102.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 272.0, y: 275.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 181.0, y: 118.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 156.0, y: 188.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 723.0, y: 272.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 510.0, y: 207.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 470.0, y: 191.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 258.0, y: 22.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 134.0, y: 61.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 268, y: 20, t: "Larghetto.J-72", size: 7.8),
  (x: 232, y: 76, t: "Sourdine", size: 4.8),
  (x: 40, y: 80, t: "VIOLONS", size: 4.2),
  (x: 231, y: 140, t: "Sourdine", size: 5.1),
  (x: 528, y: 160, t: "surlatouche", size: 4.5),
  (x: 39, y: 190, t: "ALTO", size: 4.8),
  (x: 234, y: 210, t: "Sourdine", size: 4.5),
  (x: 248, y: 232, t: "sur la2e C.", size: 4.8),
  (x: 54, y: 270, t: "VIOLONCELLE", size: 4.0),
  (x: 292, y: 304, t: "ribnvtomolto(sin'al'segro arco)", size: 5.7),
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
