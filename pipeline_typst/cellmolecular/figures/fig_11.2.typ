// =====================================================================
// 图 11.2 —— 细菌的共线性基因与蛋白质（CeTZ 手工重绘）
// 原图：fig_11.2.png（1217×744 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1217
#let H = 744
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let green = rgb("#0A9A1A")
#let gold = rgb("#C9920A")
#let blue = rgb("#1A1AE8")
// 绿色 mRNA 波浪短线
#let rna(x0, y0, x1, y1) = draw.bezier(P(x0, y0), P((x0 + x1) / 2, y0 - 10), P((x0 + x1) / 2, y1 + 10), P(x1, y1), stroke: stroke(paint: green, thickness: 4pt))
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(608, 45), text(size: 8.36pt, weight: "bold", fill: ink)[共线性基因和蛋白质], anchor: "center")
  draw.content(P(608, 128), text(size: 8.36pt, weight: "bold", fill: ink)[在细菌中], anchor: "center")
  draw.content(P(608, 218), text(size: 7.27pt, weight: "bold", fill: ink)[#text(fill: red)[基因] along DNA:], anchor: "center")
  // DNA 双横线 + 三个红色基因
  draw.line(P(0, 266), P(W, 266), stroke: 2.4pt)
  draw.line(P(0, 300), P(W, 300), stroke: 2.4pt)
  draw.rect(P(60, 268), P(430, 298), fill: red, stroke: none)
  draw.rect(P(630, 268), P(780, 298), fill: red, stroke: none)
  draw.rect(P(970, 268), P(1180, 298), fill: red, stroke: none)
  // 转录曲线
  rna(85, 400, 425, 310)
  rna(655, 380, 780, 312)
  rna(985, 372, 1180, 310)
  // transcription 标签
  draw.content(P(608, 438), text(size: 7.63pt, weight: "bold", style: "italic", fill: ink)[转录], anchor: "center")
  // mRNA 绿线 + 核糖体（金色）
  for (x0, x1, cx) in ((62, 432, 122), (655, 795, 682), (985, 1190, 1012)) {
    draw.line(P(x0, 485), P(x1, 485), stroke: stroke(paint: green, thickness: 4pt))
    draw.circle(P(cx, 472), radius: 13 * u, fill: gold, stroke: none)
    draw.circle(P(cx, 500), radius: 18 * u, fill: gold, stroke: none)
  }
  // 翻译出的多肽（金色线团），大小随基因长度增加
  // 小：中等螺旋
  draw.bezier(P(710, 552), P(730, 535), P(745, 570), P(735, 590), stroke: stroke(paint: gold, thickness: 4pt))
  draw.bezier(P(735, 590), P(720, 605), P(745, 615), P(750, 595), stroke: stroke(paint: gold, thickness: 4pt))
  draw.bezier(P(750, 595), P(760, 575), P(775, 600), P(762, 612), stroke: stroke(paint: gold, thickness: 4pt))
  // 大：左侧长链折叠团
  for seg in (
    ((225, 620), (250, 580), (290, 600), (265, 630)),
    ((265, 630), (240, 660), (295, 665), (305, 625)),
    ((305, 625), (320, 590), (350, 620), (320, 650)),
    ((320, 650), (295, 680), (270, 650), (300, 610)),
    ((300, 610), (330, 585), (345, 640), (315, 670)),
    ((315, 670), (295, 700), (330, 690), (330, 645)),
    ((250, 640), (270, 680), (290, 640), (270, 615)),
  ) {
    draw.bezier(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), P(seg.at(2).at(0), seg.at(2).at(1)), P(seg.at(3).at(0), seg.at(3).at(1)), stroke: stroke(paint: gold, thickness: 4pt))
  }
  // 右侧中等折叠团
  for seg in (
    ((1085, 570), (1110, 545), (1140, 570), (1115, 595)),
    ((1115, 595), (1090, 620), (1140, 625), (1150, 590)),
    ((1150, 590), (1160, 560), (1185, 585), (1160, 610)),
    ((1120, 610), (1140, 635), (1165, 610), (1140, 580)),
  ) {
    draw.bezier(P(seg.at(0).at(0), seg.at(0).at(1)), P(seg.at(1).at(0), seg.at(1).at(1)), P(seg.at(2).at(0), seg.at(2).at(1)), P(seg.at(3).at(0), seg.at(3).at(1)), stroke: stroke(paint: gold, thickness: 4pt))
  }
  draw.content(P(455, 560), text(size: 7.63pt, weight: "bold", style: "italic", fill: ink)[翻译], anchor: "center")
  // 底部结论
  draw.content(P(608, 702), text(size: 8pt, weight: "bold", fill: blue)[……更长的基因编码更大的蛋白质], anchor: "center")
})
