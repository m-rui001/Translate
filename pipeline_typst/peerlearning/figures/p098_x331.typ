// 原图 p098_x331.jpeg：样本 B 与 C 每次判断所提供论点数量的相对频率（黑底条形图）
#set page(width: 15cm, height: 15 * 321 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.4pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 321
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

// 每组柱子：(x0, x1, 顶部 y, 百分比文字)；柱底统一在 y=320
#let barsB = (
  (1, 42, 81, "26.2%"),
  (50, 90, 111, "22.9%"),
  (97, 139, 129, "21.0%"),
  (145, 187, 155, "18.1%"),
  (194, 234, 264, "6.2%"),
  (243, 282, 268, "5.7%"),
)
#let barsC = (
  (373, 409, 290, "4.9%"),
  (416, 455, 150, "27.1%"),
  (461, 499, 111, "33.3%"),
  (507, 543, 177, "22.9%"),
  (551, 588, 273, "7.6%"),
  (595, 633, 304, "2.8%"),
  (638, 676, 312, "1.4%"),
)

#context canvas({
  // 黑色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: black, stroke: none)

  // 两个子图标题（带圆角细边框）与副标题
  draw.content(P(142, 10), text(size: 8.8pt, fill: white, "样本 B"), anchor: "center")
  draw.rect(P(106, 1), P(178, 19), radius: 3 * u, stroke: 0.45pt + luma(160), fill: none)
  draw.content(P(142, 38), text(size: 7.3pt, weight: "bold", fill: white, "每次判断的论点数"), anchor: "center")
  draw.content(P(502, 10), text(size: 8.8pt, fill: white, "样本 C"), anchor: "center")
  draw.rect(P(466, 1), P(539, 19), radius: 3 * u, stroke: 0.45pt + luma(160), fill: none)
  draw.content(P(502, 38), text(size: 7.3pt, weight: "bold", fill: white, "每次判断的论点数"), anchor: "center")

  // 第一组：Sample B
  for (i, b) in barsB.enumerate() {
    let (x0, x1, ytop, pct) = b
    let cx = (x0 + x1) / 2
    draw.rect(P(x0, ytop), P(x1, 320), fill: rgb("#606060"), stroke: none)
    draw.content(P(cx, ytop + 6.5), text(size: 6.0pt, fill: white, pct), anchor: "center")
    draw.content(P(cx, 50), text(size: 6.4pt, weight: "bold", fill: white, str(i)), anchor: "center")
  }
  // 第二组：Sample C：横轴刻度 0–7（7 无柱）
  for i in range(0, 8) {
    let cx = 346 + i * 44.7
    draw.content(P(cx, 50), text(size: 6.4pt, weight: "bold", fill: white, str(i)), anchor: "center")
  }
  for (i, b) in barsC.enumerate() {
    let (x0, x1, ytop, pct) = b
    let cx = (x0 + x1) / 2
    draw.rect(P(x0, ytop), P(x1, 320), fill: rgb("#606060"), stroke: none)
    draw.content(P(cx, ytop + 6.5), text(size: 6.0pt, fill: white, pct), anchor: "center")
  }
})
