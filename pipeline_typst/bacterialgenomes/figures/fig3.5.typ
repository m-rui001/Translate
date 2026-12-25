// =====================================================================
// 图 3.5 —— 真核生物基因组扩张中的重复 DNA（泥鱼 mudminnows）
// 原图：pipeline_typst/bacterialgenomes/figures/fig3.5.png（634×566）
// 散点图：单倍体基因组大小（pg, FD）vs 重复序列总含量（%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let u = W / 634
#set page(width: W * 1cm, height: 566 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 坐标映射：x 1.0..2.4 → 104..612；y 35..63 → 494..44
#let xv(v) = 104 + (v - 1.0) / 1.4 * (612 - 104)
#let yv(v) = 494 - (v - 35) / 28 * (494 - 44)

// 物种数据：(x, y, 名称, 标签中心 x, 标签中心 y, 标签宽 px, 连线起点/终点)
#let pts = (
  (1.07, 37.0, "N.hubbsi", 122, 384, 0, (0, 0)),
  (1.22, 37.0, "D.pectoralis", 300, 404, 0, (0, 0)),
  (1.19, 48.0, "E.masquinongy", 200, 240, 0, (0, 0)),
  (1.36, 43.0, "E.niger", 194, 348, 0, (0, 0)),
  (1.26, 53.0, "E.lucius", 290, 289, 0, (0, 0)),
  (2.35, 62.5, "U.pygmaea", 519, 92, 0, (0, 0)),
)

#context canvas({
  draw.rect(P(0, 0), P(634, 566), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(104, 44), P(104, 494), stroke: 1.1pt)
  draw.line(P(104, 494), P(624, 494), stroke: 1.1pt)
  for (v, lab) in ((1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    draw.line(P(xv(v), 494), P(xv(v), 502), stroke: 1pt)
    draw.content(P(xv(v), 512), text(size: 15pt)[#lab], anchor: "center")
  }
  for v in range(40, 61, step: 5) {
    draw.line(P(104, yv(v)), P(112, yv(v)), stroke: 1pt)
    draw.content(P(96, yv(v)), text(size: 15pt)[#v], anchor: "east")
  }
  draw.content(P(360, 552), text(size: 16pt)[Haploid Genome Size [pg] (FD)], anchor: "center")
  draw.content(P(28, 268), text(size: 16pt, rotate(-90deg, reflow: true)[Total Repeat Content \[%\]]), anchor: "center")

  // 数据点
  for p in pts {
    draw.circle(P(xv(p.at(0)), yv(p.at(1))), radius: 4.2pt, fill: black, stroke: none)
  }
  // 注释框与引线
  // E.masquinongy：框位于点下方
  draw.rect(P(128, 222), P(320, 258), radius: 4pt, stroke: 0.8pt, fill: white)
  draw.content(P(224, 240), text(size: 12pt, style: "italic")[E.masquinongy], anchor: "center")
  // E.lucius：框在右侧，引线连到 (1.19,48) 点
  draw.line(P(226, 288), P(254, 288), stroke: 1pt)
  draw.rect(P(254, 271), P(372, 306), radius: 4pt, stroke: 0.8pt, fill: white)
  draw.content(P(313, 289), text(size: 12pt, style: "italic")[E.lucius], anchor: "center")
  // E.niger：框在左侧
  draw.rect(P(146, 342), P(254, 378), radius: 4pt, stroke: 0.8pt, fill: white)
  draw.content(P(200, 360), text(size: 12pt, style: "italic")[E.niger], anchor: "center")
  // N.hubbsi：框在点上方，引线向左下连到点
  draw.line(P(100, 393), P(124, 455), stroke: 1pt)
  draw.rect(P(66, 393), P(190, 429), radius: 4pt, stroke: 0.8pt, fill: white)
  draw.content(P(128, 411), text(size: 12pt, style: "italic")[N.hubbsi], anchor: "center")
  // D.pectoralis
  draw.rect(P(228, 405), P(394, 441), radius: 4pt, stroke: 0.8pt, fill: white)
  draw.content(P(311, 423), text(size: 12pt, style: "italic")[D.pectoralis], anchor: "center")
  // U.pygmaea：框在左下方，引线指向右上角点
  draw.line(P(564, 80), P(591, 55), stroke: 1pt)
  draw.rect(P(430, 74), P(564, 110), radius: 4pt, stroke: 0.8pt, fill: white)
  draw.content(P(497, 92), text(size: 12pt, style: "italic")[U.pygmaea], anchor: "center")
})
