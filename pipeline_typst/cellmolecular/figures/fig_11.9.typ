// =====================================================================
// 图 11.9 —— 氨基酸活化的三个步骤（CeTZ 手工重绘）
// 原图：fig_11.9.png（988×605 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 988
#let H = 605
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let purple = rgb("#6A1AA8")
#let red = rgb("#E01A1A")
// 紫色酶块
#let enzyme(x, y) = draw.line(P(x, y - 15), P(x + 28, y - 8), P(x + 40, y + 12), P(x + 14, y + 22), P(x - 2, y + 8), close: true, fill: purple, stroke: none)
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(494, 34), text(size: 12.02pt, weight: "bold", fill: ink)[氨基酸的三步活化], anchor: "center")
  // 步骤 1 说明
  draw.content(P(18, 85), text(size: 7.81pt, weight: "bold", fill: ink)[1. Amino acid binds to a specific #text(fill: purple, style: "italic")[氨酰-tRNA合成酶] along], anchor: "west")
  draw.content(P(40, 122), text(size: 7.81pt, weight: "bold", fill: ink)[with #text(fill: red)[ATP]. After ATP hydrolysis, AMP is linked to the amino acid:], anchor: "west")
  // 反应 1
  draw.content(P(120, 190), text(size: 8.42pt, weight: "bold", fill: red)[ATP], anchor: "center")
  draw.content(P(222, 190), text(size: 8.42pt, weight: "bold", fill: ink)[+ 氨基酸], anchor: "center")
  draw.line(P(320, 178), P(480, 178), stroke: 2pt)
  draw.line(P(466, 170), P(482, 178), P(466, 186), stroke: 2pt)
  enzyme(412, 160)
  draw.content(P(408, 218), text(size: 7.81pt, weight: "bold", style: "italic", fill: purple)[氨酰-tRNA], anchor: "center")
  draw.content(P(408, 244), text(size: 7.81pt, weight: "bold", style: "italic", fill: purple)[合酶], anchor: "center")
  enzyme(568, 180)
  draw.content(P(612, 190), text(size: 8.42pt, weight: "bold", fill: ink)[-AMP-氨基酸 + PPi], anchor: "west")
  // 步骤 2
  draw.line(P(20, 285), P(970, 285), stroke: 1pt)
  draw.content(P(18, 322), text(size: 7.81pt, weight: "bold", fill: ink)[2. 氨基酸被转移到酶上：], anchor: "west")
  enzyme(96, 390)
  draw.content(P(148, 396), text(size: 8.42pt, weight: "bold", fill: ink)[-AMP-氨基酸], anchor: "west")
  draw.line(P(390, 386), P(560, 386), stroke: 2pt)
  draw.line(P(546, 378), P(562, 386), P(546, 394), stroke: 2pt)
  enzyme(620, 386)
  draw.content(P(662, 396), text(size: 8.42pt, weight: "bold", fill: ink)[-氨基酸 + AMP], anchor: "west")
  // 步骤 3
  draw.line(P(20, 462), P(970, 462), stroke: 1pt)
  draw.content(P(18, 500), text(size: 7.81pt, weight: "bold", fill: ink)[3. 具有正确反密码子的tRNA与酶结合，氨基], anchor: "west")
  draw.content(P(40, 537), text(size: 7.81pt, weight: "bold", fill: ink)[酸转移到tRNA上，酶被释放：], anchor: "west")
  enzyme(96, 582)
  draw.content(P(148, 588), text(size: 8.42pt, weight: "bold", fill: ink)[-氨基酸 + tRNA], anchor: "west")
  draw.line(P(390, 578), P(560, 578), stroke: 2pt)
  draw.line(P(546, 570), P(562, 578), P(546, 586), stroke: 2pt)
  enzyme(620, 578)
  draw.content(P(662, 588), text(size: 8.42pt, weight: "bold", fill: ink)[+ 氨酰-tRNA], anchor: "west")
})
