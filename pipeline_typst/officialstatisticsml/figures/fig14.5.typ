// 图 14.5　抽取结果评估框架（流水线 vs 人工标注的 2×2 混淆矩阵）
// 左上 Input：Research Papers / Labels；中 Evaluation：Fuzzy string matching criteria；
// 右上 Output：Dataset citations / Quality Measures；右下：Hit / Hallucination / Oversight / Missed。
#set page(width: 15cm, height: 15cm * 498 / 1248, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 498
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#let header-box(x, y, w, h, title, lines) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 1.2pt + luma(20))
  draw.rect(P(x, y), P(x + w, y + 28), fill: luma(35), stroke: none)
  draw.content(P(x + 10, y + 14), anchor: "west", text(size: 8.6pt, weight: "bold", fill: white, title))
  for (k, l) in lines.enumerate() {
    draw.content(P(x + 12, y + 46 + k * 22), anchor: "west", text(size: 7.8pt, fill: luma(15), l))
  }
}
// 数据库图标
#let db(x, y, w: 26, h: 30) = {
  draw.rect(P(x, y + 6), P(x + w, y + h - 6), fill: luma(45), stroke: none)
  draw.circle(P(x + w / 2, y + 6), radius: (w / 2) * u, fill: luma(45), stroke: none)
  draw.circle(P(x + w / 2, y + h - 6), radius: (w / 2) * u, fill: luma(45), stroke: none)
  draw.rect(P(x + 0.5, y + 6), P(x + w - 0.5, y + h - 6), fill: luma(45), stroke: none)
  for k in range(2) { draw.line(P(x, y + 12 + k * 8), P(x + w, y + 12 + k * 8), stroke: 0.7pt + luma(150)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  header-box(10, 10, 170, 100, [Input], ([– Research Papers], [– Labels]))
  header-box(255, 10, 230, 100, [Evaluation], ([– Fuzzy string matching], [  criteria]))
  header-box(640, 10, 260, 100, [Output], ([– Dataset citations], [– Quality Measures]))

  // 输入文档图标
  draw.line(P(35, 135), P(235, 135), P(235, 355), P(35, 355), close: true, fill: white, stroke: 1.2pt + luma(20))
  for k in range(14) { draw.line(P(48, 150 + k * 13), P(220, 150 + k * 13), stroke: 0.5pt + luma(150)) }

  // Pipeline 圆角胶囊
  draw.rect(P(265, 195), P(450, 265), fill: rgb("#e9e9e9"), stroke: 1.2pt + luma(20), radius: 35pt)
  draw.content(P(357, 230), text(size: 8.4pt, fill: luma(15))[Pipeline])
  // Manual labelling 圆角胶囊
  draw.rect(P(265, 295), P(450, 365), fill: rgb("#e9e9e9"), stroke: 1.2pt + luma(20), radius: 35pt)
  draw.content(P(357, 330), text(size: 8.4pt, fill: luma(15))[Manual labelling])
  // 输入 → 胶囊 箭头
  draw.line(P(235, 230), P(265, 230), stroke: 1.6pt + luma(25), mark: (end: "stealth"))
  draw.line(P(235, 330), P(265, 330), stroke: 1.6pt + luma(25), mark: (end: "stealth"))
  // 胶囊 → 数据库
  draw.line(P(450, 230), P(480, 230), stroke: 1.6pt + luma(25), mark: (end: "stealth"))
  draw.line(P(450, 330), P(480, 330), stroke: 1.6pt + luma(25), mark: (end: "stealth"))
  db(490, 200); db(490, 250)
  db(490, 300); db(490, 350)

  // 数据库 → 混淆矩阵（箭头/括号）
  draw.line(P(530, 230), P(690, 230), stroke: 1.2pt + luma(25), mark: (end: "stealth"))
  draw.line(P(530, 330), P(610, 330), P(610, 380), P(640, 380), stroke: 1.2pt + luma(25))
  // 大括号示意
  draw.line(P(560, 195), P(580, 195), P(580, 265), P(560, 265), stroke: 1.0pt + luma(30))
  draw.line(P(560, 295), P(580, 295), P(580, 365), P(560, 365), stroke: 1.0pt + luma(30))
  draw.line(P(580, 230), P(605, 230), stroke: 1.0pt + luma(30))

  // 2×2 混淆矩阵
  let mx = 690
  let my = 180
  let cw = 145
  let ch = 95
  // 列标题
  draw.content(P(mx + cw * 0.5, my - 18), text(size: 8.2pt, fill: luma(15))[Missed])
  draw.content(P(mx + cw * 1.5, my - 18), text(size: 8.2pt, fill: luma(15))[Identified])
  // 行标题
  draw.content(P(mx - 35, my + ch * 0.5), text(size: 8.2pt, fill: luma(15))[Incorrect])
  draw.content(P(mx - 28, my + ch * 1.5), text(size: 8.2pt, fill: luma(15))[Correct])
  // 四格
  draw.rect(P(mx, my), P(mx + cw, my + ch), fill: rgb("#dcdcdc"), stroke: 1.2pt + luma(20))
  draw.rect(P(mx + cw, my), P(mx + 2 * cw, my + ch), fill: rgb("#c8c8c8"), stroke: 1.2pt + luma(20))
  draw.rect(P(mx, my + ch), P(mx + cw, my + 2 * ch), fill: rgb("#d2d2d2"), stroke: 1.2pt + luma(20))
  draw.rect(P(mx + cw, my + ch), P(mx + 2 * cw, my + 2 * ch), fill: rgb("#9a9a9a"), stroke: 1.2pt + luma(20))
  draw.content(P(mx + cw * 1.5, my + ch * 0.5), text(size: 8.2pt, weight: "bold", fill: luma(15))[Hallucination])
  draw.content(P(mx + cw * 0.5, my + ch * 1.5), text(size: 8.2pt, weight: "bold", fill: luma(15))[Oversight])
  draw.content(P(mx + cw * 1.5, my + ch * 1.5), text(size: 8.2pt, weight: "bold", fill: luma(15))[Hit])
})
