// 图 4.4：黑腹果蝇 X 染色体和 4 号染色体的染色体范围标记（免疫染色显微照片 + 中文标注层）
// POF（红色）标记 4 号染色体；Msl3（绿色）标记 X 染色体；蓝色为 DNA。
#set page(width: 13cm, height: (13 * 545 / 997) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 545
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)

#place(top + left, image("fig_4_4.png", width: 13cm, height: (13 * 487 / 997) * 1cm))

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)

  // 顶部：4 号染色体（POF，红色）
  draw.line(P(700, 62), P(772, 114), stroke: 2.6pt + white)
  draw.line(P(700, 62), P(772, 114), stroke: 1.4pt + rgb("#ff3b30"), mark: (end: "stealth", fill: rgb("#ff3b30")))
  draw.content(P(690, 54), text(size: 8.6pt, weight: "bold", fill: white)[4 号染色体：POF（红色）], anchor: "east")

  // 底部：X 染色体（Msl3，绿色）
  draw.line(P(360, 420), P(452, 400), stroke: 2.6pt + white)
  draw.line(P(360, 420), P(452, 400), stroke: 1.4pt + rgb("#29d36b"), mark: (end: "stealth", fill: rgb("#29d36b")))
  draw.content(P(350, 432), text(size: 8.6pt, weight: "bold", fill: white)[X 染色体：Msl3（绿色）], anchor: "east")

  // 底部图例条
  draw.rect(P(0, 487), P(W, H), fill: rgb("#f6f8fb"), stroke: none)
  draw.line(P(0, 487), P(W, 487), stroke: 0.8pt + rgb("#c5ccd6"))

  draw.circle(P(60, 516), radius: 7 * u, fill: rgb("#e02020"), stroke: none)
  draw.content(P(76, 516), text(size: 8.2pt, fill: rgb("#1a1a1a"))[POF（4 号染色体）], anchor: "west")
  draw.circle(P(320, 516), radius: 7 * u, fill: rgb("#22b455"), stroke: none)
  draw.content(P(336, 516), text(size: 8.2pt, fill: rgb("#1a1a1a"))[Msl3（X 染色体）], anchor: "west")
  draw.circle(P(580, 516), radius: 7 * u, fill: rgb("#2b6cb0"), stroke: none)
  draw.content(P(596, 516), text(size: 8.2pt, fill: rgb("#1a1a1a"))[DNA（蓝色）], anchor: "west")
  draw.content(P(962, 516), text(size: 8.2pt, fill: rgb("#555555"))[雄性唾液腺多线染色体], anchor: "east")
})
