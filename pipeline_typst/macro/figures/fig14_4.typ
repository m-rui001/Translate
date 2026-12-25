// =====================================================================
// 图 14.4 —— Hansen 不可分劳动经济中 GNP 与工时的趋势偏离（季度）
// 原图：pipeline_typst/macro/figures/fig14_4.png（1334×774 px）
// 红色：GNP；绿色：工时。两条曲线按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 774 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 20, 20)
#let green = rgb(20, 150, 60)

#let gnp = (
  (245,288), (273,442), (281,448), (289,496), (309,307), (337,330), (361,286), (381,396), (401,272), (409,284), (429,372), (449,331), (465,410), (485,334), (493,328), (513,326),
  (521,381), (541,442), (549,448), (577,344), (601,442), (609,471), (617,470), (625,450), (633,427), (641,358), (653,251), (673,384), (689,220), (697,220), (705,248), (713,288),
  (721,284), (729,387), (737,389), (753,407), (761,411), (769,350), (781,454), (789,416), (797,303), (805,394), (817,335), (825,321), (841,393), (849,372), (857,288), (865,300),
  (873,342), (881,352), (889,352), (909,274), (921,376), (929,388), (937,378),
)
#let hours = (
  (245,234), (257,362), (269,432), (281,481), (293,532), (305,326), (317,304), (329,328), (341,376), (353,349), (365,290), (377,368), (389,348), (401,295), (413,308), (425,358),
  (437,385), (449,356), (461,418), (473,391), (485,346), (497,366), (509,346), (521,374), (533,374), (545,438), (557,368), (569,400), (581,352), (593,398), (605,436), (617,432),
  (629,380), (641,394), (661,330), (673,366), (685,236), (697,262), (709,302), (721,325), (733,366), (745,420), (757,445), (769,427), (781,455), (793,408), (805,381), (817,338),
  (829,341), (841,384), (853,390), (865,306), (877,333), (889,344), (901,322), (913,331), (925,381), (937,384),
)

#context canvas({
  draw.rect(P(0, 0), P(1334, 774), fill: white, stroke: none)

  // 标题
  draw.content(P(610, 36), text(size: 12pt, weight: "bold")[GNP 与工时对趋势的偏离], anchor: "center")
  draw.content(P(610, 64), text(size: 12pt, weight: "bold")[Hansen 不可分劳动经济模型], anchor: "center")
  draw.content(P(217, 94), text(size: 9pt)[%], anchor: "center")

  // 边框与零线
  draw.rect(P(238, 124), P(983, 600), stroke: 0.8pt)
  draw.line(P(238, 362), P(983, 362), stroke: 0.8pt)

  // y 轴刻度（6 到 -6）
  for (i, lab) in ([6], [4], [2], [0], [−2], [−4], [−6]).enumerate() {
    let y = 126 + i * 78.8
    draw.line(P(238, y), P(230, y), stroke: 0.7pt)
    draw.content(P(222, y), text(size: 11pt)[#lab], anchor: "east")
  }
  // x 轴刻度（0–120 季度）
  for (i, lab) in ([0], [20], [40], [60], [80], [100], [120]).enumerate() {
    let x = 245 + i * 123
    draw.line(P(x, 600), P(x, 609), stroke: 0.7pt)
    draw.content(P(x, 618), text(size: 11pt)[#lab], anchor: "north")
  }
  // 次刻度（每季度）
  for i in range(0, 25) {
    let x = 245 + i * 30.75
    draw.line(P(x, 600), P(x, 606), stroke: 0.5pt)
  }
  draw.content(P(600, 660), text(size: 12pt, weight: "bold")[季度], anchor: "center")

  // 两条曲线
  draw.line(..gnp.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(..hours.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)

  // 标注与箭头
  draw.content(P(775, 222), text(size: 12pt)[GNP], anchor: "center")
  draw.line(P(755, 235), P(728, 242), stroke: 0.7pt)
  draw.line(P(737, 237), P(727, 242), P(738, 247), close: true, fill: black, stroke: none)
  draw.content(P(600, 310), text(size: 12pt)[工时], anchor: "center")
  draw.line(P(630, 320), P(648, 340), stroke: 0.7pt)
  draw.line(P(644, 332), P(649, 341), P(637, 341), close: true, fill: black, stroke: none)

  // 数据来源
  draw.content(P(195, 702), text(size: 9pt)[#text(weight: "bold", style: "italic")[来源：]  Gray D. Hansen, Department of Economics, University of California, Santa Barbara], anchor: "west")
})
