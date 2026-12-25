// =====================================================================
// 图 11.8 —— 核糖体 A、P、E 位点由 rRNA 构象决定（CeTZ 手工重绘）
// 原图：fig_11.8.png（852×565 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 852
#let H = 565
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gold = rgb("#D1A20A")
#let green = rgb("#0E9A1A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(426, 32), text(size: 7.81pt, weight: "bold", fill: ink)[A、P和E“位点”：主要基于], anchor: "center")
  draw.content(P(426, 78), text(size: 7.81pt, weight: "bold", fill: ink)[rRNA构象], anchor: "center")
  // 三行定义
  draw.content(P(82, 160), text(size: 6.9pt, weight: "bold", fill: ink)[A = 氨基酸进入（结合）位点], anchor: "west")
  draw.content(P(82, 208), text(size: 6.9pt, weight: "bold", fill: ink)[P = 肽酰-tRNA 结合位点], anchor: "west")
  draw.content(P(82, 255), text(size: 6.9pt, weight: "bold", fill: ink)[E = 出口位点], anchor: "west")
  // 大亚基（金色大圆角块）
  draw.rect(P(232, 300), P(650, 510), radius: 70 * u, fill: gold, stroke: 1pt)
  // 小亚基（下方较小金色块）
  draw.rect(P(296, 505), P(590, 560), radius: 26 * u, fill: gold, stroke: 1pt)
  // E / P / A 字母
  for (x, s) in ((318, "E"), (378, "P"), (596, "A")) {
    draw.content(P(x + 82, 420), text(size: 15.63pt, weight: "bold", fill: ink, s), anchor: "center")
  }
  // 两条点线分隔
  draw.line(P(380, 356), P(380, 505), stroke: (paint: ink, thickness: 3pt, dash: (1pt, 12pt)))
  draw.line(P(596, 356), P(596, 505), stroke: (paint: ink, thickness: 3pt, dash: (1pt, 12pt)))
  // mRNA 绿色波浪线
  draw.bezier(P(170, 490), P(220, 480), P(260, 500), P(320, 490), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(320, 490), P(380, 478), P(440, 502), P(500, 490), stroke: stroke(paint: green, thickness: 3pt))
  draw.bezier(P(500, 490), P(560, 480), P(610, 500), P(675, 492), stroke: stroke(paint: green, thickness: 3pt))
  // 标注
  draw.content(P(120, 468), text(size: 8.73pt, weight: "bold", fill: green)[5’], anchor: "center")
  draw.content(P(215, 530), text(size: 9.19pt, weight: "bold", fill: green)[mRNA], anchor: "center")
  draw.content(P(730, 340), text(size: 8.73pt, weight: "bold", fill: ink)[大亚基], anchor: "center")
  draw.line(P(708, 350), P(605, 385), stroke: 2pt)
  draw.content(P(722, 510), text(size: 8.73pt, weight: "bold", fill: ink)[小亚基], anchor: "center")
  draw.line(P(700, 518), P(588, 548), stroke: 2pt)
})
