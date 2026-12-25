// =====================================================================
// 图 14.2 —— 美国实际与趋势 GNP 对数（1947–1982 年，季度）
// 原图：pipeline_typst/macro/figures/fig14_2.png（1334×738 px）
// 红色为实际值、绿色为趋势值，两条曲线均按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 738 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 20, 20)
#let green = rgb(20, 150, 60)

#let actual = ((280,520),(322,486),(358,458),(382,440),(412,426),(442,413),(472,396),(508,380),(538,374),(562,353),(598,326),(640,286),(676,266),(700,250),(724,248),(748,236),(778,207),(802,194),(826,204),(850,188),(874,162),(898,146),(922,146),(946,138),(970,145))
#let trend = ((280,518),(304,500),(328,494),(352,454),(376,444),(400,430),(424,422),(448,407),(472,398),(496,390),(520,378),(544,366),(568,348),(592,334),(616,314),(640,292),(664,276),(688,260),(712,247),(736,245),(760,224),(784,212),(808,200),(832,190),(856,178),(880,164),(904,154),(928,148),(952,142))

#context canvas({
  draw.rect(P(0, 0), P(1334, 738), fill: white, stroke: none)

  // 标题
  draw.content(P(600, 32), text(size: 12pt, weight: "bold")[美国国民生产总值的实际值与趋势（对数）], anchor: "center")
  draw.content(P(600, 64), text(size: 12pt, weight: "bold")[季度，1947–1982], anchor: "center")
  draw.content(P(222, 82), text(size: 10pt)[对数], anchor: "center")

  // 边框
  draw.line(P(250, 110), P(250, 630), stroke: 0.8pt)
  draw.line(P(250, 630), P(990, 630), stroke: 0.8pt)
  draw.line(P(990, 110), P(990, 630), stroke: 0.8pt)
  draw.line(P(250, 110), P(990, 110), stroke: 0.8pt)
  // 断轴标记
  draw.line(P(238, 570), P(262, 585), stroke: 0.8pt)
  draw.line(P(238, 580), P(262, 595), stroke: 0.8pt)
  draw.line(P(978, 570), P(1002, 585), stroke: 0.8pt)
  draw.line(P(978, 580), P(1002, 595), stroke: 0.8pt)

  // y 轴刻度（6.0–7.4）
  for (i, lab) in ([7.4], [7.2], [7.0], [6.8], [6.6], [6.4], [6.2], [6.0]).enumerate() {
    let y = 112 + i * 65.4
    draw.line(P(250, y), P(243, y), stroke: 0.7pt)
    draw.content(P(235, y), text(size: 11pt)[#lab], anchor: "east")
  }

  // x 轴主刻度与标签
  for (x, lab) in ((268, [1947]), (305, [1950]), (538, [1960]), (710, [1970]), (900, [1980]), (952, [1982])) {
    draw.line(P(x, 630), P(x, 640), stroke: 0.7pt)
    draw.content(P(x, 650), text(size: 11pt, weight: "bold")[#lab], anchor: "north")
  }
  // 次刻度（每半年/季度短刻线）
  for i in range(0, 60) {
    let x = 300 + i * 11.3
    if x < 990 { draw.line(P(x, 630), P(x, 637), stroke: 0.5pt) }
  }

  // 两条曲线
  draw.line(..actual.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(..trend.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)

  // 图内标注与箭头
  draw.content(P(765, 153), text(size: 12pt)[实际值], anchor: "center")
  draw.line(P(778, 166), P(792, 188), stroke: 0.7pt)
  draw.line(P(782, 180), P(792, 189), P(796, 176), close: true, fill: black, stroke: none)
  draw.content(P(832, 258), text(size: 12pt)[趋势], anchor: "center")
  draw.line(P(810, 250), P(797, 224), stroke: 0.7pt)
  draw.line(P(794, 236), P(797, 223), P(808, 227), close: true, fill: black, stroke: none)

  // 数据来源
  draw.content(P(240, 690), text(size: 9pt)[#text(weight: "bold", style: "italic")[基础数据来源：]  Citicorp′s Citibase data bank], anchor: "west")
})
