// =====================================================================
// 图 14.5 —— 2019Q1–2020Q3 美国消费、就业、GDP 与投资指数（2019Q1 = 100）
// 原图：pipeline_typst/macro/figures/fig14_5.png（1334×857 px）
// 四条折线的顶点按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 857 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb(224, 16, 32)
#let c-blue = rgb(64, 144, 208)
#let c-yellow = rgb(240, 176, 16)
#let c-green = rgb(32, 176, 64)

// 各序列在 7 个季度末的取值（像素坐标）
#let consumption = ((220,102),(363,83),(506,59),(648,48),(791,101),(934,383),(1077,146))
#let employment = ((220,108),(363,99),(506,91),(648,83),(791,101),(934,455),(1077,288))
#let gdp = ((220,104),(363,92),(506,78),(648,60),(791,101),(934,358),(1077,172))
#let investment = ((220,102),(363,142),(506,136),(648,157),(791,218),(934,632),(1077,248))

#context canvas({
  draw.rect(P(0, 0), P(1334, 857), fill: white, stroke: none)

  // 水平网格线
  for (y, lab) in ((102, [100]), (255, [95]), (405, [90]), (556, [85])) {
    draw.line(P(133, y), P(1158, y), stroke: 0.4pt + rgb(130, 130, 130))
    draw.content(P(120, y), text(size: 7pt)[#lab], anchor: "east")
  }
  // 坐标轴
  draw.line(P(133, 20), P(133, 670), stroke: 0.7pt)
  draw.line(P(133, 670), P(1110, 670), stroke: 0.7pt)
  draw.content(P(65, 340), rotate(-90deg, reflow: true, text(size: 8pt, weight: "bold")[指数（2019 年第一季度 = 100）]), anchor: "center")

  // x 轴刻度与标签
  for (i, lab) in ([2019 – Q1], [2019 – Q2], [2019 – Q3], [2019 – Q4], [2020 – Q1], [2020 – Q2], [2020 – Q3]).enumerate() {
    let x = 220 + i * 143
    draw.line(P(x, 670), P(x, 678), stroke: 0.7pt)
    draw.content(P(x, 690), text(size: 6.4pt)[#lab], anchor: "north")
  }
  draw.content(P(640, 730), text(size: 8pt, weight: "bold")[日期], anchor: "center")

  // 四条折线
  draw.line(..consumption.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-red)
  draw.line(..employment.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-blue)
  draw.line(..gdp.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-yellow)
  draw.line(..investment.map(p => P(p.at(0), p.at(1))), stroke: 1pt + c-green)

  // 图例
  draw.line(P(180, 780), P(240, 780), stroke: 1pt + c-red)
  draw.content(P(250, 784), text(size: 7.5pt)[消费], anchor: "west")
  draw.line(P(458, 780), P(518, 780), stroke: 1pt + c-blue)
  draw.content(P(530, 784), text(size: 7.5pt)[就业], anchor: "west")
  draw.line(P(737, 780), P(800, 780), stroke: 1pt + c-yellow)
  draw.content(P(808, 784), text(size: 7.5pt)[GDP], anchor: "west")
  draw.line(P(934, 780), P(992, 780), stroke: 1pt + c-green)
  draw.content(P(1002, 784), text(size: 7.5pt)[投资], anchor: "west")
})
