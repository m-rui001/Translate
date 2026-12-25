// 图 12.24　经济情绪指数数据处理流水线
// Public Stream → Sample filtered → Sentiment Scoring → Daily Index；
// 上方输入：Second level filter、Italian Sentiment Lexicon；下方操作：Collect daily sample、Identify sentiment、Compute daily value。
#set page(width: 15cm, height: 15cm * 458 / 1379, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1379
#let H = 458
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let blue = rgb("#2f6fa8")
#let stepbox(x1, y1, x2, y2, title, icon: "chat") = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.6pt + blue, radius: 14pt)
  // 左侧图标
  let ix = x1 + 55
  let iy = (y1 + y2) / 2
  if icon == "chat" {
    draw.rect(P(ix - 24, iy - 20), P(ix + 24, iy + 14), fill: white, stroke: 1.6pt + blue, radius: 3pt)
    draw.line(P(ix - 10, iy + 14), P(ix - 14, iy + 26), P(ix + 4, iy + 14), stroke: 1.6pt + blue)
    draw.line(P(ix - 12, iy - 8), P(ix + 12, iy - 8), stroke: 1.2pt + blue)
    draw.line(P(ix - 12, iy + 2), P(ix + 4, iy + 2), stroke: 1.2pt + blue)
  } else if icon == "funnel" {
    draw.line(P(ix - 26, iy - 22), P(ix + 26, iy - 22), P(ix + 8, iy + 2), P(ix + 8, iy + 24), P(ix - 22, iy + 24), P(ix - 22, iy + 2), close: true, fill: white, stroke: 1.6pt + blue)
  } else if icon == "gauge" {
    for a in range(7) {
      let ang = 180deg + a * 30deg
      let c = if a < 3 { rgb("#3a9a5c") } else if a < 5 { rgb("#e6b23a") } else { rgb("#c03a3a") }
      draw.line(P(ix + 26 * calc.cos(ang), iy + 12 - 26 * calc.sin(ang)), P(ix + 36 * calc.cos(ang), iy + 12 - 36 * calc.sin(ang)), stroke: 3pt + c)
    }
    draw.line(P(ix, iy + 12), P(ix + 20, iy - 12), stroke: 1.6pt + luma(20))
    draw.circle(P(ix, iy + 12), radius: 5 * u, fill: luma(20), stroke: none)
  } else if icon == "chart" {
    draw.line(P(ix - 26, iy - 24), P(ix - 26, iy + 22), P(ix + 28, iy + 22), stroke: 1.4pt + luma(20))
    let pts = ((ix - 22, iy + 6), (ix - 10, iy - 12), (ix, iy + 2), (ix + 12, iy - 18), (ix + 24, iy - 2))
    for i in range(1, pts.len()) { draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: 1.4pt + luma(20)) }
  }
  draw.content(P(x1 + 100 + (x2 - x1 - 100) / 2, iy), text(size: 8.2pt, weight: "bold", fill: blue, title))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主流水线四步
  stepbox(28, 205, 245, 330, [Public \ Stream], icon: "chat")
  stepbox(330, 205, 575, 330, [Sample \ filtered], icon: "funnel")
  stepbox(680, 205, 1035, 330, [Sentiment \ Scoring], icon: "gauge")
  stepbox(1100, 205, 1335, 330, [Daily \ Index], icon: "chart")

  // 步骤之间的粗箭头
  for (xa, xb) in ((253, 322), (585, 672)) {
    let y = 268
    let pts = (P(xa, y - 10), P(xb - 28, y - 10), P(xb - 28, y - 22), P(xb, y), P(xb - 28, y + 22), P(xb - 28, y + 10), P(xa, y + 10))
    draw.line(..pts, close: true, fill: blue, stroke: none)
  }
  // 最后一个箭头带橙边（原图为蓝色）
  let y = 268
  let pts = (P(1043, y - 10), P(1072, y - 10), P(1072, y - 22), P(1100, y), P(1072, y + 22), P(1072, y + 10), P(1043, y + 10))
  draw.line(..pts, close: true, fill: blue, stroke: none)

  // 上方：Second level filter（文档图标）
  draw.content(P(345, 62), text(size: 8.4pt, weight: "bold", fill: blue)[Second level \ filter])
  draw.rect(P(520, 30), P(560, 92), fill: white, stroke: 1.4pt + luma(45))
  // 文字行
  for k in range(4) { draw.line(P(528, 44 + k * 10), P(552, 44 + k * 10), stroke: 1.0pt + luma(80)) }
  // 橙色向下箭头
  draw.line(P(540, 100), P(540, 150), stroke: 3pt + rgb("#e08a2e"), mark: (end: "stealth"))
  // 下方文字 Collect daily sample
  draw.content(P(450, 375), text(size: 8.2pt, weight: "bold", fill: blue)[Collect daily \ sample])
  draw.line(P(450, 350), P(450, 340), stroke: 3pt + rgb("#e08a2e"), mark: (end: "stealth"))

  // 上方：Italian Sentiment Lexicon（书本图标）
  draw.content(P(1080, 62), text(size: 8.4pt, weight: "bold", fill: blue)[Italian \ Sentiment \ Lexicon])
  draw.rect(P(930, 35), P(985, 95), fill: white, stroke: 1.6pt + rgb("#3a4a9a"))
  draw.line(P(957, 35), P(957, 95), stroke: 1.4pt + rgb("#3a4a9a"))
  for k in range(3) { draw.line(P(938, 48 + k * 12), P(952, 48 + k * 12), stroke: 1.0pt + rgb("#3a4a9a")); draw.line(P(962, 48 + k * 12), P(978, 48 + k * 12), stroke: 1.0pt + rgb("#3a4a9a")) }
  draw.line(P(870, 102), P(870, 150), stroke: 3pt + rgb("#e08a2e"), mark: (end: "stealth"))
  // 下方 Identify sentiment
  draw.content(P(860, 375), text(size: 8.2pt, weight: "bold", fill: blue)[Identify \ sentiment])
  draw.line(P(875, 350), P(875, 340), stroke: 3pt + rgb("#e08a2e"), mark: (end: "stealth"))

  // 下方 Compute daily value
  draw.content(P(1210, 385), text(size: 8.2pt, weight: "bold", fill: blue)[Compute \ daily value])
  draw.line(P(1210, 355), P(1210, 340), stroke: 3pt + rgb("#e08a2e"), mark: (end: "stealth"))
})
