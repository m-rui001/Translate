// 原图 p102_x346.jpeg：给予消极反馈时提及各质量方面的平均概率（分组柱状图）
#set page(width: 15cm, height: 15 * 318 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 318
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#e33a32")
#let blue = rgb("#3f85ba")

// 柱：(x0, x1, 顶部 y)
#let barsB = (
  (0, 24, 238), (26, 50, 239),
  (60, 84, 216), (86, 110, 216),
  (120, 144, 209), (146, 169, 209),
  (180, 204, 208), (205, 229, 208),
  (240, 264, 207), (265, 289, 207),
)
#let barsC = (
  (324, 345, 74), (346, 367, 74),
  (376, 397, 176), (398, 419, 175),
  (428, 449, 152), (450, 471, 152),
  (480, 501, 74), (502, 523, 74),
  (532, 552, 270), (554, 575, 270),
  (584, 604, 227), (606, 627, 227),
  (636, 656, 263), (658, 679, 263),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.content(P(142, 10), text(size: 10pt, fill: luma(35), "样本 B"), anchor: "center")
  draw.rect(P(106, 0), P(178, 20), radius: 4 * u, stroke: 0.5pt + luma(150), fill: none)
  draw.content(P(501, 10), text(size: 10pt, fill: luma(35), "样本 C"), anchor: "center")
  draw.rect(P(465, 0), P(538, 20), radius: 4 * u, stroke: 0.5pt + luma(150), fill: none)

  // 类别表头
  let xb = (25, 85, 144, 204, 264)
  let hb = (("内容", 0), ("句法", 1), ("语法", 2), ("拼写", 4))
  for (t, i) in hb {
    draw.content(P(xb.at(i), 52), text(size: 7pt, weight: "bold", fill: luma(30), t), anchor: "center")
  }
  draw.content(P(204, 53), text(size: 7pt, weight: "bold", fill: luma(30))[词汇], anchor: "center")
  let xc = (345, 397, 449, 501, 553, 605, 657)
  let hc = (("内容", 0), ("风格", 2), ("整体", 4), ("长度", 5), ("其他", 6))
  for (t, i) in hc {
    draw.content(P(xc.at(i), 52), text(size: 7pt, weight: "bold", fill: luma(30), t), anchor: "center")
  }
  draw.content(P(397, 53), text(size: 7pt, weight: "bold", fill: luma(30))[解读], anchor: "center")
  draw.content(P(501, 53), text(size: 7pt, weight: "bold", fill: luma(30))[语言运用], anchor: "center")

  // 柱体
  for (i, b) in barsB.enumerate() {
    let (x0, x1, yt) = b
    draw.rect(P(x0, yt), P(x1, 277), fill: if calc.rem(i, 2) == 0 { red } else { blue }, stroke: none)
  }
  for (i, b) in barsC.enumerate() {
    let (x0, x1, yt) = b
    draw.rect(P(x0, yt), P(x1, 277), fill: if calc.rem(i, 2) == 0 { red } else { blue }, stroke: none)
  }

  // Sample B 数值标注
  draw.content(P(25, 230), text(size: 7.2pt, fill: luma(25), "9.6"), anchor: "center")
  draw.content(P(85, 208), text(size: 7.2pt, fill: luma(25), "14.9"), anchor: "center")
  draw.content(P(144, 201), text(size: 7.2pt, fill: luma(25), "16.5"), anchor: "center")
  draw.content(P(204, 200), text(size: 7.2pt, fill: luma(25), "16.7"), anchor: "center")
  draw.content(P(264, 199), text(size: 7.2pt, fill: luma(25), "17.1"), anchor: "center")

  // Sample C 数值标注
  draw.content(P(345, 66), text(size: 7.2pt, fill: luma(25), "50"), anchor: "center")
  draw.content(P(397, 167), text(size: 7.2pt, fill: luma(25), "25.4"), anchor: "center")
  draw.content(P(449, 144), text(size: 7.2pt, fill: luma(25), "31"), anchor: "center")
  draw.content(P(501, 66), text(size: 7.2pt, fill: luma(25), "50"), anchor: "center")
  draw.content(P(553, 262), text(size: 7.2pt, fill: luma(25), "2.3"), anchor: "center")
  draw.content(P(605, 219), text(size: 7.2pt, fill: luma(25), "12.9"), anchor: "center")
  draw.content(P(657, 255), text(size: 7.2pt, fill: luma(25), "4"), anchor: "center")

  // 图例
  draw.rect(P(2, 305), P(14, 317), fill: red, stroke: none)
  draw.content(P(18, 311), text(size: 6.8pt, fill: luma(40), "标准条件"), anchor: "west")
  draw.rect(P(88, 305), P(100, 317), fill: blue, stroke: none)
  draw.content(P(104, 311), text(size: 6.8pt, fill: luma(40), "比较条件"), anchor: "west")
})
