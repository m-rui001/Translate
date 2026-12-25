// =====================================================================
// 图 12.10 —— 色氨酸操纵子的激活转录（CeTZ 手工重绘）
// 原图：fig_12.10.png（1064×814 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1064
#let H = 814
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#0E9A1A")
#let gold = rgb("#F0B400")
#let yellow = rgb("#F0F000")
#let magenta = rgb("#F050F0")
#let cyan = rgb("#00E8F0")
#let blue = rgb("#3A8AE8")
#let navy = rgb("#1A6AA8")
#let orange = rgb("#F09A1A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(532, 38), text(size: 12.37pt, weight: "bold", style: "italic", fill: ink)[……的活性转录], anchor: "center")
  draw.content(P(532, 100), text(size: 12.37pt, weight: "bold", fill: ink)[Tryptophan (#text(style: "italic")[trp]) Operon], anchor: "center")
  // 上排：阻遏蛋白基因 + 启动子 + 操纵子 + 5 个结构基因
  draw.content(P(55, 205), text(size: 8.73pt, weight: "bold", fill: ink)[阻遏蛋白], anchor: "center")
  draw.content(P(115, 235), text(size: 8.73pt, weight: "bold", fill: ink)[基因], anchor: "center")
  draw.rect(P(63, 272), P(165, 298), fill: rgb("#B0B0B0"), stroke: 1.2pt)
  draw.line(P(0, 297), P(W, 297), stroke: 3pt)
  draw.rect(P(330, 268), P(442, 298), fill: gold, stroke: 1.2pt)
  draw.rect(P(442, 268), P(520, 298), fill: white, stroke: 1.2pt)
  draw.rect(P(520, 268), P(610, 298), fill: yellow, stroke: 1.2pt)
  draw.content(P(565, 283), text(size: 8.73pt, weight: "bold", fill: ink)[1], anchor: "center")
  draw.rect(P(610, 268), P(720, 298), fill: magenta, stroke: 1.2pt)
  draw.content(P(665, 283), text(size: 8.73pt, weight: "bold", fill: ink)[2], anchor: "center")
  draw.rect(P(720, 268), P(815, 298), fill: cyan, stroke: 1.2pt)
  draw.content(P(767, 283), text(size: 8.73pt, weight: "bold", fill: ink)[3], anchor: "center")
  draw.rect(P(815, 268), P(900, 298), fill: blue, stroke: 1.2pt)
  draw.content(P(857, 283), text(size: 8.73pt, weight: "bold", fill: ink)[4], anchor: "center")
  draw.rect(P(900, 268), P(975, 298), fill: navy, stroke: 1.2pt)
  draw.content(P(937, 283), text(size: 8.73pt, weight: "bold", fill: ink)[5], anchor: "center")
  // RNA 聚合酶绿色块 + 虚线箭头
  draw.line(P(358, 268), P(358, 232), P(400, 232), P(425, 250), P(400, 268), close: true, fill: green, stroke: none)
  draw.line(P(425, 250), P(595, 250), stroke: stroke(paint: ink, thickness: 2pt, dash: (3pt, 4pt)))
  draw.line(P(581, 242), P(597, 250), P(581, 258), stroke: 2pt)
  draw.content(P(255, 185), text(size: 8.73pt, weight: "bold", fill: rgb("#2A6A1A"))[RNA聚合酶], anchor: "center")
  draw.content(P(375, 218), text(size: 8.73pt, weight: "bold", fill: rgb("#2A6A1A"))[结合于], anchor: "center")
  draw.content(P(375, 245), text(size: 8.73pt, weight: "bold", fill: rgb("#2A6A1A"))[启动子], anchor: "center")
  // operator 标签
  draw.content(P(485, 345), text(size: 8.73pt, weight: "bold", fill: ink)[操纵区], anchor: "center")
  draw.line(P(500, 330), P(480, 305), stroke: 2pt)
  // promoter 标签
  draw.content(P(290, 420), text(size: 9.46pt, weight: "bold", fill: ink)[启动子], anchor: "center")
  draw.line(P(345, 395), P(385, 305), stroke: 2pt)
  // 左：转录翻译
  draw.line(P(120, 308), P(120, 395), stroke: 2.4pt)
  draw.line(P(111, 380), P(120, 398), P(129, 380), stroke: 2.4pt)
  draw.content(P(205, 345), text(size: 9.1pt, weight: "bold", fill: ink)[转录，], anchor: "center")
  draw.content(P(190, 375), text(size: 9.1pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  // 失活阻遏蛋白（橙色）
  draw.line(P(85, 410), P(110, 395), P(125, 405), P(150, 395), P(165, 420), P(140, 440), P(100, 442), close: true, fill: orange, stroke: 1pt)
  draw.content(P(145, 468), text(size: 8.73pt, weight: "bold", fill: ink)[非活性阻遏物], anchor: "center")
  draw.content(P(145, 498), text(size: 8.73pt, weight: "bold", fill: ink)[蛋白质], anchor: "center")
  // 向下大箭头 + mRNA
  for x in (718, 745, 772, 799, 826) {
    draw.line(P(x, 305), P(x, 345), stroke: 4pt)
    draw.line(P(x - 9, 335), P(x, 348), P(x + 9, 335), stroke: 4pt)
  }
  draw.content(P(860, 320), text(size: 10.19pt, weight: "bold", fill: ink)[活性mRNA], anchor: "center")
  draw.content(P(860, 352), text(size: 10.19pt, weight: "bold", fill: ink)[转录], anchor: "center")
  // mRNA 行
  draw.content(P(495, 412), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.line(P(520, 390), P(940, 390), stroke: 1.2pt)
  for (x0, x1, c, lab) in ((520, 585, yellow, "1"), (585, 680, magenta, "2"), (680, 760, cyan, "3"), (760, 830, blue, "4"), (830, 905, navy, "5")) {
    draw.rect(P(x0, 393), P(x1, 428), fill: c, stroke: 1.2pt)
    draw.content(P((x0 + x1) / 2, 410), text(size: 8.73pt, weight: "bold", fill: ink, lab), anchor: "center")
  }
  draw.content(P(955, 412), text(size: 8.73pt, weight: "bold", fill: ink)[3’], anchor: "center")
  // translation 标签与花括号
  draw.content(P(720, 470), text(size: 10.19pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  draw.line(P(525, 445), P(525, 465), P(620, 465), P(595, 485), stroke: 2pt)
  draw.line(P(905, 445), P(905, 465), P(785, 465), P(755, 485), stroke: 2pt)
  draw.line(P(620, 465), P(700, 545), stroke: 2.4pt)
  draw.line(P(690, 545), P(708, 548), P(698, 532), stroke: 2.4pt)
  draw.line(P(735, 465), P(660, 555), stroke: 2.4pt)
  draw.line(P(652, 545), P(656, 560), P(672, 548), stroke: 2.4pt)
  // 酶产物（4,5）、3、酶 2、酶 1
  draw.line(P(400, 585), P(420, 570), P(445, 580), P(460, 605), P(445, 635), P(420, 625), P(405, 610), close: true, fill: rgb("#F0F0F0"), stroke: 1.6pt)
  draw.content(P(418, 602), text(size: 8.73pt, weight: "bold", fill: ink)[4’], anchor: "center")
  draw.line(P(462, 580), P(490, 572), P(510, 590), P(505, 620), P(480, 635), P(465, 610), close: true, fill: rgb("#F0F0F0"), stroke: 1.6pt)
  draw.content(P(482, 603), text(size: 8.73pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.line(P(570, 605), P(590, 585), P(615, 595), P(625, 620), P(600, 640), P(580, 635), close: true, fill: rgb("#F0F0F0"), stroke: 1.6pt)
  draw.content(P(597, 620), text(size: 9.46pt, weight: "bold", fill: ink)[3’], anchor: "center")
  draw.content(P(740, 570), text(size: 12.37pt, weight: "bold", fill: ink)[1’], anchor: "center")
  draw.line(P(725, 590), P(745, 585), P(760, 605), P(750, 635), P(725, 640), P(705, 620), close: true, fill: rgb("#F0F0F0"), stroke: 1.6pt)
  draw.content(P(740, 625), text(size: 10.19pt, weight: "bold", fill: ink)[2’], anchor: "center")
  // 反应箭头 A → B → C 及酶
  draw.content(P(375, 700), text(size: 12.37pt, weight: "bold", fill: ink)[A], anchor: "center")
  draw.line(P(395, 695), P(490, 695), stroke: 2.4pt)
  draw.line(P(478, 686), P(492, 695), P(478, 704), stroke: 2.4pt)
  draw.content(P(465, 665), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[酶1], anchor: "center")
  draw.content(P(530, 700), text(size: 12.37pt, weight: "bold", fill: ink)[B], anchor: "center")
  draw.line(P(550, 695), P(640, 695), stroke: 2.4pt)
  draw.line(P(628, 686), P(642, 695), P(628, 704), stroke: 2.4pt)
  draw.content(P(595, 655), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[酶 2], anchor: "center")
  draw.content(P(685, 700), text(size: 12.37pt, weight: "bold", fill: ink)[C], anchor: "center")
  draw.line(P(705, 695), P(800, 695), stroke: 2.4pt)
  draw.line(P(788, 686), P(802, 695), P(788, 704), stroke: 2.4pt)
  draw.content(P(778, 668), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[酶 3], anchor: "center")
  // 色氨酸（深蓝灰六边形/二聚体）
  for (x, y) in ((900, 655), (930, 665), (915, 695), (945, 705), (935, 735), (960, 745)) {
    draw.line(P(x - 12, y), P(x, y - 12), P(x + 12, y), P(x, y + 12), close: true, fill: rgb("#4A5A70"), stroke: none)
  }
  draw.content(P(880, 785), text(size: 10.92pt, weight: "bold", style: "italic", fill: ink)[trp（色氨酸）], anchor: "center")
})
