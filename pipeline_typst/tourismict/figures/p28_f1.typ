// =====================================================================
// p28_f1 —— 英文句子的依存句法分析弧（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p28_f1.png（740×275 px）
// 上排：四个单词（the / food / was / exceptional）及下方词性标注
// （DET / NOUN / AUX / ADJ）；上方四条带箭头的弧线分别表示依存关系
// det（food→the）、nsubj（was→food）、acomp（exceptional→was）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 740×275，宽 14 cm
#let u = 14 / 740
#set page(width: 14cm, height: 275 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 箭头样式：细黑线 + 实心三角箭头
#let arr = (end: "stealth", fill: black, scale: 0.55)
#let st = 1.1pt + black

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(740, 275), fill: white, stroke: none)

  // 四个单词（上行）与其词性（下行），居中对齐于各列
  let cols = (
    (36, "the", "DET"),
    (260, "food", "NOUN"),
    (462, "was", "AUX"),
    (682, "exceptional", "ADJ"),
  )
  for (x, word, tag) in cols {
    draw.content(P(x, 204), anchor: "center", text(size: 10.5pt, fill: black, word))
    draw.content(P(x, 233), anchor: "center", text(size: 10pt, fill: black, tag))
  }

  // det：food → the（向上拱起的弧）
  draw.bezier(P(260, 152), P(30, 138), P(250, 62), P(52, 58),
    stroke: st, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(150, 86), anchor: "center", text(size: 9.5pt, fill: black, "det"))

  // nsubj：was → food
  draw.bezier(P(452, 152), P(246, 138), P(440, 62), P(270, 58),
    stroke: st, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(350, 86), anchor: "center", text(size: 9.5pt, fill: black, "nsubj"))

  // acomp：exceptional → was
  draw.bezier(P(648, 152), P(462, 138), P(636, 62), P(484, 58),
    stroke: st, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(562, 86), anchor: "center", text(size: 9.5pt, fill: black, "acomp"))
})
