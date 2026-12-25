// 图 12.23　情感分析技术的层次结构
// Sentiment Analysis 下分 Machine Learning（Supervised → Classification / Regression；
// Unsupervised → Clustering / Association）、Lexicon（Dictionary / Corpus）与 Hybrid。
#set page(width: 15cm, height: 15cm * 534 / 1324, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1324
#let H = 534
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let node(x1, y1, x2, y2, body, fill: white, size: 8.2pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: 1.0pt + luma(45))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: size, fill: luma(15), body))
}
#let vline(x, y1, y2) = draw.line(P(x, y1), P(x, y2), stroke: 0.9pt + luma(55))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶层：Sentiment Analysis
  node(560, 25, 950, 80, [Sentiment Analysis], fill: white, size: 9pt)
  // 一级分支横线
  let l1y = 130
  vline(755, 80, l1y)
  draw.line(P(270, l1y), P(1220, l1y), stroke: 0.9pt + luma(55))
  for x in (270, 755, 1000) { vline(x, l1y, 170) }

  // 一级节点
  node(130, 170, 450, 225, [Machine Learning], fill: rgb("#f7ded4"), size: 8.6pt)
  node(650, 170, 860, 225, [Lexicon], fill: rgb("#e1e6fb"), size: 8.6pt)
  node(930, 170, 1180, 225, [Hybrid], fill: rgb("#d9efd2"), size: 8.6pt)

  // Machine Learning 分支
  let l2y = 290
  vline(290, 225, l2y)
  draw.line(P(200, l2y), P(520, l2y), stroke: 0.9pt + luma(55))
  for x in (200, 520) { vline(x, l2y, 325) }
  node(120, 325, 330, 380, [Supervised], fill: rgb("#f9e6df"), size: 8.4pt)
  node(385, 325, 555, 380, [Unsupervised], fill: rgb("#f9e6df"), size: 8.4pt)

  // Supervised 分支
  let l3y = 435
  vline(225, 380, l3y)
  draw.line(P(120, l3y), P(340, l3y), stroke: 0.9pt + luma(55))
  for x in (120, 340) { vline(x, l3y, 470) }
  node(30, 470, 215, 520, [Classification], fill: rgb("#f8ece8"), size: 8.0pt)
  node(240, 470, 410, 520, [Regression], fill: rgb("#f8ece8"), size: 8.0pt)

  // Unsupervised 分支
  vline(470, 380, l3y)
  draw.line(P(430, l3y), P(760, l3y), stroke: 0.9pt + luma(55))
  for x in (490, 680) { vline(x, l3y, 470) }
  node(400, 470, 580, 520, [Clustering], fill: rgb("#f8ece8"), size: 8.0pt)
  node(600, 470, 770, 520, [Association], fill: rgb("#f8ece8"), size: 8.0pt)

  // Lexicon 分支
  vline(755, 225, l2y)
  draw.line(P(650, l2y), P(880, l2y), stroke: 0.9pt + luma(55))
  for x in (650, 880) { vline(x, l2y, 325) }
  node(560, 325, 720, 380, [Dictionary], fill: rgb("#e6ebfb"), size: 8.4pt)
  node(800, 325, 960, 380, [Corpus], fill: rgb("#e6ebfb"), size: 8.4pt)
})
