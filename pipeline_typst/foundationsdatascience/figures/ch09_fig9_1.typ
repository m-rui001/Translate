// 图 9.1：三角形域内的三类样本簇（上方空心圆、左下空心方块、右下实心圆）与三个红色角点
#set page(width: 13cm, height: 11.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 980.0
#let PH = 834.0
#let u = 13cm / PW
#let P(x, y) = (x * u, -y * u)

// 三种标记
#let open-c(x, y) = draw.circle(P(x, y), radius: 10 * u, fill: white, stroke: 1.4pt)
#let open-s(x, y) = draw.rect(P(x - 9, y - 9), P(x + 9, y + 9), fill: white, stroke: 1.4pt)
#let solid-c(x, y) = draw.circle(P(x, y), radius: 11 * u, fill: black)
#let red-c(x, y) = draw.circle(P(x, y), radius: 11 * u, fill: rgb("#e03030"), stroke: rgb("#e03030"))
#let red-s(x, y) = draw.rect(P(x - 9, y - 9), P(x + 9, y + 9), fill: white, stroke: 1.8pt + rgb("#e03030"))

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 三角形边界
  draw.line(P(488, 12), P(20, 828), P(960, 828), close: true, stroke: 1.6pt)

  // 上方空心圆簇
  for p in (
    (480, 70), (515, 105), (545, 115), (520, 150), (440, 130),
    (550, 195), (470, 195), (600, 230), (415, 270), (595, 300),
    (520, 300), (485, 330), (555, 355), (490, 420), (765, 430), (505, 520),
  ) {
    open-c(..p)
  }

  // 左下空心方块簇
  for p in (
    (100, 600), (140, 640), (225, 565), (330, 575), (345, 510),
    (440, 560), (480, 550), (505, 545), (520, 545),
    (80, 680), (145, 690), (70, 745), (50, 640), (58, 720),
  ) {
    open-s(..p)
  }

  // 右下实心圆簇
  for p in (
    (490, 545), (540, 550), (570, 565), (610, 550), (660, 565),
    (700, 660), (750, 650), (640, 600), (785, 685), (775, 750),
    (880, 760), (900, 760), (850, 830), (870, 820), (930, 795),
  ) {
    solid-c(..p)
  }

  // 三个特殊角点（红色）
  red-c(488, 28)
  red-s(42, 748)
  red-c(962, 820)
})
