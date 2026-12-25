// =====================================================================
// 图 10.2 —— “早期起飞”与“晚期起飞”地区的人均 GDP 与增长率
// 原图：pipeline_typst/macro/figures/fig10_2.png（1334×879 px）
// 上排：人均 GDP 水平（1700–2000）；下排：各时段人均 GDP 增长率柱状图。
// 为容纳旋转轴标题与图例，画布加高至 890 px，各面板留出足够间距。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 890 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb(229, 30, 37)
#let c-green = rgb(39, 179, 75)
#let c-yellow = rgb(247, 191, 19)

// 左上：早期起飞（1700–2000）
#let eu-west = ((268,300),(286,300),(328,296),(342,294),(356,291),(370,288),(384,285),(398,282),(412,280),(426,276),(440,274),(454,270),(468,265),(482,261),(496,250),(510,236),(524,209),(538,182),(552,156),(566,129),(572,120))
#let eu-off = ((286,300),(328,297),(342,296),(356,293),(370,290),(384,288),(398,286),(412,281),(426,276),(440,270),(454,264),(468,259),(482,254),(496,232),(510,211),(524,181),(538,147),(552,110),(566,75),(572,62))
// 右上：晚期起飞（1700–2000）
#let la-africa = ((724,309),(800,309),(900,309),(967,309),(981,308),(995,307),(1009,306),(1023,303),(1037,300),(1051,297),(1065,292),(1079,285),(1093,276),(1107,265),(1124,251))
#let la-asia = ((724,309),(900,309),(967,308),(1040,303),(1046,300),(1076,289),(1082,281),(1088,273),(1094,265),(1100,257),(1106,244),(1112,225),(1118,205),(1124,180))
#let la-latam = ((724,308),(799,307),(841,306),(869,304),(897,301),(925,298),(953,295),(981,291),(1009,278),(1023,270),(1037,261),(1051,250),(1065,226),(1079,195),(1093,150),(1107,112),(1124,85))

// 图例条目：线型
#let litem(x, y, col, name) = {
  draw.line(P(x, y), P(x + 28, y), stroke: 1pt + col)
  draw.content(P(x + 38, y), text(size: 8.5pt, weight: "bold")[#name], anchor: "west")
}
// 图例条目：色块
#let bitem(x, y, col, name) = {
  draw.rect(P(x, y - 6), P(x + 13, y + 6), fill: col, stroke: none)
  draw.content(P(x + 23, y + 1), text(size: 8.5pt, weight: "bold")[#name], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 890), fill: white, stroke: none)

  // ================= 左上：人均 GDP（早期起飞） =================
  for (y, lab) in ((58, [30000]), (139, [20000]), (220, [10000]), (300, [0])) {
    draw.line(P(150, y), P(575, y), stroke: 0.4pt + rgb(150, 150, 150))
    draw.line(P(150, y), P(142, y), stroke: 0.7pt)
    draw.content(P(133, y), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.line(P(150, 40), P(150, 300), stroke: 0.6pt)
  for (i, lab) in ([1700], [1750], [1800], [1850], [1900], [1950], [2000]).enumerate() {
    let x = 178 + i * 62
    draw.line(P(x, 300), P(x, 308), stroke: 0.6pt)
    draw.content(P(x, 314), text(size: 8pt)[#lab], anchor: "north")
  }
  draw.content(P(362, 24), text(size: 10pt, weight: "bold")[早期起飞], anchor: "center")
  draw.content(P(362, 370), text(size: 9pt, weight: "bold")[年份], anchor: "center")
  draw.content(P(32, 175), rotate(-90deg, reflow: true, text(size: 8pt, weight: "bold")[人均 GDP（1990 年国际元）]), anchor: "center")
  draw.hobby(..eu-west.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-red)
  draw.hobby(..eu-off.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-green)

  // ================= 右上：人均 GDP（晚期起飞） =================
  for (y, lab) in ((93, [6000]), (166, [4000]), (239, [2000]), (310, [0])) {
    draw.line(P(712, y), P(1135, y), stroke: 0.4pt + rgb(150, 150, 150))
    draw.line(P(712, y), P(704, y), stroke: 0.7pt)
    draw.content(P(695, y), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.line(P(712, 60), P(712, 310), stroke: 0.6pt)
  for (i, lab) in ([1700], [1750], [1800], [1850], [1900], [1950], [2000]).enumerate() {
    let x = 733 + i * 60
    draw.line(P(x, 310), P(x, 318), stroke: 0.6pt)
    draw.content(P(x, 324), text(size: 8pt)[#lab], anchor: "north")
  }
  draw.content(P(920, 24), text(size: 10pt, weight: "bold")[晚期起飞], anchor: "center")
  draw.content(P(920, 370), text(size: 9pt, weight: "bold")[年份], anchor: "center")
  draw.content(P(605, 185), rotate(-90deg, reflow: true, text(size: 8pt, weight: "bold")[人均 GDP（1990 年国际元）]), anchor: "center")
  draw.hobby(..la-africa.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-red)
  draw.hobby(..la-asia.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-green)
  draw.hobby(..la-latam.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-yellow)

  // 上排图例（左右各一行，列间留足间距）
  litem(150, 408, c-red, [西欧])
  litem(430, 408, c-green, [西方衍生地区])
  litem(730, 408, c-red, [非洲])
  litem(880, 408, c-green, [亚洲])
  litem(1010, 408, c-yellow, [拉丁美洲])

  // ================= 左下：增长率柱状图（早期起飞） =================
  for (y, lab) in ((520, [2.0]), (580, [1.5]), (640, [1.0]), (700, [0.5]), (760, [0.0])) {
    draw.line(P(137, y), P(575, y), stroke: 0.4pt + rgb(150, 150, 150))
    draw.line(P(137, y), P(129, y), stroke: 0.7pt)
    draw.content(P(120, y), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.line(P(137, 513), P(137, 760), stroke: 0.6pt)
  // 三组柱子（顶边来自原图测量，整体下移到 760 基线）
  let bar(x, top, col) = draw.rect(P(x - 5, top), P(x + 5, 760), fill: col, stroke: none)
  // 1000-1500
  bar(217, 745, c-red)
  bar(229, 756, c-green)
  // 1500-1820
  bar(360, 740, c-red)
  bar(370, 721, c-green)
  // 1820-1870
  bar(502, 646, c-red)
  bar(513, 589, c-green)
  for (x, lab) in ((223, [1000–1500]), (365, [1500–1820]), (508, [1820–1870])) {
    draw.content(P(x, 780), text(size: 8pt)[#lab], anchor: "north")
  }
  draw.content(P(362, 486), text(size: 10pt, weight: "bold")[早期起飞], anchor: "center")
  draw.content(P(46, 640), rotate(-90deg, reflow: true, text(size: 8pt, weight: "bold")[人均 GDP 增长率]), anchor: "center")
  bitem(150, 840, c-red, [西欧])
  bitem(400, 840, c-green, [西方衍生地区])

  // ================= 右下：增长率柱状图（晚期起飞） =================
  for (y, lab) in ((520, [2.0]), (580, [1.5]), (640, [1.0]), (700, [0.5]), (760, [0.0])) {
    draw.line(P(691, y), P(1135, y), stroke: 0.4pt + rgb(150, 150, 150))
    draw.line(P(691, y), P(683, y), stroke: 0.7pt)
    draw.content(P(674, y), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.line(P(691, 513), P(691, 760), stroke: 0.6pt)
  // 四组柱子：(红, 绿, 黄) 顶边，组中心间距 130 px
  let bar2(x, top, col) = draw.rect(P(x - 5, top), P(x + 5, 760), fill: col, stroke: none)
  // 1000-1500
  bar2(710, 756, c-red); bar2(719, 752, c-green); bar2(728, 756, c-yellow)
  // 1500-1820
  bar2(840, 757, c-red); bar2(849, 757, c-green); bar2(858, 738, c-yellow)
  // 1820-1870
  bar2(970, 745, c-red); bar2(979, 745, c-green); bar2(988, 746, c-yellow)
  // 1870-1913
  bar2(1100, 685, c-red); bar2(1109, 677, c-green); bar2(1118, 544, c-yellow)
  for (x, lab) in ((719, [1000–1500]), (849, [1500–1820]), (979, [1820–1870]), (1109, [1870–1913])) {
    draw.content(P(x, 780), text(size: 7.5pt)[#lab], anchor: "north")
  }
  draw.content(P(912, 486), text(size: 10pt, weight: "bold")[晚期起飞], anchor: "center")
  draw.content(P(605, 640), rotate(-90deg, reflow: true, text(size: 8pt, weight: "bold")[人均 GDP 增长率]), anchor: "center")
  bitem(700, 840, c-red, [非洲])
  bitem(850, 840, c-green, [亚洲])
  bitem(975, 840, c-yellow, [拉丁美洲])
})
