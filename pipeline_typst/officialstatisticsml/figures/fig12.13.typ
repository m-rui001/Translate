// 图 12.13　URL 检索软件流水线
// 输入企业名称与 ID 列表 → GUriSearcher → Google SERP 种子文件 → RootJuice2 抓取器 →
// 抓取内容 CSV → Apache Solr → UrlScorer → UrlMatchTableGenerator2 与自定义脚本 → 预测 URL 列表。
#set page(width: 15cm, height: 15cm * 836 / 1382, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 836
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let rbox(x1, y1, x2, y2, body) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.5pt + luma(15), radius: 14pt)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 8.4pt, fill: luma(10), body))
}
// 空心粗箭头（水平或竖直，方向由坐标决定）
#let harness(a, b) = {
  // 从 a 指向 b 的空心箭头；a、b 为像素坐标
  if a.at(1) == b.at(1) {
    let y = a.at(1)
    let dir = if b.at(0) > a.at(0) { 1 } else { -1 }
    let x1 = a.at(0)
    let x2 = b.at(0)
    let base = x2 - dir * 34
    let pts = (P(x1, y - 9), P(base, y - 9), P(base, y - 22), P(x2, y), P(base, y + 22), P(base, y + 9), P(x1, y + 9))
    draw.line(..pts, close: true, fill: white, stroke: 1.5pt + luma(15))
  } else {
    let x = a.at(0)
    let dir = if b.at(1) > a.at(1) { 1 } else { -1 }
    let y1 = a.at(1)
    let y2 = b.at(1)
    let base = y2 - dir * 34
    let pts = (P(x - 9, y1), P(x - 9, base), P(x - 22, base), P(x, y2), P(x + 22, base), P(x + 9, base), P(x + 9, y1))
    draw.line(..pts, close: true, fill: white, stroke: 1.5pt + luma(15))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 第 1 行：输入
  rbox(170, 30, 350, 185, [List of names \ and ids of \ enterprises])
  harness((260, 185), (260, 298))

  // 第 2 行
  rbox(170, 300, 340, 460, [GUriSearcher])
  rbox(392, 300, 600, 460, [Seed file with \ Google SERP])
  rbox(650, 300, 830, 460, [RootJuice2 \ (scraper)])
  rbox(882, 300, 1120, 460, [CSV file \ containing \ scraped \ content])
  harness((340, 380), (392, 380))
  harness((600, 380), (650, 380))
  harness((830, 380), (882, 380))

  // CSV → Apache Solr（向下）
  harness((1000, 460), (1000, 560))

  // 第 3 行（从右向左）
  rbox(882, 562, 1120, 722, [Apache Solr])
  rbox(600, 562, 820, 722, [UrlScorer])
  rbox(340, 562, 545, 722, [UrlMatchTable \ Generator2 & \ custom \ Python scripts])
  rbox(70, 562, 260, 722, [List of \ predicted \ URLs])
  harness((882, 642), (820, 642))
  harness((600, 642), (545, 642))
  harness((340, 642), (260, 642))
})
