// =====================================================================
// p38_f1 —— 能力、善意、诚信与态度之间的关系模型（三线交互）
// 原图：pipeline_typst/tourismict/figures/p38_f1.png（778×382 px）
// 上方 Ability 框发出 H1/H2 细箭头与 *H3 粗箭头；
// 左侧虚线框 X 内含 Benevolence 与 Integrity，向右汇入 Attitude。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 778×382，宽 15 cm
#let u = 15 / 778
#set page(width: 15cm, height: 382 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let st = 0.8pt + rgb("#333333")
#let st-thick = 2.4pt + black
#let arr = (end: "stealth", fill: black, scale: 0.8)
#let arr-thick = (end: "stealth", fill: black, scale: 1.0)

// 变量框（白底黑框 + 两行文字：标题加粗、副标题常规）
#let box(x1, y1, x2, y2, title, sub) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1pt + black)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2 - 10), anchor: "center",
    text(size: 9pt, weight: "bold", fill: black, title))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2 + 11), anchor: "center",
    text(size: 8.2pt, fill: black, sub))
}

#context canvas({
  draw.rect(P(0, 0), P(778, 382), fill: white, stroke: none)

  // 左侧虚线分组框与 X 标签
  draw.rect(P(22, 136), P(267, 365), fill: none,
    stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  draw.content(P(134, 250), anchor: "center", text(size: 9.5pt, fill: black, "X"))

  // 变量框
  box(345, 65, 545, 134, "Ability", "High vs. Low")
  box(48, 160, 243, 220, "Benevolence", "High vs. Low")
  box(48, 286, 243, 347, "Integrity", "High vs. Low")
  // Attitude 为单行框
  draw.rect(P(557, 221), P(758, 282), fill: white, stroke: 1pt + black)
  draw.content(P(657, 251), anchor: "center", text(size: 9pt, weight: "bold", fill: black, "Attitude"))

  // 善意 / 诚信 / X 汇入态度（细线与粗线）
  draw.line(P(243, 189), P(557, 250), stroke: st, mark: arr)
  draw.line(P(243, 316), P(557, 250), stroke: st, mark: arr)
  draw.line(P(267, 247), P(557, 249), stroke: st-thick, mark: arr-thick)

  // H1 / H2 细箭头（由 Ability 底边发出）
  draw.line(P(443, 133), P(336, 200), stroke: st, mark: arr)
  draw.content(P(378, 170), anchor: "center", text(size: 8.6pt, fill: black, "H1"))
  draw.line(P(443, 133), P(360, 292), stroke: st, mark: arr)
  draw.content(P(405, 194), anchor: "center", text(size: 8.6pt, fill: black, "H2"))

  // *H3 三线交互粗箭头（垂直落到粗横线上）
  draw.line(P(444, 133), P(444, 245), stroke: st-thick, mark: arr-thick)
  draw.content(P(442, 198), anchor: "center", text(size: 8.6pt, weight: "bold", fill: black, "*H3"))

  // 右下角注释
  draw.content(P(620, 348), anchor: "center",
    text(size: 7.8pt, fill: black, "*H3: 3-way interaction"))
})
