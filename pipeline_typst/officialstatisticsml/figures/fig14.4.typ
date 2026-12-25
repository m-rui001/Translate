// 图 14.4　数据集引用抽取流水线（Dataset Citation Extraction Pipeline）
// 输入 Research Papers → Split → Filter → Prompt → Ask → Consolidate → 输出 Dataset citations；
// 各阶段用图标与编号方块表示。
#set page(width: 15cm, height: 15cm * 517 / 1248, margin: 0pt)
#set text(font: ("Calibri", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 517
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 文档小图标
#let doc(x, y, w: 36, h: 46, dashed: false) = {
  draw.line(P(x, y), P(x + w, y), P(x + w, y + h), P(x, y + h), close: true, fill: white, stroke: 1.2pt + luma(20), ..if dashed { (dash: (2pt, 2pt)) } else { (:) })
  // 折角
  draw.line(P(x + w - 12, y), P(x + w - 12, y + 12), P(x + w, y + 12), stroke: 1.0pt + luma(20))
}
// 数据库圆柱
#let db(x, y, w: 34, h: 40) = {
  draw.rect(P(x, y + 7), P(x + w, y + h - 7), fill: luma(40), stroke: none)
  draw.circle(P(x + w / 2, y + 7), radius: (w / 2) * u, fill: luma(40), stroke: none)
  draw.circle(P(x + w / 2, y + h - 7), radius: (w / 2) * u, fill: luma(40), stroke: none)
  draw.rect(P(x + 0.5, y + 7), P(x + w - 0.5, y + h - 7), fill: luma(40), stroke: none)
  for k in range(2) {
    draw.line(P(x, y + 15 + k * 10), P(x + w, y + 15 + k * 10), stroke: 0.8pt + luma(150))
  }
}
#let tag(n, label, x) = {
  draw.rect(P(x, 400), P(x + 34, 434), fill: luma(40), stroke: none)
  draw.content(P(x + 17, 417), text(size: 9pt, weight: "bold", fill: white)[#n])
  draw.rect(P(x + 40, 404), P(x + 150, 430), fill: luma(55), stroke: none)
  draw.content(P(x + 95, 417), text(size: 7.4pt, weight: "bold", fill: white)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部 Input / Output 标题块
  draw.rect(P(8, 8), P(240, 68), fill: white, stroke: 1.2pt + luma(20))
  draw.rect(P(8, 8), P(240, 34), fill: luma(35), stroke: none)
  draw.content(P(18, 21), anchor: "west", text(size: 8.4pt, weight: "bold", fill: white)[Input])
  draw.content(P(18, 51), anchor: "west", text(size: 8.0pt, fill: luma(15))[Research Papers])
  draw.rect(P(1010, 8), P(1240, 68), fill: white, stroke: 1.2pt + luma(20))
  draw.rect(P(1010, 8), P(1240, 34), fill: luma(35), stroke: none)
  draw.content(P(1020, 21), anchor: "west", text(size: 8.4pt, weight: "bold", fill: white)[Output])
  draw.content(P(1020, 51), anchor: "west", text(size: 8.0pt, fill: luma(15))[Dataset citations])
  draw.content(P(590, 40), text(size: 9.4pt, weight: "bold", fill: luma(20))[Dataset Citation Extraction Pipeline])

  // 大圆角流水线背景
  draw.rect(P(300, 100), P(1150, 350), fill: rgb("#f0f0f0"), stroke: 0.8pt + luma(170), radius: 100pt)

  // Input 论文 → 流水线箭头
  draw.line(P(145, 230), P(215, 230), stroke: 3.0pt + rgb("#3a3a3a"), mark: (end: "stealth"))

  // 阶段 1：Split（叠放文档）
  let dx = 320
  for k in range(4) {
    doc(dx + k * 18, 150 + k * 12, w: 36, h: 46)
  }
  draw.line(P(430, 230), P(465, 230), stroke: 2.4pt + luma(35), mark: (end: "stealth"))

  // 阶段 2：Filter（虚线文档）
  for k in range(4) {
    doc(490 + k * 14, 140 + k * 10, w: 34, h: 44, dashed: k < 3)
  }
  draw.line(P(590, 230), P(625, 230), stroke: 2.4pt + luma(35), mark: (end: "stealth"))

  // 阶段 3：Prompt（三个方括号图标）
  for k in range(3) {
    let yy = 135 + k * 45
    draw.content(P(670, yy), text(size: 16pt, fill: luma(20))[#raw("[")])
    draw.rect(P(692, yy - 14), P(716, yy + 14), fill: white, stroke: 1.0pt + luma(20))
    draw.content(P(730, yy), text(size: 16pt, fill: luma(20))[#raw("]")])
  }
  draw.line(P(750, 230), P(785, 230), stroke: 2.4pt + luma(35), mark: (end: "stealth"))

  // 阶段 4：Ask（LLM + 数据库）
  draw.content(P(812, 138), text(size: 8.0pt, fill: luma(20))[LLM])
  db(840, 155, w: 28, h: 34)
  db(840, 210, w: 28, h: 34)
  db(840, 265, w: 28, h: 34)
  draw.line(P(890, 230), P(925, 230), stroke: 2.4pt + luma(35), mark: (end: "stealth"))

  // 阶段 5：Consolidate（大椭圆）
  draw.circle(P(970, 230), radius: 80 * u, fill: white, stroke: 1.2pt + luma(20))
  draw.circle(P(970, 230), radius: 55 * u, fill: rgb("#f0f0f0"), stroke: none)
  // 大椭圆右 → 输出数据库
  db(1045, 190, w: 34, h: 40)
  db(1070, 235, w: 34, h: 40)
  draw.line(P(1080, 220), P(1230, 220), stroke: 3.0pt + rgb("#3a3a3a"), mark: (end: "stealth"))

  // 阶段编号与名称
  tag(1, [Split], 270)
  tag(2, [Filter], 450)
  tag(3, [Prompt], 630)
  tag(4, [Ask], 800)
  tag(5, [Consolidate], 960)

  // 底部大箭头
  let pts = (P(270, 455), P(1140, 455), P(1140, 435), P(1200, 480), P(1140, 525), P(1140, 505), P(270, 505))
  draw.line(..pts, close: true, fill: rgb("#f0f0f0"), stroke: 1.0pt + luma(100))
})
