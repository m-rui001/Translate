// =====================================================================
// 图 11.16 —— 延伸因子 G 介导的移位（CeTZ 手工重绘）
// 原图：fig_11.16.png（1629×1123 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1629
#let H = 1123
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let blue = rgb("#2A2AD0")
#let gold = rgb("#D4A017")
#let green = rgb("#0E9A1A")
#let lpurple = rgb("#C8A0F0")
#let dgold = rgb("#C9920A")
// EFG 椭圆
#let efg(x, y) = {
  draw.rect(P(x - 80, y - 30), P(x + 80, y + 30), radius: 30 * u, fill: lpurple, stroke: stroke(paint: blue, thickness: 2pt))
  draw.content(P(x, y), text(size: 7.38pt, weight: "bold", fill: blue)[EFG], anchor: "center")
}
// 核糖体
#let ribo(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 55 * u, fill: dgold, stroke: none)
  draw.rect(P(x0 + 55, y1 - 40), P(x1 - 55, y1 + 80), radius: 30 * u, fill: dgold, stroke: none)
}
// tRNA 波浪
#let stem(x, y) = {
  for k in range(4) {
    draw.bezier(P(x - 12, y + k * 22), P(x + 9, y + 3 + k * 22), P(x - 9, y + 16 + k * 22), P(x + 12, y + k * 22 + 16), stroke: 2.2pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(540, 48), text(size: 9.55pt, weight: "bold", fill: rgb("#8A5A1A"))[延伸：], anchor: "center")
  draw.content(P(1010, 55), text(size: 9.55pt, weight: "bold", fill: ink)[通过转座酶基因], anchor: "center")
  draw.content(P(800, 122), text(size: 9.55pt, weight: "bold", style: "italic", fill: ink)[Elongation Factor G (EFG), a Transient #text(fill: blue, style: "normal")[易位酶]], anchor: "center")
  // 顶部：GTP-EFG 与 GDP-EFG + Pi
  draw.content(P(200, 262), text(size: 8.68pt, weight: "bold", fill: red)[GTP-], anchor: "center")
  efg(335, 262)
  draw.content(P(505, 195), text(size: 8.68pt, weight: "bold", fill: ink)[GDP], anchor: "center")
  draw.content(P(740, 195), text(size: 8.68pt, weight: "bold", fill: red)[GTP], anchor: "center")
  draw.bezier(P(480, 225), P(540, 285), P(650, 285), P(720, 225), stroke: 2.4pt)
  draw.line(P(495, 255), P(475, 285), P(500, 285), stroke: 2.4pt)
  draw.content(P(990, 262), text(size: 8.68pt, weight: "bold", fill: ink)[GDP-], anchor: "center")
  efg(1130, 262)
  draw.content(P(1290, 262), text(size: 7.81pt, weight: "bold", fill: ink)[+ Pi], anchor: "center")
  draw.line(P(730, 272), P(800, 272), stroke: 2.4pt)
  draw.line(P(786, 264), P(802, 272), P(786, 280), stroke: 2.4pt)
  draw.content(P(635, 325), text(size: 9.55pt, weight: "bold", fill: ink)[3], anchor: "center")
  // 向下箭头 1：EFG-GTP 结合核糖体
  draw.line(P(345, 350), P(325, 470), stroke: 2.4pt)
  draw.line(P(314, 456), P(322, 472), P(336, 462), stroke: 2.4pt)
  draw.content(P(250, 410), text(size: 9.55pt, weight: "bold", fill: ink)[1], anchor: "center")
  // 左核糖体（EFG-GTP 结合）
  draw.content(P(155, 545), text(size: 8.68pt, weight: "bold", fill: red)[GTP-], anchor: "center")
  efg(310, 545)
  ribo(150, 520, 600, 830)
  draw.content(P(225, 618), text(size: 7.38pt, weight: "bold", fill: ink)[E], anchor: "center")
  draw.content(P(305, 618), text(size: 7.38pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(415, 618), text(size: 7.38pt, weight: "bold", fill: ink)[A], anchor: "center")
  stem(300, 640)
  stem(380, 640)
  draw.content(P(445, 585), text(size: 6.95pt, weight: "bold", fill: ink, rotate(-32deg, reflow: true)[aa2-fmet]), anchor: "center")
  draw.content(P(320, 810), text(size: 6.95pt, weight: "bold", fill: ink)[AUG], anchor: "center")
  // mRNA 绿线（左）
  draw.bezier(P(60, 800), P(130, 820), P(190, 780), P(300, 805), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(300, 805), P(420, 820), P(520, 810), P(610, 850), stroke: stroke(paint: green, thickness: 4pt))
  for k in range(5) {
    draw.circle(P(620 + k * 12, 856 + k * 4), radius: 2.6 * u, fill: green, stroke: none)
  }
  draw.content(P(55, 788), text(size: 8.68pt, weight: "bold", fill: ink)[5’], anchor: "center")
  // 箭头 2：移位
  draw.line(P(552, 735), P(930, 735), stroke: 2.4pt)
  draw.line(P(914, 727), P(934, 735), P(914, 743), stroke: 2.4pt)
  draw.content(P(675, 700), text(size: 9.55pt, weight: "bold", fill: ink)[2], anchor: "center")
  // 右侧核糖体（移位后）
  ribo(970, 1340, 600, 830)
  draw.content(P(1015, 545), text(size: 8.68pt, weight: "bold", fill: ink)[E], anchor: "center")
  draw.content(P(1100, 545), text(size: 8.68pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(1190, 545), text(size: 8.68pt, weight: "bold", fill: ink)[A], anchor: "center")
  stem(1075, 640)
  stem(1155, 640)
  draw.content(P(1230, 575), text(size: 6.95pt, weight: "bold", fill: ink, rotate(-32deg, reflow: true)[aa2-fmet]), anchor: "center")
  draw.content(P(1095, 810), text(size: 6.95pt, weight: "bold", fill: ink)[AUG], anchor: "center")
  draw.bezier(P(890, 810), P(960, 820), P(1020, 780), P(1120, 805), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(1120, 805), P(1230, 820), P(1310, 810), P(1390, 840), stroke: stroke(paint: green, thickness: 4pt))
  for k in range(5) {
    draw.circle(P(1400 + k * 12, 846 + k * 4), radius: 2.6 * u, fill: green, stroke: none)
  }
  draw.content(P(890, 788), text(size: 8.68pt, weight: "bold", fill: ink)[5’], anchor: "center")
  // 右上 Paid tRNA + aa3
  draw.bezier(P(1290, 745), P(1330, 680), P(1420, 620), P(1480, 520), stroke: (paint: ink, thickness: 2.4pt, dash: (4pt, 6pt)))
  draw.line(P(1298, 742), P(1280, 742), P(1294, 756), stroke: 2pt)
  for k in range(4) {
    draw.bezier(P(1490 + k * 14, 400 + k * 26), P(1520 + k * 14, 380 + k * 26), P(1480 + k * 14, 430 + k * 26), P(1510 + k * 14, 420 + k * 26), stroke: 2.4pt)
  }
  draw.content(P(1520, 470), text(size: 6.51pt, weight: "bold", fill: ink, rotate(-55deg, reflow: true)[aa3]), anchor: "center")
  // EFG 离开的弯箭头
  draw.bezier(P(690, 735), P(800, 700), P(890, 480), P(1055, 315), stroke: 2.4pt)
  draw.line(P(1038, 322), P(1060, 312), P(1054, 336), stroke: 2.4pt)
  // 底部说明
  draw.content(P(750, 900), text(size: 8.25pt, weight: "bold", fill: ink)[Note that one full cycle of elongation has cost 3 #text(fill: red)[NTPs], one each], anchor: "center")
  draw.content(P(700, 965), text(size: 7.81pt, weight: "bold", fill: ink)[• 用于合成aa-tRNA，], anchor: "center")
  draw.content(P(740, 1015), text(size: 7.81pt, weight: "bold", fill: ink)[• 将每个氨基酸-tRNA带到A位点], anchor: "center")
  draw.content(P(760, 1065), text(size: 7.81pt, weight: "bold", fill: ink)[• 使核糖体在mRNA上移动！], anchor: "center")
})
