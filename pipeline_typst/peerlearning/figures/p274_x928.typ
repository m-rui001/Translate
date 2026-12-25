// 原图 p274_x928.jpeg：序贯探索性设计两阶段流程图（黑底灰框）
#set page(width: 15cm, height: 15 * 333 / 680 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 5.6pt, fill: luma(220))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 680
#let H = 333
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

// 八个阶段框：(x0, x1, 框内文字, Procedures 行列表, Products 行列表)
#let cols = (
  (0, 52, [质性 \ 数据收集], ([目的性], [抽样], [半结构化], [访谈], [面对面], [(N=13)]), ([访谈], [转录稿])),
  (85, 137, [质性 \ 数据分析], ([编码 +], [主题分析]), ([关于主题的], [描述性数据])),
  (174, 228, [质性 \ 数据结果], (), ()),
  (264, 316, [调查工具 \ 开发], ([同伴反馈], [取向量表], [开发]), ([4 个主题的], [66 个题项], [同伴反馈], [取向])),
  (351, 408, [量化 \ 数据收集], ([LimeSurvey], [在线调查], [(N=148)]), ()),
  (444, 498, [量化 \ 数据分析], ([探索性], [因子分析]), ([因子结构], [及潜在], [题项])),
  (533, 586, [量化 \ 数据结果], (), ()),
  (623, 679, [解释], ([质性与量化], [结果的解释], [与说明]), ([同伴反馈], [取向讨论], [+ 未来研究], [启示])),
)

// 逐行绘制小字说明（行高 13.5 px）
#let lines-at(x, y, rows) = {
  for (i, r) in rows.enumerate() {
    draw.content(P(x, y + i * 13.5), text(size: 5.5pt, fill: luma(225), r), anchor: "north")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: black, stroke: none)

  // 两阶段标题
  draw.content(P(160, 6), text(size: 5.6pt, fill: luma(230), "阶段一"), anchor: "center")
  draw.content(P(520, 6), text(size: 5.6pt, fill: luma(230), "阶段二"), anchor: "center")

  // 阶段框与箭头
  for (i, c) in cols.enumerate() {
    let (x0, x1, title, _, _) = c
    draw.rect(P(x0, 24), P(x1, 81), fill: luma(145), stroke: 0.9pt + luma(210))
    draw.content(P((x0 + x1) / 2, 52.5), text(size: 5.6pt, fill: black, title), anchor: "center")
    if i < 7 {
      let nx0 = cols.at(i + 1).at(0)
      draw.line(P(x1 + 3, 52), P(nx0 - 3, 52), stroke: 1pt + luma(220), mark: (end: "stealth", scale: 0.45, fill: luma(220)))
    }
  }

  // 各列 Procedures / Products 文本
  for (i, c) in cols.enumerate() {
    let (x0, x1, _, procs, prods) = c
    let cx = (x0 + x1) / 2
    if procs.len() > 0 {
      draw.content(P(cx, 96), text(size: 5.8pt, weight: "bold", fill: luma(235), "程序"), anchor: "north")
      lines-at(cx, 111, procs)
    }
    if prods.len() > 0 {
      let yp = if procs.len() == 0 { 96 } else { 111 + procs.len() * 13.5 + 9 }
      draw.content(P(cx, yp), text(size: 5.8pt, weight: "bold", fill: luma(235), "成果"), anchor: "north")
      lines-at(cx, yp + 15, prods)
    }
  }
})
