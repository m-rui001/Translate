// ex5_4（CeTZ 重绘，乐谱/图表）
// 原图：ex5_4（1241×1616 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 15.62611cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1241
#let H = 1616
#let u = 12/1241
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (24, 33, 42, 50, 59, 124, 133, 142, 159, 225, 234, 242, 251, 260, 326, 334, 343, 352, 360, 426, 435, 443, 452, 461, 585, 594, 602, 611, 619, 694, 702, 711, 720, 786, 795, 804, 812, 820, 895, 904, 912, 921, 987, 996, 1004, 1013, 1022, 1139, 1156, 1165, 1174, 1239, 1248, 1257, 1274, 1340, 1357, 1366, 1375, 1440, 1449, 1458, 1475, 1541, 1550, 1558, 1567, 1576)
#let bars = ((111, 32, 423), (118, 39, 409), (2, 592, 423), (10, 600, 409), (2, 1147, 423), (10, 1154, 409))
#let yel = ((184, 206, 412, 66), (535, 309, 613, 66), (389, 670, 521, 66), (727, 971, 488, 65), (53, 1126, 525, 66), (46, 1527, 165, 66))
#let bl = ((369, 216, 197, 215), (910, 318, 543, 318), (644, 677, 402, 678), (1120, 986, 733, 988), (351, 1123, 60, 1131))
#let notes = (
  (x: 142.6, y: 44.3, rx: 7.5, ry: 5.7, hollow: false),
  (x: 165.2, y: 56.1, rx: 5.5, ry: 3.2, hollow: false),
  (x: 133.2, y: 66.4, rx: 4.5, ry: 5.2, hollow: false),
  (x: 163.6, y: 126.8, rx: 4.0, ry: 4.2, hollow: false),
  (x: 142.1, y: 144.5, rx: 7.5, ry: 6.2, hollow: false),
  (x: 133.2, y: 166.6, rx: 4.5, ry: 4.7, hollow: false),
  (x: 626.2, y: 246.4, rx: 6.5, ry: 5.2, hollow: false),
  (x: 165.2, y: 257.1, rx: 5.5, ry: 3.2, hollow: false),
  (x: 133.2, y: 267.5, rx: 4.5, ry: 5.2, hollow: false),
  (x: 163.6, y: 327.8, rx: 4.0, ry: 4.2, hollow: false),
  (x: 142.4, y: 345.9, rx: 7.0, ry: 5.7, hollow: false),
  (x: 1189.5, y: 351.9, rx: 6.5, ry: 4.7, hollow: false),
  (x: 133.1, y: 368.3, rx: 4.5, ry: 5.2, hollow: false),
  (x: 127.2, y: 434.1, rx: 4.0, ry: 3.7, hollow: false),
  (x: 165.2, y: 458.1, rx: 5.5, ry: 3.2, hollow: false),
  (x: 32.2, y: 603.9, rx: 7.5, ry: 3.7, hollow: false),
  (x: 24.6, y: 626.8, rx: 4.5, ry: 4.7, hollow: false),
  (x: 32.6, y: 704.2, rx: 7.0, ry: 4.2, hollow: false),
  (x: 24.7, y: 727.6, rx: 4.5, ry: 4.7, hollow: false),
  (x: 853.7, y: 794.8, rx: 6.5, ry: 4.7, hollow: false),
  (x: 821.9, y: 799.5, rx: 6.0, ry: 5.2, hollow: false),
  (x: 799.2, y: 803.4, rx: 7.0, ry: 4.2, hollow: false),
  (x: 32.6, y: 804.9, rx: 7.5, ry: 3.7, hollow: false),
  (x: 776.5, y: 807.5, rx: 6.5, ry: 5.2, hollow: false),
  (x: 745.5, y: 811.4, rx: 6.5, ry: 4.2, hollow: false),
  (x: 24.6, y: 827.8, rx: 4.5, ry: 4.7, hollow: false),
  (x: 32.7, y: 905.9, rx: 7.5, ry: 3.7, hollow: false),
  (x: 853.9, y: 908.5, rx: 6.0, ry: 5.2, hollow: false),
  (x: 261.5, y: 912.4, rx: 6.5, ry: 4.2, hollow: false),
  (x: 24.7, y: 928.6, rx: 4.5, ry: 4.7, hollow: false),
  (x: 18.9, y: 995.3, rx: 4.0, ry: 3.2, hollow: false),
  (x: 32.1, y: 1158.2, rx: 8.5, ry: 3.7, hollow: false),
  (x: 1190.5, y: 1177.2, rx: 6.5, ry: 5.2, hollow: false),
  (x: 24.8, y: 1180.9, rx: 4.5, ry: 4.7, hollow: false),
  (x: 33.1, y: 1259.8, rx: 8.5, ry: 6.7, hollow: false),
  (x: 953.7, y: 1260.7, rx: 7.0, ry: 4.7, hollow: false),
  (x: 447.5, y: 1273.9, rx: 6.5, ry: 4.7, hollow: false),
  (x: 508.5, y: 1277.7, rx: 6.5, ry: 4.7, hollow: false),
  (x: 24.6, y: 1281.3, rx: 4.5, ry: 4.7, hollow: false),
  (x: 477.6, y: 1282.5, rx: 6.5, ry: 4.2, hollow: false),
  (x: 846.5, y: 1339.6, rx: 6.5, ry: 4.2, hollow: false),
  (x: 236.4, y: 1352.9, rx: 6.5, ry: 4.7, hollow: false),
  (x: 266.6, y: 1357.0, rx: 6.5, ry: 4.7, hollow: false),
  (x: 33.0, y: 1359.9, rx: 9.0, ry: 5.7, hollow: false),
  (x: 124.7, y: 1361.4, rx: 6.5, ry: 5.2, hollow: false),
  (x: 206.2, y: 1361.4, rx: 6.5, ry: 5.2, hollow: false),
  (x: 288.9, y: 1361.3, rx: 7.0, ry: 5.2, hollow: false),
  (x: 24.7, y: 1382.1, rx: 4.5, ry: 4.7, hollow: false),
  (x: 996.9, y: 1444.6, rx: 6.5, ry: 5.2, hollow: false),
  (x: 1027.1, y: 1449.1, rx: 6.0, ry: 4.7, hollow: false),
  (x: 1057.0, y: 1453.5, rx: 6.0, ry: 5.2, hollow: false),
  (x: 1087.7, y: 1458.0, rx: 6.5, ry: 4.7, hollow: false),
  (x: 33.1, y: 1460.8, rx: 8.5, ry: 6.7, hollow: false),
  (x: 24.6, y: 1482.4, rx: 4.5, ry: 4.2, hollow: false),
  (x: 19.0, y: 1549.0, rx: 4.0, ry: 3.2, hollow: false),
  (x: 139.0, y: 239.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 445.0, y: 809.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 132.0, y: 145.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 281.0, y: 1334.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 506.0, y: 1017.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 239.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1345.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1144.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 892.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 691.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 808.0, y: 806.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 130.0, y: 130.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 734.0, y: 817.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 915.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 139.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 39.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 814.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 986.0, y: 1446.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 788.0, y: 806.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 158.0, y: 439.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 132.0, y: 347.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 131.0, y: 331.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 1168.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 613.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1446.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 296.0, y: 1472.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 278.0, y: 1017.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 172.0, y: 154.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 153.0, y: 156.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 340.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 39.0, y: 891.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 39.0, y: 690.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 505.0, y: 809.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 159.0, y: 239.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 155.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 39.0, y: 1344.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 39.0, y: 1143.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 714.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 285.0, y: 1472.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 274.0, y: 1472.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 171.0, y: 331.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 171.0, y: 130.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 590.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 985.0, y: 1555.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 312.0, y: 1555.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 294.0, y: 901.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 134.0, y: 155.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 131.0, y: 230.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 35.0, y: 1007.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 986.0, y: 1170.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 758.0, y: 1344.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 155.0, y: 355.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 995.0, y: 907.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 533.0, y: 1017.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 172.0, y: 355.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 142.0, y: 249.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 120.0, y: 355.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1362.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1244.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 587.0, y: 891.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 437.0, y: 430.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 296.0, y: 1344.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 295.0, y: 1017.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 171.0, y: 231.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 159.0, y: 137.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 159.0, y: 37.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 155.0, y: 429.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 131.0, y: 246.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 65, y: 43, t: "Superius", size: 7.2),
  (x: 1004, y: 88, t: "cit", size: 7.2),
  (x: 69, y: 142, t: "Medius", size: 8.1),
  (x: 52, y: 245, t: "Contratenor", size: 7.8),
  (x: 360, y: 289, t: "cit", size: 6.6),
  (x: 776, y: 290, t: "ta.", size: 5.1),
  (x: 74, y: 344, t: "Tenor", size: 7.8),
  (x: 393, y: 404, t: "应答", size: 6.9),
  (x: 72, y: 445, t: "Bassus", size: 7.2),
  (x: 743, y: 489, t: "do - lo", size: 7.8),
  (x: 553, y: 490, t: "cit", size: 7.2),
  (x: 626, y: 749, t: "cit", size: 7.8),
  (x: 678, y: 749, t: "in.", size: 7.2),
  (x: 854, y: 750, t: "do - lo", size: 7.5),
  (x: 780, y: 850, t: "ta.", size: 4.5),
  (x: 1116, y: 1051, t: "cit", size: 7.8),
  (x: 154, y: 1604, t: "do - lo", size: 6.3),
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
