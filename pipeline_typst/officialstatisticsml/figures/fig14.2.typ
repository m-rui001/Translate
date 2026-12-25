// 图 14.2　从论文语料中抽取文本引用并形成结构化数据，进而支撑数据提供方与应用
// 左框 Input：Corpus of academic papers；中框 Extraction：Text citations into structured data；
// 右框 Value：Novel KPIs for data providers and users（Dataset impact 条形 + Data recommender 图）。
#set page(width: 15cm, height: 15cm * 593 / 1243, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1243
#let H = 593
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 叠放论文图标
#let papers(x, y, n, w, h) = {
  for k in range(n) {
    let ox = x + (n - 1 - k) * 16
    let oy = y + (n - 1 - k) * -12
    draw.line(P(ox, oy), P(ox + w, oy), P(ox + w, oy + h), P(ox, oy + h), close: true, fill: white, stroke: 1.0pt + luma(15))
    draw.line(P(ox + w - 28, oy), P(ox + w, oy), P(ox + w, oy + 28), close: true, fill: luma(30), stroke: none)
  }
}
// 粗右向箭头
#let big-arrow(x1, y, x2) = {
  let w = x2 - x1
  let pts = (P(x1, y - 26), P(x2 - 30, y - 26), P(x2 - 30, y - 58), P(x2, y), P(x2 - 30, y + 58), P(x2 - 30, y + 26), P(x1, y + 26))
  draw.line(..pts, close: true, fill: luma(35), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左框：Input ----------
  draw.rect(P(10, 15), P(330, 455), fill: rgb("#ececec"), stroke: 1.2pt + luma(15))
  draw.content(P(22, 34), anchor: "west", text(size: 7.6pt, weight: "bold", fill: luma(15))[Input: Corpus of academic papers])
  // 叠放论文 + 论文内文字
  papers(40, 120, 3, 150, 200)
  draw.content(P(150, 175), anchor: "west", text(size: 7.0pt, weight: "bold", fill: luma(15))[Paper 1])
  for k in range(3) {
    draw.line(P(115, 200 + k * 14), P(215, 200 + k * 14), stroke: 0.8pt + luma(150))
  }
  draw.content(P(150, 270), anchor: "west", text(size: 6.4pt, style: "italic", fill: luma(20))[… we use the X dataset…])
  big-arrow(302, 260, 392)

  // ---------- 中框：Extraction ----------
  draw.rect(P(392, 15), P(795, 455), fill: rgb("#ececec"), stroke: 1.2pt + luma(15))
  draw.content(P(404, 34), anchor: "west", text(size: 7.2pt, weight: "bold", fill: luma(15))[Extraction: Text citations into structured data])
  draw.content(P(455, 88), text(size: 7.6pt, weight: "bold", fill: luma(15))[Paper])
  draw.content(P(520, 88), text(size: 7.6pt, weight: "bold", fill: luma(15))[Data set used])
  // 三行表格
  for k in range(3) {
    let yy = 105 + k * 62
    draw.rect(P(440, yy), P(740, yy + 48), fill: white, stroke: 1.6pt + luma(15), radius: 12pt)
    draw.circle(P(475, yy + 24), radius: 13 * u, fill: none, stroke: 1.6pt + luma(15))
    draw.content(P(475, yy + 24), text(size: 9pt, fill: luma(15))[#(k + 1)])
    draw.content(P(540, yy + 24), text(size: 8pt, fill: luma(15))[#("x" + (if k == 0 { "" } else if k == 1 { "; y" } else { "; y; z" }))])
  }
  big-arrow(760, 250, 850)

  // ---------- 右框：Value ----------
  draw.rect(P(850, 15), P(1230, 455), fill: rgb("#ececec"), stroke: 1.2pt + luma(15))
  draw.content(P(862, 34), anchor: "west", text(size: 6.2pt, weight: "bold", fill: luma(15))[Value: Novel KPIs for data providers and users])
  // Dataset impact 卡片
  draw.rect(P(875, 82), P(1085, 360), fill: white, stroke: 1.6pt + luma(15))
  draw.content(P(888, 100), anchor: "west", text(size: 8.0pt, weight: "bold", fill: luma(15))[Dataset impact])
  // 柱状图
  draw.line(P(915, 265), P(1050, 265), stroke: 1.4pt + luma(15))
  draw.rect(P(935, 140), P(975, 265), fill: luma(35), stroke: none)
  draw.rect(P(995, 200), P(1035, 265), fill: luma(35), stroke: none)
  draw.content(P(955, 288), text(size: 8pt, fill: luma(15))[x])
  draw.content(P(1015, 288), text(size: 8pt, fill: luma(15))[y])
  // Data recommender 卡片
  draw.rect(P(1040, 135), P(1222, 360), fill: white, stroke: 1.6pt + luma(15))
  draw.content(P(1060, 158), anchor: "west", text(size: 7.0pt, weight: "bold", fill: luma(15))[Data recommender])
  // 图节点
  let nodes = ((x: 1100, y: 240, lab: "x"), (x: 1190, y: 320, lab: "y"), (x: 1170, y: 210, lab: "z"))
  draw.line(P(1100, 240), P(1190, 320), stroke: 1.8pt + luma(20))
  draw.line(P(1150, 270), P(1170, 210), stroke: 1.2pt + luma(20))
  draw.line(P(1170, 210), P(1190, 320), stroke: 1.2pt + luma(20))
  for nd in nodes {
    draw.circle(P(nd.x, nd.y), radius: 13 * u, fill: white, stroke: 1.6pt + luma(15))
    draw.content(P(nd.x, nd.y), text(size: 8pt, fill: luma(15), nd.lab))
  }

  // 底部说明
  draw.content(P(560, 492), text(size: 8.6pt, weight: "bold", fill: luma(15))[Scope of this paper])
  draw.content(P(1040, 492), text(size: 8.6pt, weight: "bold", fill: luma(15))[Enabled applications])
})
