// =====================================================================
// 图 10.2 —— tRNA（转移 RNA）解码遗传信息（CeTZ 手工重绘）
// 原图：fig_10.2.png（1160×595 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1160
#let H = 595
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gold = rgb("#D1A21A")
#let red = rgb("#E01B1B")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(580, 72), text(size: 8.21pt, weight: "bold", fill: ink)[tRNA（转移RNA）], anchor: "center")
  draw.content(P(580, 158), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[……解码遗传信息], anchor: "center")
  // 核糖体大小亚基（棕黄色圆角块）
  draw.rect(P(300, 240), P(592, 468), radius: 70 * u, fill: gold, stroke: 2.2pt)
  draw.rect(P(310, 455), P(585, 578), radius: 48 * u, fill: gold, stroke: 2.2pt)
  // mRNA 黑色折线
  draw.line(P(55, 492), P(190, 492), P(215, 478), P(340, 478), P(370, 455), P(420, 470), P(460, 480), P(520, 492), P(700, 480), P(760, 468), P(990, 492), stroke: 3pt)
  // tRNA 在核糖体内的路径
  draw.bezier(P(592, 285), P(540, 260), P(520, 340), P(545, 380), stroke: 2.6pt)
  draw.bezier(P(545, 380), P(510, 420), P(560, 440), P(525, 480), stroke: 2.6pt)
  draw.line(P(540, 285), P(572, 355), P(545, 410), stroke: 2.6pt)
  // 顶部氨基酸小圆点
  draw.circle(P(578, 310), radius: 7 * u, fill: gold, stroke: 1.6pt)
  // 反密码子（橙色小骨架）与 mRNA 密码子（红点）
  draw.line(P(520, 490), P(548, 440), stroke: 2.4pt)
  for i in range(3) {
    draw.circle(P(646 + i * 22, 536), radius: 12 * u, fill: red, stroke: 1pt)
  }
  draw.rect(P(632, 520), P(710, 552), radius: 8 * u, fill: none, stroke: 1.4pt)
  // 标注
  draw.content(P(640, 232), text(size: 6.25pt, weight: "bold", fill: ink)[氨基酸], anchor: "west")
  draw.line(P(577, 310), P(590, 340), stroke: 1pt)
  draw.content(P(770, 372), text(size: 6.25pt, weight: "bold", fill: ink)[反密码子], anchor: "center")
  draw.line(P(700, 400), P(548, 430), stroke: 1.6pt)
  draw.content(P(1000, 478), text(size: 7.03pt, weight: "bold", fill: ink)[mRNA], anchor: "center")
  draw.content(P(805, 555), text(size: 6.25pt, weight: "bold", fill: ink)[mRNA密码子], anchor: "center")
  draw.line(P(700, 520), P(672, 500), P(672, 540), stroke: 1.8pt)
})
