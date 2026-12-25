// ex5_3（CeTZ 重绘，乐谱/图表）
// 原图：ex5_3（1241×768 px）；谱线、小节线、符头、高亮与批注按原图像素量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 12cm, height: 7.42627cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1241
#let H = 768
#let u = 12/1241
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let staffs = (56, 70, 84, 98, 111, 183, 213, 227, 241, 254, 268, 415, 429, 443, 456, 470, 542, 576, 590, 603, 617, 631)
#let bars = ((1, 71, 184), (1, 430, 188))
#let yel = ()
#let bl = ()
#let notes = (
  (x: 600.5, y: 76.9, rx: 9.5, ry: 7.7, hollow: false),
  (x: 660.6, y: 76.9, rx: 9.5, ry: 7.7, hollow: false),
  (x: 447.0, y: 83.7, rx: 8.0, ry: 6.7, hollow: false),
  (x: 1208.2, y: 90.7, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1092.7, y: 93.5, rx: 6.5, ry: 7.2, hollow: false),
  (x: 447.3, y: 95.7, rx: 9.5, ry: 4.7, hollow: false),
  (x: 600.3, y: 97.3, rx: 9.5, ry: 8.2, hollow: false),
  (x: 660.4, y: 97.4, rx: 9.5, ry: 8.2, hollow: false),
  (x: 998.3, y: 93.3, rx: 8.0, ry: 4.7, hollow: false),
  (x: 1000.2, y: 104.2, rx: 8.5, ry: 7.7, hollow: false),
  (x: 972.0, y: 104.7, rx: 5.0, ry: 3.7, hollow: false),
  (x: 1208.2, y: 111.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 972.1, y: 117.4, rx: 5.0, ry: 3.7, hollow: false),
  (x: 22.9, y: 124.4, rx: 6.0, ry: 6.7, hollow: false),
  (x: 267.4, y: 220.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 159.5, y: 227.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 216.6, y: 227.0, rx: 9.5, ry: 7.7, hollow: false),
  (x: 311.2, y: 227.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 542.8, y: 227.1, rx: 10.0, ry: 7.7, hollow: false),
  (x: 904.6, y: 227.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 16.5, y: 227.0, rx: 6.5, ry: 6.2, hollow: false),
  (x: 449.1, y: 231.4, rx: 7.0, ry: 4.7, hollow: false),
  (x: 722.3, y: 234.0, rx: 9.5, ry: 7.7, hollow: false),
  (x: 779.3, y: 234.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 836.4, y: 234.0, rx: 9.5, ry: 7.7, hollow: false),
  (x: 600.6, y: 247.8, rx: 9.5, ry: 8.2, hollow: false),
  (x: 660.7, y: 247.8, rx: 9.5, ry: 8.2, hollow: false),
  (x: 999.2, y: 242.5, rx: 7.5, ry: 4.2, hollow: false),
  (x: 1154.2, y: 247.9, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1208.2, y: 247.9, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1092.8, y: 251.4, rx: 6.5, ry: 7.2, hollow: false),
  (x: 368.5, y: 254.4, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1003.0, y: 252.6, rx: 6.0, ry: 4.2, hollow: false),
  (x: 103.6, y: 442.6, rx: 9.5, ry: 8.2, hollow: false),
  (x: 246.9, y: 442.5, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1157.3, y: 444.3, rx: 7.0, ry: 3.7, hollow: false),
  (x: 952.4, y: 456.3, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1043.7, y: 456.4, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1160.6, y: 454.0, rx: 6.0, ry: 4.2, hollow: false),
  (x: 103.4, y: 463.1, rx: 9.5, ry: 7.7, hollow: false),
  (x: 246.8, y: 463.1, rx: 9.5, ry: 8.2, hollow: false),
  (x: 859.4, y: 462.9, rx: 9.5, ry: 7.7, hollow: false),
  (x: 931.2, y: 462.9, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1133.4, y: 458.2, rx: 6.5, ry: 4.2, hollow: false),
  (x: 1022.5, y: 470.0, rx: 9.5, ry: 7.7, hollow: false),
  (x: 22.9, y: 483.4, rx: 6.0, ry: 6.7, hollow: false),
  (x: 16.4, y: 589.6, rx: 6.5, ry: 6.2, hollow: false),
  (x: 714.7, y: 603.2, rx: 9.5, ry: 8.2, hollow: false),
  (x: 409.4, y: 605.2, rx: 6.5, ry: 4.2, hollow: false),
  (x: 660.7, y: 609.9, rx: 9.5, ry: 7.7, hollow: false),
  (x: 787.3, y: 609.8, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1022.5, y: 609.9, rx: 9.5, ry: 8.2, hollow: false),
  (x: 585.3, y: 614.0, rx: 7.0, ry: 7.7, hollow: false),
  (x: 103.5, y: 617.0, rx: 9.5, ry: 7.7, hollow: false),
  (x: 175.3, y: 616.9, rx: 9.5, ry: 7.7, hollow: false),
  (x: 246.8, y: 616.9, rx: 9.5, ry: 7.7, hollow: false),
  (x: 931.2, y: 616.8, rx: 9.5, ry: 7.7, hollow: false),
  (x: 412.8, y: 615.4, rx: 7.0, ry: 3.7, hollow: false),
  (x: 859.5, y: 623.8, rx: 9.5, ry: 7.7, hollow: false),
  (x: 318.9, y: 637.5, rx: 9.5, ry: 8.2, hollow: false),
  (x: 1134.4, y: 632.4, rx: 7.0, ry: 3.7, hollow: false),
  (x: 1078.4, y: 694.4, rx: 7.0, ry: 6.7, hollow: false),
  (x: 35.0, y: 451.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 35.0, y: 92.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 24.0, y: 441.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 24.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 582.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 941.0, y: 462.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 23.0, y: 219.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1208.0, y: 208.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1171.0, y: 208.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 28.0, y: 595.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 38.0, y: 219.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 714.0, y: 232.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 700.0, y: 233.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 478.0, y: 444.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1160.0, y: 102.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 910.0, y: 96.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 841.0, y: 89.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 793.0, y: 461.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 665.0, y: 462.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 660.0, y: 208.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 618.0, y: 208.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 594.0, y: 455.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 542.0, y: 448.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 532.0, y: 451.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 488.0, y: 441.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 417.0, y: 461.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 324.0, y: 455.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 272.0, y: 89.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 181.0, y: 447.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 170.0, y: 451.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1032.0, y: 462.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 784.0, y: 89.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 727.0, y: 89.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 719.0, y: 469.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 373.0, y: 75.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 831.0, y: 92.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 774.0, y: 92.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 717.0, y: 92.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 548.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 316.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 262.0, y: 92.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 250.0, y: 260.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 117.0, y: 249.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 899.0, y: 99.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 782.0, y: 465.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 583.0, y: 458.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 538.0, y: 85.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 406.0, y: 465.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 1149.0, y: 106.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 948.0, y: 448.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 655.0, y: 465.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 313.0, y: 458.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 222.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 165.0, y: 82.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 117.0, y: 92.0, rx: 8.2, ry: 5.6, hollow: true),
  (x: 28.0, y: 232.0, rx: 8.2, ry: 5.6, hollow: true),
)
#let labels = (
  (x: 160, y: 176, t: "O", size: 9.4),
  (x: 930, y: 330, t: "I:HC", size: 8.0),
  (x: 415, y: 700, t: "V", size: 9.0),
  (x: 290, y: 176, t: "Vez-zo-set-ta e", size: 9.0),
  (x: 755, y: 174, t: "- la C'hai fra tut-te il pri-mo ho - nor", size: 9.3),
  (x: 1177, y: 175, t: "Non mi", size: 8.4),
  (x: 105, y: 533, t: "far", size: 8.4),
  (x: 517, y: 532, t: "d'a - mor Non mi far Non mi", size: 8.7),
  (x: 209, y: 534, t: "mo - rir", size: 7.8),
  (x: 894, y: 535, t: "mo - rir", size: 7.2),
  (x: 1025, y: 533, t: "d'a", size: 8.4),
  (x: 1128, y: 684, t: "_I:PAC", size: 9.6),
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
