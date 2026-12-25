// =====================================================================
// 图 17.3 —— 阿根廷与智利：净财富分布（基准线与 20% RER 冲击）
// 原图：pipeline_typst/macro/figures/fig17_3.png（1334×705 px）
// 红色为 20% RER shock，绿色为 baseline；两条密度曲线按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 540 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(220, 30, 40)
#let green = rgb(100, 185, 100)

#let arg-red = ((136,374),(150,336),(166,290),(178,218),(190,160),(202,120),(214,104),(226,118),(238,148),(250,176),(262,204),(274,228),(288,258),(298,283),(322,306),(346,332),(370,346),(394,356),(418,363),(442,367),(466,370),(490,375),(544,376),(580,375),(586,375))
#let arg-green = ((142,367),(154,330),(166,296),(178,240),(190,180),(202,150),(214,133),(222,124),(230,132),(238,152),(250,174),(262,195),(274,218),(286,238),(298,262),(310,284),(334,312),(358,338),(382,348),(406,357),(430,363),(454,364),(478,370),(502,372),(526,374),(550,374),(556,375))
#let chi-red = ((680,372),(690,358),(704,334),(716,290),(728,232),(740,190),(752,163),(764,152),(776,164),(788,184),(800,202),(824,242),(848,282),(872,312),(896,334),(920,348),(944,356),(968,361),(992,368),(1016,370),(1070,372))
#let chi-green = ((686,366),(698,326),(710,280),(722,220),(734,150),(742,126),(750,114),(758,124),(770,150),(782,176),(806,231),(830,276),(854,308),(878,336),(902,347),(926,358),(950,368),(974,369),(998,371),(1022,372),(1046,372),(1070,374),(1094,374),(1118,374))

#let panel(x0, x1, title, xs, xlabs, redpts, greenpts, lx) = {
  // 水平网格线与 y 轴标签 .0–.5
  for (i, lab) in ([.0], [.1], [.2], [.3], [.4], [.5]).enumerate() {
    let y = 380 - i * 63.3
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + rgb(120, 120, 120))
    draw.content(P(x0 - 6, y), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.line(P(x0, 60), P(x0, 380), stroke: 0.6pt)
  draw.line(P(x0, 380), P(x1, 380), stroke: 0.6pt)
  draw.content(P((x0 + x1) / 2, 33), text(size: 13pt, weight: "bold")[#title], anchor: "center")
  // x 轴刻度
  for (i, lab) in xlabs.enumerate() {
    let x = xs.at(0) + i * xs.at(1)
    draw.line(P(x, 380), P(x, 388), stroke: 0.6pt)
    draw.content(P(x, 394), text(size: 10pt)[#lab], anchor: "north")
  }
  draw.content(P((x0 + x1) / 2, 446), text(size: 12pt, weight: "bold")[GDP 等值], anchor: "center")
  draw.content(P(lx, 220), rotate(-90deg, reflow: true, text(size: 12pt, weight: "bold")[净财富直方图]), anchor: "center")
  // 两条密度曲线
  draw.hobby(..redpts.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.hobby(..greenpts.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 540), fill: white, stroke: none)

  panel(122, 595, [阿根廷], (136, 51.4), ([0],[2],[4],[6],[8]), arg-red, arg-green, 75)
  panel(677, 1142, [智利], (686, 45.3), ([0],[2],[4],[6],[8],[10]), chi-red, chi-green, 622)

  // 图例（左）
  draw.rect(P(120, 470), P(660, 518), stroke: 0.6pt)
  draw.line(P(130, 494), P(170, 494), stroke: 1pt + red)
  draw.content(P(180, 496), text(size: 11pt)[20% 实际汇率冲击], anchor: "west")
  draw.line(P(430, 494), P(470, 494), stroke: 1pt + green)
  draw.content(P(480, 496), text(size: 11pt)[基线], anchor: "west")
  // 图例（右）
  draw.rect(P(680, 470), P(1220, 518), stroke: 0.6pt)
  draw.line(P(690, 494), P(730, 494), stroke: 1pt + red)
  draw.content(P(740, 496), text(size: 11pt)[20% 实际汇率冲击], anchor: "west")
  draw.line(P(990, 494), P(1030, 494), stroke: 1pt + green)
  draw.content(P(1040, 496), text(size: 11pt)[基线], anchor: "west")
})
