// =====================================================================
// 图 10.4 —— 早期与晚期人口转型：人口增长率（1750–2000）
// 原图：pipeline_typst/macro/figures/fig10_4.png（1334×547 px）
// 每条曲线按原图像素量取（每 12 px 一点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 547 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb(229, 30, 37)
#let c-green = rgb(39, 179, 75)
#let c-yellow = rgb(247, 191, 19)

// 左图：早期人口转型
#let l-red = ((133,316),(265,316),(277,312),(301,300),(325,288),(349,276),(373,268),(397,261),(421,254),(445,250),(457,263),(469,276),(484,292),(496,304),(508,316),(520,306),(532,282),(544,259),(556,261),(562,279))
#let l-green = ((133,320),(265,320),(277,314),(301,303),(325,292),(349,280),(373,273),(397,272),(421,270),(445,270),(457,276),(481,286),(505,298),(517,298),(529,290),(541,282),(553,283),(562,297))
#let l-yellow = ((133,315),(253,306),(265,305),(277,276),(301,218),(325,160),(349,103),(361,74),(373,84),(397,108),(421,133),(445,157),(469,181),(493,206),(505,218),(517,222),(529,214),(553,201),(562,224))
// 右图：晚期人口转型
#let r-red = ((696,316),(804,311),(828,310),(864,303),(900,297),(936,287),(972,272),(996,264),(1020,242),(1044,212),(1068,182),(1092,147),(1116,107),(1131,74))
#let r-green = ((699,304),(831,302),(843,303),(879,306),(903,309),(927,310),(939,306),(963,296),(987,288),(1011,278),(1035,266),(1059,254),(1083,224),(1095,184),(1107,143),(1119,133),(1131,157))
#let r-yellow = ((699,320),(819,320),(831,318),(843,306),(867,279),(903,240),(927,214),(951,203),(987,186),(1023,170),(1059,154),(1083,134),(1095,112),(1107,90),(1119,91),(1131,136))

// 面板通用绘制
#let panel(x0, x1, title, cur) = {
  // 网格线
  for (y, lab) in ((60, [3]), (151, [2]), (242, [1]), (332, [0])) {
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + rgb(160, 160, 160))
    draw.line(P(x0, y), P(x0 - 7, y), stroke: 0.6pt)
    draw.content(P(x0 - 14, y), text(size: 9pt)[#lab], anchor: "east")
  }
  draw.line(P(x0, 48), P(x0, 332), stroke: 0.6pt)
  draw.line(P(x0, 332), P(x1, 332), stroke: 0.6pt)
  draw.content(P((x0 + x1) / 2, 35), text(size: 10pt, weight: "bold")[#title], anchor: "center")
  // x 轴刻度（1750–1950）
  for (i, yr) in ([1750], [1800], [1850], [1900], [1950]).enumerate() {
    let x = 132 + (x0 - 108) + i * 95
    draw.line(P(x, 332), P(x, 340), stroke: 0.6pt)
    draw.content(P(x, 350), text(size: 8pt)[#yr], anchor: "north")
  }
  draw.content(P((x0 + x1) / 2, 392), text(size: 9pt, weight: "bold")[年份], anchor: "center")
  // 三条曲线
  for (pts, col) in ((cur.at(0), c-red), (cur.at(1), c-green), (cur.at(2), c-yellow)) {
    draw.hobby(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1pt + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1334, 547), fill: white, stroke: none)

  panel(108, 560, [早期人口转变], (l-red, l-green, l-yellow))
  panel(683, 1160, [晚期人口转变], (r-red, r-green, r-yellow))

  // 纵轴标题
  draw.content(P(55, 195), rotate(-90deg, reflow: true, text(size: 10pt, weight: "bold")[人口增长率]), anchor: "center")
  draw.content(P(635, 195), rotate(-90deg, reflow: true, text(size: 10pt, weight: "bold")[人口增长率]), anchor: "center")

  // 图例（左图）
  draw.line(P(114, 432), P(150, 432), stroke: 1pt + c-red)
  draw.content(P(160, 432), text(size: 9pt)[东欧], anchor: "west")
  draw.line(P(376, 432), P(412, 432), stroke: 1pt + c-green)
  draw.content(P(423, 432), text(size: 9pt)[西欧], anchor: "west")
  draw.line(P(230, 472), P(266, 472), stroke: 1pt + c-yellow)
  draw.content(P(277, 472), text(size: 9pt)[西方衍生地区], anchor: "west")
  // 图例（右图）
  draw.line(P(680, 432), P(716, 432), stroke: 1pt + c-red)
  draw.content(P(726, 432), text(size: 9pt)[非洲], anchor: "west")
  draw.line(P(814, 432), P(850, 432), stroke: 1pt + c-green)
  draw.content(P(860, 432), text(size: 9pt)[亚洲], anchor: "west")
  draw.line(P(942, 432), P(978, 432), stroke: 1pt + c-yellow)
  draw.content(P(988, 432), text(size: 9pt)[拉丁美洲], anchor: "west")
})
