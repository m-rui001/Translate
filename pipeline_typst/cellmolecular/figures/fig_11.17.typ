// =====================================================================
// 图 11.17 —— 翻译终止：释放因子识别终止密码子（CeTZ 手工重绘）
// 原图：fig_11.17.png（1194×927 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1194
#let H = 927
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AC8")
#let red = rgb("#E01A1A")
#let gold = rgb("#D4A017")
#let green = rgb("#0E9A1A")
#let purple = rgb("#8080E0")
// tRNA 主干
#let stem(x, y) = {
  for k in range(4) {
    draw.bezier(P(x - 12, y + k * 24), P(x + 8, y + 4 + k * 24), P(x - 8, y + 18 + k * 24), P(x + 12, y + k * 24 + 18), stroke: 2.4pt)
  }
}
// 红色折叠多肽线团
#let coil(cx, cy, r) = {
  for k in range(6) {
    let a0 = k * 60deg
    let a1 = a0 + 120deg
    draw.bezier(
      P(cx + r * calc.cos(a0), cy + r * calc.sin(a0)),
      P(cx + 1.3 * r * calc.cos(a1), cy + 1.3 * r * calc.sin(a1)),
      P(cx + 0.5 * r * calc.cos(a0 + 40deg), cy + 0.5 * r * calc.sin(a0 + 40deg)),
      P(cx + r * calc.cos(a1), cy + r * calc.sin(a1)),
      stroke: stroke(paint: red, thickness: 5pt),
    )
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(597, 48), text(size: 11.3pt, weight: "bold", fill: ink)[翻译终止], anchor: "center")
  draw.content(P(597, 110), text(size: 8.99pt, weight: "bold", fill: ink)[Ribosome stalls at #text(style: "italic")[终止密码子]:], anchor: "center")
  draw.content(P(597, 166), text(size: 8.99pt, weight: "bold", fill: ink)[基因中的TAA、TAG或TGA &], anchor: "center")
  draw.content(P(597, 224), text(size: 8.99pt, weight: "bold", fill: ink)[#text(fill: blue)[UAA,] UAG or UGA in the mRNA)], anchor: "center")
  // 核糖体
  draw.rect(P(300, 560), P(605, 740), radius: 70 * u, fill: gold, stroke: none)
  draw.rect(P(330, 700), P(580, 850), radius: 55 * u, fill: gold, stroke: none)
  stem(400, 550)
  stem(480, 550)
  draw.content(P(500, 715), text(size: 8.73pt, weight: "bold", fill: ink)[UAA], anchor: "center")
  // 终止多肽（红色线团）在核糖体上方
  coil(530, 470, 46)
  // 释放因子（紫色圆角块，位于 A 位）
  draw.rect(P(500, 640), P(525, 725), radius: 8 * u, fill: purple, stroke: none)
  // 右上释放因子游离
  draw.rect(P(1065, 475), P(1092, 560), radius: 8 * u, fill: purple, stroke: none)
  // mRNA 绿色长链
  draw.bezier(P(160, 740), P(240, 730), P(320, 760), P(420, 735), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(420, 735), P(520, 725), P(600, 745), P(700, 730), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(700, 730), P(760, 720), P(840, 780), P(960, 860), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(960, 860), P(1000, 880), P(1030, 880), P(1090, 860), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(720, 700), text(size: 11.3pt, weight: "bold", fill: ink)[3’], anchor: "center")
  draw.content(P(950, 870), text(size: 11.3pt, weight: "bold", fill: ink)[5’], anchor: "center")
  // 左侧：2. Release of polypeptide
  draw.content(P(95, 410), text(size: 7.71pt, weight: "bold", fill: ink)[2. 释放], anchor: "center")
  draw.content(P(135, 462), text(size: 7.71pt, weight: "bold", fill: ink)[多肽], anchor: "center")
  draw.content(P(125, 514), text(size: 7.71pt, weight: "bold", fill: ink)[水解的], anchor: "center")
  draw.content(P(150, 566), text(size: 7.71pt, weight: "bold", fill: ink)[来自最后一个tRNA], anchor: "center")
  coil(95, 640, 40)
  // 虚线箭头指向左侧多肽
  for k in range(18) {
    let t = k / 17
    draw.circle(P(470 - 300 * t, 565 + 70 * t), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(178, 632), P(156, 630), P(170, 648), stroke: 2pt)
  // 右侧：1. Hydrolysis of GTP
  draw.content(P(850, 390), text(size: 7.71pt, weight: "bold", fill: ink)[1. Hydrolysis of #text(fill: red)[GTP]], anchor: "center")
  draw.content(P(780, 445), text(size: 7.71pt, weight: "bold", fill: ink)[使......能够进入], anchor: "center")
  draw.content(P(920, 500), text(size: 7.71pt, weight: "bold", fill: purple)[释放因子], anchor: "center")
  draw.content(P(935, 555), text(size: 7.71pt, weight: "bold", fill: ink)[进入], anchor: "center")
  draw.content(P(895, 610), text(size: 7.71pt, weight: "bold", fill: ink)[A位点], anchor: "center")
  // 虚线箭头：从 GTP/释放因子指向 A 位
  for k in range(20) {
    let t = k / 19
    draw.circle(P(1050 - 460 * t, 500 + 150 * t), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(608, 646), P(590, 650), P(604, 662), stroke: 2pt)
  // GDP, Pi 与 GTP 引线
  for k in range(10) {
    let t = k / 9
    draw.circle(P(940 - 100 * t, 560 + 110 * t), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.line(P(848, 668), P(832, 676), P(848, 686), stroke: 2pt)
  draw.content(P(820, 725), text(size: 9.76pt, weight: "bold", fill: red)[GDP、Pi], anchor: "center")
  for k in range(6) {
    let t = k / 5
    draw.circle(P(1000 + 80 * t, 530 + 40 * t), radius: 2.4 * u, fill: ink, stroke: none)
  }
  draw.content(P(1095, 600), text(size: 8.73pt, weight: "bold", fill: red)[GTP], anchor: "center")
})
