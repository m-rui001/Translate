// ex4_6a（CeTZ 重绘，乐谱/图表）
// 原图：ex4_6a（1281×199 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 1.86417cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1281
#let H = 199
#let u = 12/1281
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (45, 55, 65, 75, 85, 140)
#let bars = ((78, 57, 142), (402, 61, 65), (693, 62, 67), (957, 65, 66), (1269, 69, 130))
#let yel = ()
#let bl = ()
#let notes = (
  (x: 214.6, y: 43.2, rx: 12.0, ry: 3.2, hollow: false),
  (x: 578.7, y: 47.5, rx: 15.5, ry: 3.2, hollow: false),
  (x: 146.6, y: 55.6, rx: 7.0, ry: 5.7, hollow: false),
  (x: 231.1, y: 57.4, rx: 18.5, ry: 5.2, hollow: false),
  (x: 296.6, y: 57.1, rx: 6.5, ry: 5.7, hollow: false),
  (x: 425.0, y: 58.7, rx: 8.0, ry: 5.2, hollow: false),
  (x: 461.7, y: 58.7, rx: 6.5, ry: 5.7, hollow: false),
  (x: 272.5, y: 61.2, rx: 7.0, ry: 7.7, hollow: false),
  (x: 513.6, y: 60.2, rx: 13.5, ry: 5.7, hollow: false),
  (x: 669.6, y: 60.9, rx: 7.5, ry: 6.2, hollow: false),
  (x: 647.6, y: 64.7, rx: 6.5, ry: 5.2, hollow: false),
  (x: 485.8, y: 67.2, rx: 8.5, ry: 5.7, hollow: false),
  (x: 712.9, y: 69.2, rx: 7.0, ry: 5.7, hollow: false),
  (x: 982.7, y: 73.1, rx: 18.5, ry: 7.7, hollow: false),
  (x: 1114.7, y: 69.1, rx: 16.5, ry: 3.2, hollow: false),
  (x: 1142.4, y: 73.1, rx: 8.0, ry: 5.7, hollow: false),
  (x: 735.1, y: 73.1, rx: 7.0, ry: 5.2, hollow: false),
  (x: 1118.7, y: 76.9, rx: 7.0, ry: 5.7, hollow: false),
  (x: 1168.0, y: 76.8, rx: 7.0, ry: 5.7, hollow: false),
  (x: 1073.9, y: 83.6, rx: 7.5, ry: 7.7, hollow: false),
  (x: 1094.9, y: 80.5, rx: 8.0, ry: 6.2, hollow: false),
  (x: 755.0, y: 81.4, rx: 6.5, ry: 5.2, hollow: false),
  (x: 96.1, y: 84.9, rx: 5.5, ry: 5.2, hollow: false),
  (x: 834.2, y: 83.8, rx: 8.0, ry: 3.2, hollow: false),
  (x: 1045.8, y: 87.7, rx: 6.5, ry: 5.7, hollow: false),
  (x: 3.8, y: 130.6, rx: 5.5, ry: 6.2, hollow: false),
  (x: 210.1, y: 136.7, rx: 18.0, ry: 6.2, hollow: false),
  (x: 324.5, y: 137.1, rx: 6.5, ry: 4.7, hollow: false),
  (x: 461.6, y: 139.1, rx: 6.5, ry: 5.7, hollow: false),
  (x: 1118.1, y: 143.7, rx: 7.0, ry: 5.2, hollow: false),
  (x: 1136.0, y: 144.3, rx: 7.0, ry: 5.7, hollow: false),
  (x: 1152.3, y: 144.3, rx: 7.0, ry: 5.7, hollow: false),
  (x: 1167.5, y: 144.6, rx: 6.5, ry: 5.2, hollow: false),
  (x: 1186.1, y: 143.8, rx: 7.5, ry: 5.7, hollow: false),
  (x: 1202.4, y: 143.9, rx: 8.5, ry: 5.7, hollow: false),
  (x: 1219.2, y: 144.1, rx: 7.5, ry: 5.7, hollow: false),
  (x: 1235.8, y: 144.6, rx: 7.5, ry: 5.2, hollow: false),
  (x: 1254.3, y: 144.5, rx: 7.5, ry: 5.7, hollow: false),
  (x: 906.1, y: 170.5, rx: 18.0, ry: 3.7, hollow: false),
  (x: 761.0, y: 167.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 99.0, y: 69.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 776.0, y: 166.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 86.0, y: 70.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 85.0, y: 57.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 331.0, y: 75.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 451.0, y: 84.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1041.0, y: 71.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 724.0, y: 52.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 372.0, y: 83.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 102.0, y: 56.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 82.0, y: 140.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 991.0, y: 63.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 980.0, y: 55.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 948.0, y: 81.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 768.0, y: 61.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 641.0, y: 86.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1084.0, y: 81.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1013.0, y: 64.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 652.0, y: 78.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1139.0, y: 55.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1091.0, y: 64.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 605.0, y: 85.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 430.0, y: 83.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 333.0, y: 57.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 393.0, y: 66.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1131.0, y: 73.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 702.0, y: 69.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 373.0, y: 65.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 89.0, y: 46.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 278.0, y: 74.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 83.0, y: 130.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 988.0, y: 80.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 357.0, y: 59.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 266.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1012.0, y: 80.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 659.0, y: 62.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1108.0, y: 64.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 972.0, y: 73.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 310.0, y: 57.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1212.0, y: 170.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1129.0, y: 56.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 834.0, y: 167.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 351.0, y: 75.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 87.0, y: 80.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 996.0, y: 73.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 750.0, y: 61.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 737.0, y: 54.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 674.0, y: 68.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 499.0, y: 67.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 111.0, y: 70.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1201.0, y: 170.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1111.0, y: 170.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1002.0, y: 64.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 684.0, y: 61.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 642.0, y: 167.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 631.0, y: 167.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 411.0, y: 66.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 319.0, y: 51.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 301.0, y: 64.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 266.0, y: 162.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1026.0, y: 148.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1024.0, y: 66.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 778.0, y: 60.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 748.0, y: 167.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 362.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 286.0, y: 58.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 178.0, y: 161.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 168.0, y: 47.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1076.0, y: 57.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1015.0, y: 168.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 794.0, y: 78.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 786.0, y: 52.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 543.0, y: 164.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 179.0, y: 38.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1052.0, y: 63.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 455.0, y: 164.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 440.0, y: 84.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 239.0, y: 63.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 68, y: 28, t: "1° Solo", size: 6.8),
  (x: 20, y: 62, t: "Fl.", size: 5.4),
  (x: 55, y: 78, t: "pp", size: 5.6),
  (x: 24, y: 134, t: "Tamb.", size: 5.4),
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
