// =====================================================================
// 图 11.11 —— 起始：IF1/IF3 使 30S 亚基结合 mRNA（CeTZ 手工重绘）
// 原图：fig_11.11.png（1382×705 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1382
#let H = 705
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let gold = rgb("#C9920A")
#let green = rgb("#0E8A1A")
#let teal = rgb("#12B8A8")
#let yellow = rgb("#FFFF3A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(30, 52), text(size: 8.86pt, weight: "bold", fill: red)[起始：], anchor: "west")
  draw.content(P(95, 138), text(size: 7.81pt, weight: "bold", fill: ink)[•  IF3阻止50S亚基结合], anchor: "west")
  draw.content(P(95, 225), text(size: 7.81pt, weight: "bold", fill: ink)[•  IF1使30S亚基能够通过……结合mRNA], anchor: "west")
  draw.content(P(148, 295), text(size: 7.81pt, weight: "bold", fill: ink)[与16S rRNA的氢键], anchor: "west")
  // Shine-Dalgarno 标签 + 引线
  draw.content(P(895, 415), text(size: 7.81pt, weight: "bold", fill: ink)[Shine-Dalgarno序列], anchor: "center")
  draw.line(P(610, 440), P(850, 398), stroke: 2.6pt)
  // 上方的花括号
  draw.line(P(280, 485), P(280, 470), P(490, 470), P(490, 485), stroke: 1.6pt)
  draw.line(P(280, 470), P(360, 462), P(440, 467), P(490, 470), stroke: 1.6pt)
  // 30S 金色块（圆角）
  draw.rect(P(210, 515), P(505, 630), radius: 30 * u, fill: gold, stroke: none)
  draw.rect(P(210, 600), P(505, 660), radius: 30 * u, fill: gold, stroke: none)
  // 16S rRNA 黑色环
  draw.bezier(P(270, 600), P(260, 545), P(330, 545), P(380, 565), stroke: 2.4pt)
  draw.bezier(P(380, 565), P(420, 580), P(390, 615), P(340, 610), stroke: 2.4pt)
  draw.bezier(P(340, 610), P(310, 620), P(320, 640), P(380, 635), stroke: 2.4pt)
  draw.content(P(360, 650), text(size: 7.81pt, weight: "bold", fill: ink)[16S], anchor: "center")
  // mRNA 绿色线
  draw.bezier(P(95, 540), P(160, 520), P(210, 500), P(400, 520), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(400, 520), P(500, 540), P(600, 545), P(760, 500), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(760, 500), P(950, 470), P(1050, 500), P(1160, 545), stroke: stroke(paint: green, thickness: 4pt))
  // mRNA 标注、5' 端
  draw.content(P(55, 545), text(size: 11.46pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(1280, 540), text(size: 11.46pt, weight: "bold", fill: ink)[mRNA], anchor: "center")
  draw.content(P(480, 595), text(size: 6.77pt, weight: "bold", fill: ink, rotate(-25deg, reflow: true)[5’]), anchor: "center")
  // IF1 黄框 & IF3 青色菱形
  draw.rect(P(405, 620), P(480, 670), fill: yellow, stroke: 1.6pt)
  draw.content(P(442, 645), text(size: 7.29pt, weight: "bold", fill: ink)[IF1], anchor: "center")
  draw.line(P(400, 700), P(440, 655), P(480, 700), P(440, 745), close: true, fill: teal, stroke: 1.4pt)
  draw.content(P(440, 700), text(size: 6.77pt, weight: "bold", fill: ink)[IF3], anchor: "center")
})
