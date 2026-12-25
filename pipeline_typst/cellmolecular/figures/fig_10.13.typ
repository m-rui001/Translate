// =====================================================================
// 图 10.13 —— RNA pol III 从内部启动子转录 5S rRNA / 4S tRNA（CeTZ 手工重绘）
// 原图：fig_10.13.png（1330×1213 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1330
#let H = 1213
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gold = rgb("#C99A0A")
#let goldEdge = rgb("#3A5A8A")
#let blue = rgb("#1010F0")
#let green = rgb("#12922B")
#let beige = rgb("#E8DFC0")
// DNA 模板行：左右细线 + 中间启动子框 + 两个蓝色内部启动子序列
#let dna-row(y) = {
  draw.line(P(40, y), P(390, y), stroke: 2.4pt)
  draw.line(P(966, y), P(1270, y), stroke: 2.4pt)
  draw.rect(P(398, y - 32), P(958, y + 30), fill: white, stroke: 2pt)
  draw.rect(P(458, y - 32), P(512, y + 30), fill: blue, stroke: 1pt)
  draw.rect(P(542, y - 32), P(596, y + 30), fill: blue, stroke: 1pt)
}
// Pol III 箭头形块（向右的 pentagon）
#let pol3(x0, x1, y, fillc, txtc, s: 1) = {
  let h = 76 * s
  draw.line(P(x0, y - h), P(x1 - 34 * s, y - h), P(x1, y), P(x1 - 34 * s, y + h), P(x0, y + h), close: true, fill: fillc, stroke: stroke(paint: goldEdge, thickness: 2pt))
  draw.content(P((x0 + x1 - 26 * s) / 2, y), text(size: 8.11pt, weight: "bold", fill: txtc)[Pol III], anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(665, 36), text(size: 9.36pt, weight: "bold", fill: ink)[RNA聚合酶III对5S rRNA的转录], anchor: "center")
  draw.content(P(665, 92), text(size: 9.36pt, weight: "bold", fill: ink)[或来自内部启动子的4S tRNA], anchor: "center")
  // 第一行 DNA 与 Pol III
  dna-row(360)
  pol3(448, 650, 238, gold, ink, s: 1)
  draw.content(P(672, 240), text(size: 7.49pt, weight: "bold", fill: ink)[+ 起始因子], anchor: "west")
  // 内部启动子序列标签与两个弯箭头
  draw.content(P(150, 342), text(size: 7.17pt, weight: "bold", fill: blue)[内部的], anchor: "west")
  draw.content(P(150, 378), text(size: 7.17pt, weight: "bold", fill: blue)[启动子], anchor: "west")
  draw.content(P(150, 414), text(size: 7.17pt, weight: "bold", fill: blue)[序列], anchor: "west")
  draw.line(P(340, 420), P(490, 400), stroke: 2.4pt)
  draw.line(P(478, 392), P(492, 399), P(482, 408), stroke: 2.4pt)
  draw.line(P(375, 390), P(540, 395), stroke: 2.4pt)
  draw.line(P(528, 386), P(542, 394), P(530, 404), stroke: 2.4pt)
  // 向下的大黑箭头 + 步骤 1
  draw.rect(P(615, 462), P(673, 548), fill: ink, stroke: none)
  draw.line(P(584, 540), P(702, 540), stroke: 5pt)
  draw.line(P(644, 548), P(644, 595), stroke: 20pt)
  draw.line(P(590, 570), P(644, 615), P(698, 570), fill: ink, stroke: 5pt)
  draw.content(P(550, 508), text(size: 9.98pt, weight: "bold", style: "italic", fill: blue)[1], anchor: "center")
  draw.content(P(710, 480), text(size: 8.73pt, weight: "bold", fill: ink)[pol III在......重新定位], anchor: "west")
  draw.content(P(710, 530), text(size: 8.73pt, weight: "bold", fill: ink)[转录起始位点], anchor: "west")
  // 第二行 DNA：旧位置半透明 Pol III + 新位置 Pol III
  dna-row(700)
  pol3(448, 650, 560, beige, rgb("#B8AC88"), s: 0.86)
  pol3(200, 402, 700, gold, ink, s: 1)
  draw.content(P(152, 800), text(size: 7.49pt, weight: "bold", fill: ink)[+ 起始], anchor: "west")
  draw.content(P(152, 840), text(size: 7.49pt, weight: "bold", fill: ink)[因子], anchor: "west")
  // 从旧位置弯向新位置的箭头
  draw.bezier(P(450, 520), P(420, 460), P(330, 470), P(280, 530), stroke: 2pt)
  draw.line(P(290, 518), P(278, 532), P(296, 534), stroke: 2pt)
  // 向下大黑箭头 + 步骤 2
  draw.rect(P(615, 760), P(673, 846), fill: ink, stroke: none)
  draw.line(P(584, 838), P(702, 838), stroke: 5pt)
  draw.line(P(644, 846), P(644, 893), stroke: 20pt)
  draw.line(P(590, 868), P(644, 913), P(698, 868), fill: ink, stroke: 5pt)
  draw.content(P(550, 810), text(size: 9.98pt, weight: "bold", style: "italic", fill: blue)[2], anchor: "center")
  draw.content(P(720, 786), text(size: 8.73pt, weight: "bold", fill: ink)[转录], anchor: "west")
  // 第三行 DNA：Pol III 已移动到右端
  dna-row(1050)
  pol3(1000, 1202, 1050, gold, ink, s: 1)
  // 绿色转录本波浪线
  draw.bezier(P(430, 1110), P(520, 1085), P(610, 1110), P(700, 1090), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(700, 1090), P(790, 1070), P(880, 1100), P(990, 1080), stroke: stroke(paint: green, thickness: 3pt))
  draw.content(P(665, 1170), text(size: 9.36pt, weight: "bold", fill: green)[5S rRNA #text(fill: ink)[or] 4S tRNA #text(fill: ink)[转录物]], anchor: "center")
})
