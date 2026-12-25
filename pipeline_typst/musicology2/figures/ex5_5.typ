// ex5_5（CeTZ 重绘，乐谱/图表）
// 原图：ex5_5（1241×1617 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 15.63578cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1241
#let H = 1617
#let u = 12/1241
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (32, 40, 49, 58, 66, 132, 141, 149, 158, 166, 232, 241, 258, 266, 332, 341, 367, 432, 441, 450, 467, 583, 592, 600, 609, 692, 700, 709, 718, 792, 801, 810, 818, 884, 892, 901, 910, 918, 984, 992, 1001, 1010, 1141, 1150, 1158, 1167, 1175, 1241, 1250, 1258, 1267, 1276, 1341, 1350, 1367, 1376, 1442, 1450, 1467, 1476, 1542, 1550, 1559, 1567, 1576)
#let bars = ((2, 40, 421), (10, 47, 407), (2, 591, 421), (10, 598, 407), (2, 1149, 421), (10, 1156, 407))
#let yel = ((1017, 7, 195, 74), (236, 119, 411, 65), (47, 555, 315, 75), (898, 563, 313, 65), (349, 657, 456, 73), (48, 1127, 158, 66), (596, 1219, 438, 73), (108, 1530, 481, 65))
#let bl = ((501, 127, 249, 128), (390, 1521, 114, 1540))
#let notes = (
  (x: 73.5, y: 48.5, rx: 6.5, ry: 4.7, hollow: false),
  (x: 32.7, y: 50.9, rx: 7.5, ry: 3.7, hollow: false),
  (x: 106.2, y: 53.5, rx: 6.5, ry: 5.2, hollow: false),
  (x: 24.6, y: 73.7, rx: 4.5, ry: 4.7, hollow: false),
  (x: 32.2, y: 150.9, rx: 7.5, ry: 3.7, hollow: false),
  (x: 935.6, y: 157.6, rx: 6.5, ry: 4.7, hollow: false),
  (x: 24.7, y: 174.0, rx: 4.5, ry: 4.7, hollow: false),
  (x: 31.9, y: 251.5, rx: 8.5, ry: 3.7, hollow: false),
  (x: 24.7, y: 274.0, rx: 4.5, ry: 4.7, hollow: false),
  (x: 1182.9, y: 336.6, rx: 6.5, ry: 5.2, hollow: false),
  (x: 33.1, y: 352.8, rx: 8.5, ry: 6.7, hollow: false),
  (x: 24.6, y: 374.3, rx: 4.5, ry: 4.7, hollow: false),
  (x: 19.0, y: 441.0, rx: 4.0, ry: 3.2, hollow: false),
  (x: 33.2, y: 602.8, rx: 7.5, ry: 5.2, hollow: false),
  (x: 745.5, y: 617.2, rx: 6.5, ry: 4.7, hollow: false),
  (x: 484.7, y: 621.6, rx: 6.5, ry: 4.7, hollow: false),
  (x: 777.4, y: 621.5, rx: 6.5, ry: 4.7, hollow: false),
  (x: 24.6, y: 625.4, rx: 4.5, ry: 4.2, hollow: false),
  (x: 32.6, y: 702.2, rx: 7.0, ry: 4.2, hollow: false),
  (x: 1072.5, y: 721.7, rx: 6.5, ry: 4.7, hollow: false),
  (x: 24.6, y: 725.7, rx: 4.5, ry: 4.7, hollow: false),
  (x: 32.7, y: 802.9, rx: 7.5, ry: 3.7, hollow: false),
  (x: 105.4, y: 817.5, rx: 6.5, ry: 4.7, hollow: false),
  (x: 73.3, y: 821.7, rx: 6.5, ry: 4.7, hollow: false),
  (x: 24.5, y: 825.9, rx: 4.5, ry: 4.7, hollow: false),
  (x: 73.0, y: 892.1, rx: 6.5, ry: 4.7, hollow: false),
  (x: 105.0, y: 896.5, rx: 6.0, ry: 5.2, hollow: false),
  (x: 987.0, y: 896.5, rx: 6.0, ry: 5.2, hollow: false),
  (x: 1019.6, y: 901.0, rx: 6.5, ry: 4.7, hollow: false),
  (x: 24.7, y: 926.0, rx: 4.5, ry: 4.7, hollow: false),
  (x: 987.1, y: 983.7, rx: 6.0, ry: 4.7, hollow: false),
  (x: 1019.4, y: 988.5, rx: 6.5, ry: 5.2, hollow: false),
  (x: 19.0, y: 992.0, rx: 4.0, ry: 3.2, hollow: false),
  (x: 33.6, y: 1160.8, rx: 8.0, ry: 5.2, hollow: false),
  (x: 513.6, y: 1170.9, rx: 6.5, ry: 4.7, hollow: false),
  (x: 810.1, y: 1179.2, rx: 6.0, ry: 5.2, hollow: false),
  (x: 1120.3, y: 1179.1, rx: 6.5, ry: 5.2, hollow: false),
  (x: 24.5, y: 1182.9, rx: 4.5, ry: 4.7, hollow: false),
  (x: 777.7, y: 1184.0, rx: 6.5, ry: 4.7, hollow: false),
  (x: 732.4, y: 1187.8, rx: 6.5, ry: 4.7, hollow: false),
  (x: 1120.0, y: 1262.1, rx: 6.5, ry: 5.2, hollow: false),
  (x: 1151.9, y: 1266.6, rx: 7.0, ry: 4.7, hollow: false),
  (x: 1184.3, y: 1271.5, rx: 6.5, ry: 5.2, hollow: false),
  (x: 24.7, y: 1283.0, rx: 4.5, ry: 4.7, hollow: false),
  (x: 208.9, y: 1345.6, rx: 6.5, ry: 5.2, hollow: false),
  (x: 308.5, y: 1350.0, rx: 6.5, ry: 4.7, hollow: false),
  (x: 340.5, y: 1354.2, rx: 6.5, ry: 4.7, hollow: false),
  (x: 33.2, y: 1361.9, rx: 9.0, ry: 6.7, hollow: false),
  (x: 24.7, y: 1383.1, rx: 4.5, ry: 4.7, hollow: false),
  (x: 32.8, y: 1461.2, rx: 8.5, ry: 5.7, hollow: false),
  (x: 481.6, y: 1467.0, rx: 6.5, ry: 4.7, hollow: false),
  (x: 513.7, y: 1471.4, rx: 6.5, ry: 5.2, hollow: false),
  (x: 24.6, y: 1483.4, rx: 4.5, ry: 4.2, hollow: false),
  (x: 19.0, y: 1550.0, rx: 4.0, ry: 3.2, hollow: false),
  (x: 1119.5, y: 1550.6, rx: 6.5, ry: 4.2, hollow: false),
  (x: 1151.8, y: 1554.5, rx: 6.5, ry: 5.2, hollow: false),
  (x: 1184.6, y: 1558.5, rx: 6.5, ry: 4.2, hollow: false),
  (x: 31.0, y: 1255.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 24.0, y: 804.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 161.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 589.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 63.0, y: 987.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 31.0, y: 897.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1147.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 261.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 60.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 355.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 972.0, y: 155.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 959.0, y: 815.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 63.0, y: 54.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 1169.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 712.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1447.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 889.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 789.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 689.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 987.0, y: 440.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 521.0, y: 354.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 319.0, y: 1000.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 280.0, y: 1171.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 1470.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 606.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 972.0, y: 255.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 728.0, y: 162.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 534.0, y: 1007.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 534.0, y: 795.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 319.0, y: 891.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 31.0, y: 1266.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 29.0, y: 912.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1186.0, y: 344.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 859.0, y: 162.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 734.0, y: 815.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 250.0, y: 55.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 240.0, y: 897.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 37.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1156.0, y: 913.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 976.0, y: 987.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 976.0, y: 804.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 313.0, y: 255.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 37.0, y: 1145.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 1362.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 989.0, y: 1553.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 898.0, y: 1553.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 518.0, y: 706.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 329.0, y: 52.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 303.0, y: 998.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 303.0, y: 889.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 297.0, y: 1353.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 39.0, y: 586.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 972.0, y: 354.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 728.0, y: 354.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 328.0, y: 464.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 304.0, y: 804.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 40.0, y: 1553.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 39.0, y: 35.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 108, y: 98, t: "tus", size: 4.5),
  (x: 461, y: 196, t: "lor", size: 6.9),
  (x: 255, y: 196, t: "et.", size: 5.1),
  (x: 938, y: 198, t: "tus", size: 5.7),
  (x: 75, y: 297, t: "vir", size: 4.8),
  (x: 914, y: 296, t: "lor", size: 6.9),
  (x: 1102, y: 299, t: "us,", size: 6.0),
  (x: 670, y: 396, t: "lor", size: 8.1),
  (x: 860, y: 399, t: "us,", size: 7.2),
  (x: 971, y: 540, t: "扩展", size: 7.5),
  (x: 320, y: 650, t: "us,", size: 6.3),
  (x: 681, y: 648, t: "tus.", size: 5.4),
  (x: 816, y: 650, t: "est,", size: 6.3),
  (x: 920, y: 648, t: "et.", size: 5.1),
  (x: 1162, y: 646, t: "lor", size: 7.2),
  (x: 320, y: 850, t: "est,", size: 6.9),
  (x: 868, y: 848, t: "est,", size: 6.0),
  (x: 194, y: 848, t: "tus", size: 4.5),
  (x: 132, y: 849, t: "-va", size: 4.2),
  (x: 1162, y: 848, t: "et.", size: 5.1),
  (x: 247, y: 948, t: "tus", size: 6.6),
  (x: 320, y: 950, t: "est,", size: 6.9),
  (x: 1022, y: 947, t: "lor", size: 5.4),
  (x: 1112, y: 1050, t: "est,", size: 6.9),
  (x: 564, y: 1211, t: "est,", size: 6.6),
  (x: 934, y: 1210, t: "tus", size: 6.6),
  (x: 1137, y: 1212, t: "no-va", size: 5.1),
  (x: 184, y: 1310, t: "est,", size: 7.8),
  (x: 71, y: 1310, t: "- tus.", size: 5.1),
  (x: 842, y: 1310, t: "lor", size: 6.9),
  (x: 1136, y: 1312, t: "no-va", size: 4.2),
  (x: 129, y: 1404, t: "dor", size: 5.7),
  (x: 224, y: 1404, t: "lor me", size: 6.9),
  (x: 562, y: 1408, t: "us,", size: 6.0),
  (x: 782, y: 1508, t: "est,", size: 6.9),
  (x: 78, y: 1508, t: "us,", size: 5.7),
  (x: 561, y: 1607, t: "us,", size: 5.4),
  (x: 842, y: 1604, t: "lor", size: 6.9),
  (x: 1136, y: 1608, t: "no-va", size: 5.1),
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
