// 图 12.15　网络抓取流水线
// List of URLs → RootJuice2 抓取器 → 抓取内容 CSV → Apache Solr → T/D 矩阵生成器 →
// Term document matrix → 自定义 ML Python 脚本 → Final results。
#set page(width: 15cm, height: 15cm * 878 / 1382, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 878
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let rbox(x1, y1, x2, y2, body) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.4pt + luma(15), radius: 14pt)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 8.4pt, fill: luma(10), body))
}
// 空心粗箭头（水平或竖直）
#let harrow(x1, y, x2) = {
  let dir = if x2 > x1 { 1 } else { -1 }
  let tip = x2
  let base = x2 - dir * 30
  let pts = (
    P(x1, y - 8), P(base, y - 8), P(base, y - 20), P(tip, y),
    P(base, y + 20), P(base, y + 8), P(x1, y + 8),
  )
  draw.line(..pts, close: true, fill: white, stroke: 1.4pt + luma(15))
}
#let varrow(x, y1, y2) = {
  let dir = if y2 > y1 { 1 } else { -1 }
  let tip = y2
  let base = y2 - dir * 30
  let pts = (
    P(x - 8, y1), P(x - 8, base), P(x - 20, base), P(x, tip),
    P(x + 20, base), P(x + 8, base), P(x + 8, y1),
  )
  draw.line(..pts, close: true, fill: white, stroke: 1.4pt + luma(15))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左上：List of URLs
  rbox(20, 125, 195, 305, [List of \ URLs])
  varrow(108, 305, 405)

  // 第二行（向右）
  rbox(20, 405, 195, 545, [RootJuice2 \ (scraper)])
  harrow(195, 475, 268)
  rbox(270, 405, 448, 545, [CSV file \ containing \ scraped \ content])
  harrow(448, 475, 530)
  rbox(532, 405, 700, 545, [Apache Solr])
  harrow(700, 475, 780)
  rbox(782, 405, 975, 545, [T/D Matrix \ generator])

  // 向下箭头到 Term document matrix
  varrow(878, 545, 620)

  // 第三行（向左）
  rbox(782, 620, 975, 760, [Term \ document \ matrix])
  harrow(782, 690, 700)
  rbox(520, 620, 700, 760, [Custom ML \ Python \ scripts])
  harrow(520, 690, 440)
  rbox(260, 620, 440, 760, [Final results])
})
