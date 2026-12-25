// =====================================================================
// 图 11.12 —— 起始复合物：cytosol 分级与重建（CeTZ 手工重绘）
// 原图：fig_11.12.png（1234×627 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1234
#let H = 627
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let blue = rgb("#1A1AE8")
#let gold = rgb("#C9920A")
#let green = rgb("#0E8A1A")
#let teal = rgb("#12B8A8")
#let yellow = rgb("#FFFF3A")
#let lpurple = rgb("#B8B8F0")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(430, 48), text(size: 8.17pt, weight: "bold", fill: red)[Initiation: #text(fill: blue)[胞质溶胶] fractionation &], anchor: "center")
  draw.content(P(610, 120), text(size: 8.17pt, weight: "bold", fill: ink)[重建实验表明：], anchor: "center")
  // GTP-IF2
  draw.content(P(95, 330), text(size: 7.81pt, weight: "bold", fill: red)[GTP], anchor: "center")
  draw.line(P(140, 310), P(190, 310), stroke: 2pt)
  draw.line(P(200, 285), P(245, 285), P(260, 310), P(245, 335), P(200, 335), close: true, fill: lpurple, stroke: 1.4pt)
  draw.content(P(225, 310), text(size: 5.33pt, weight: "bold", fill: ink)[IF2], anchor: "center")
  // 30S 块（金色圆角）
  draw.rect(P(195, 270), P(420, 380), radius: 40 * u, fill: gold, stroke: none)
  draw.content(P(285, 325), text(size: 8.53pt, weight: "bold", fill: ink)[30S], anchor: "center")
  // mRNA 绿色
  draw.bezier(P(105, 275), P(180, 240), P(260, 290), P(400, 315), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(400, 315), P(560, 360), P(650, 450), P(830, 455), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(830, 455), P(980, 510), P(1080, 560), P(1190, 620), stroke: stroke(paint: green, thickness: 4pt))
  draw.content(P(330, 290), text(size: 4.26pt, weight: "bold", fill: ink, rotate(28deg, reflow: true)[AUC]), anchor: "center")
  // fmet 黑色线团
  draw.bezier(P(385, 245), P(360, 220), P(400, 190), P(430, 205), stroke: 2.4pt)
  draw.bezier(P(430, 205), P(460, 180), P(480, 220), P(450, 235), stroke: 2.4pt)
  draw.bezier(P(450, 235), P(495, 215), P(510, 250), P(475, 255), stroke: 2.4pt)
  draw.content(P(545, 245), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink, rotate(28deg, reflow: true)[fmet]), anchor: "center")
  // IF1 黄框 & IF3 青菱形
  draw.rect(P(355, 325), P(430, 375), fill: yellow, stroke: 1.6pt)
  draw.content(P(392, 350), text(size: 5.33pt, weight: "bold", fill: ink)[IF1], anchor: "center")
  draw.line(P(295, 405), P(340, 360), P(385, 405), P(340, 450), close: true, fill: teal, stroke: 1.4pt)
  draw.content(P(340, 405), text(size: 4.97pt, weight: "bold", fill: ink)[IF3], anchor: "center")
  // 底部标签
  draw.content(P(320, 510), text(size: 7.46pt, weight: "bold", fill: ink)[起始], anchor: "center")
  draw.content(P(320, 585), text(size: 7.46pt, weight: "bold", fill: ink)[复合物], anchor: "center")
})
