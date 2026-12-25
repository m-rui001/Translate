// 原图 p100_x338.jpeg：按条件估计的每次判断平均论点数量（分组柱状图）
#set page(width: 15cm, height: 15 * 330 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7pt, fill: luma(35))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 330
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#e33a32")
#let blue = rgb("#3f85ba")

// 每根柱：(x0, x1, 顶部 y)
#let barsB = (
  (1, 49, 230), (51, 98, 230),
  (111, 158, 267), (160, 208, 242),
  (220, 268, 230), (270, 318, 230),
)
#let barsC = (
  (362, 410, 77), (412, 459, 120),
  (472, 519, 187), (521, 569, 187),
  (581, 629, 181), (631, 679, 218),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个子图标题与外框
  draw.content(P(142, 10), text(size: 10pt, fill: luma(35), "样本 B"), anchor: "center")
  draw.rect(P(106, 0), P(178, 20), radius: 4 * u, stroke: 0.5pt + luma(150), fill: none)
  draw.content(P(501, 10), text(size: 10pt, fill: luma(35), "样本 C"), anchor: "center")
  draw.rect(P(465, 0), P(538, 20), radius: 4 * u, stroke: 0.5pt + luma(150), fill: none)

  // 类别表头
  for (t, x) in (("总计", 50), ("正面", 159), ("负面", 269), ("总计", 386), ("正面", 495), ("负面", 604)) {
    draw.content(P(x, 43), text(size: 7pt, weight: "bold", fill: luma(30), t), anchor: "center")
  }

  // Sample B 三组柱与数值标注
  for (i, b) in barsB.enumerate() {
    let (x0, x1, yt) = b
    let col = if calc.rem(i, 2) == 0 { red } else { blue }
    draw.rect(P(x0, yt), P(x1, 290), fill: col, stroke: none)
  }
  // 数值：相等时在双柱中央标一次
  draw.content(P(50, 222), text(size: 7.4pt, fill: luma(25), "1"), anchor: "center")
  draw.content(P(135, 259), text(size: 7.4pt, fill: luma(25), "0.4"), anchor: "center")
  draw.content(P(184, 234), text(size: 7.4pt, fill: luma(25), "0.8"), anchor: "center")
  draw.content(P(269, 222), text(size: 7.4pt, fill: luma(25), "1"), anchor: "center")

  // Sample C 三组柱与数值标注
  for (i, b) in barsC.enumerate() {
    let (x0, x1, yt) = b
    let col = if calc.rem(i, 2) == 0 { red } else { blue }
    draw.rect(P(x0, yt), P(x1, 290), fill: col, stroke: none)
  }
  draw.content(P(386, 69), text(size: 7.4pt, fill: luma(25), "3.5"), anchor: "center")
  draw.content(P(436, 112), text(size: 7.4pt, fill: luma(25), "2.8"), anchor: "center")
  draw.content(P(496, 179), text(size: 7.4pt, fill: luma(25), "1.7"), anchor: "center")
  draw.content(P(605, 173), text(size: 7.4pt, fill: luma(25), "1.8"), anchor: "center")
  draw.content(P(655, 210), text(size: 7.4pt, fill: luma(25), "1.2"), anchor: "center")

  // 图例
  draw.rect(P(0, 317), P(12, 329), fill: red, stroke: none)
  draw.content(P(16, 323), text(size: 6.8pt, fill: luma(40), "标准条件"), anchor: "west")
  draw.rect(P(78, 317), P(90, 329), fill: blue, stroke: none)
  draw.content(P(94, 323), text(size: 6.8pt, fill: luma(40), "比较条件"), anchor: "west")
})
