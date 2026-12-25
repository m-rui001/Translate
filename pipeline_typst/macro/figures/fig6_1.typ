// =====================================================================
// 图 6.1 —— 外国企业进入率与全要素生产率增长（近前沿 / 远前沿）
// 原图：pipeline_typst/macro/figures/fig6_1.png（1334×695 px）
// 数据点按原图像素量取；红色实心圆为近前沿企业，蓝色空心三角为远前沿企业。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 695 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(204, 0, 0)
#let lblue = rgb(84, 150, 210)

// 量取的红点（实心圆）
#let rpts = ((289,252),(291,257),(292,261),(297,268),(299,263),(302,258),(308,252),(314,244),(316,238),(320,234),(327,230),(333,225),(337,222),(341,220),(346,217),(355,211),(364,207),(368,203),(374,201),(379,198),(384,197),(388,193),(393,191),(399,187),(405,183),(414,179),(425,173),(434,169),(441,165),(450,160),(493,141),(535,122),(549,116),(564,112),(579,106),(591,102),(604,98),(655,83),(707,70),(722,67),(737,64),(751,62),(784,58),(819,54),(894,55),(965,55))
// 量取的蓝点（空心三角）
#let bpts = ((289,299),(294,295),(299,290),(304,284),(310,280),(316,278),(322,276),(329,277),(336,279),(343,281),(351,283),(360,285),(370,286),(381,289),(393,292),(405,295),(418,298),(431,301),(457,310),(489,318),(508,322),(524,326),(541,330),(556,334),(572,337),(589,342),(604,346),(638,354),(670,364),(686,368),(701,372),(718,377),(734,382),(749,386),(783,395),(813,403),(846,413),(879,422),(902,431),(943,441),(959,445),(994,455))

// 空心三角标记（向上）
#let tri-mark(x, y) = {
  let s = 4.5
  draw.line(P(x - s, y + s * 0.8), P(x, y - s * 0.9), P(x + s, y + s * 0.8), close: true, fill: white, stroke: 0.8pt + lblue)
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 695), fill: white, stroke: none)

  // 网格线与 y 轴刻度（.08 到 -.02）
  let yticks = ((34, [.08]), (114, [.06]), (194, [.04]), (273, [.02]), (353, [0]), (433, [−.02]))
  for (y, lab) in yticks {
    draw.line(P(277, y), P(992, y), stroke: 0.4pt + rgb(140, 140, 140))
    draw.line(P(277, y), P(271, y), stroke: 0.7pt)
    draw.content(P(263, y), text(size: 10pt)[#lab], anchor: "east")
  }
  // 坐标轴
  draw.line(P(277, 30), P(277, 473), stroke: 0.8pt)
  draw.line(P(277, 472), P(992, 472), stroke: 0.8pt)

  // x 轴刻度
  for (x, lab) in ((290, [0]), (527, [.02]), (765, [.04]), (991, [.06])) {
    draw.line(P(x, 472), P(x, 479), stroke: 0.7pt)
    draw.content(P(x, 488), text(size: 10pt)[#lab], anchor: "north")
  }
  draw.content(P(605, 532), text(size: 11pt, weight: "bold")[滞后外商企业进入率], anchor: "center")
  draw.content(P(205, 260), rotate(-90deg, reflow: true, text(size: 11pt, weight: "bold")[全要素生产率增长]), anchor: "center")

  // 红色拟合曲线 + 数据点
  draw.hobby(..rpts.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + red)
  for (x, y) in rpts { draw.circle(P(x, y), radius: 2.3 * u, fill: red, stroke: 0.8pt + rgb(80, 20, 20)) }

  // 蓝色虚线拟合 + 空心三角
  draw.hobby(..bpts.map(p => P(p.at(0), p.at(1))), stroke: 0.9pt + lblue, dash: (3pt, 2pt))
  for (x, y) in bpts { tri-mark(x, y) }

  // 图例框
  draw.rect(P(388, 558), P(902, 596), stroke: 0.6pt)
  draw.line(P(398, 577), P(448, 577), stroke: 0.9pt + red)
  draw.circle(P(423, 577), radius: 2.6 * u, fill: red, stroke: 0.8pt + rgb(80, 20, 20))
  draw.content(P(462, 577), text(size: 10pt)[接近前沿], anchor: "west")
  draw.line(P(635, 577), P(685, 577), stroke: 0.9pt + lblue, dash: (3pt, 2pt))
  tri-mark(580, 577)
  draw.content(P(700, 577), text(size: 10pt)[远离前沿], anchor: "west")
})
