// =====================================================================
// 图 15.5 —— 垄断厂商的需求 D / D′ 与边际收益 MR / MR′、边际成本 MC
// 原图：pipeline_typst/macro/figures/fig15_5.png（1334×612 px）
// 点 A、B、C 与阴影区域表示需求变动前后的价格—产量组合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 612 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(200, 20, 20)
#let green = rgb(0, 150, 40)
#let brown = rgb(120, 70, 30)
#let yellow = rgb(235, 175, 20)
#let blue = rgb(70, 130, 200)

#context canvas({
  draw.rect(P(0, 0), P(1334, 612), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(475, 495), P(475, 22), stroke: 0.7pt)
  draw.line(P(469, 33), P(475, 20), P(481, 33), close: true, fill: black, stroke: none)
  draw.line(P(475, 495), P(955, 495), stroke: 0.7pt)
  draw.line(P(944, 490), P(956, 495), P(944, 500), close: true, fill: black, stroke: none)
  draw.content(P(444, 35), text(size: 12pt, style: "italic")[价格], anchor: "center")
  draw.content(P(935, 522), text(size: 12pt, style: "italic")[数量], anchor: "center")

  // 需求曲线 D 与 D′
  let d = ((530,115),(560,145),(590,175),(620,200),(650,225),(680,248),(720,268),(770,287),(830,300),(895,303))
  let d2 = ((510,150),(540,180),(570,210),(600,238),(630,260),(660,280),(700,298),(750,317),(810,335),(860,342),(895,343))
  draw.hobby(..d.map(p => P(p.at(0), p.at(1))), stroke: 1pt + brown)
  draw.hobby(..d2.map(p => P(p.at(0), p.at(1))), stroke: 1pt + yellow, dash: (4pt, 3pt))
  draw.content(P(910, 304), text(size: 12pt, style: "italic")[D], anchor: "center")
  draw.content(P(912, 344), text(size: 12pt, style: "italic")[D′], anchor: "center")

  // 边际收益曲线 MR 与 MR′
  let mr = ((505,258),(530,290),(560,318),(590,342),(620,362),(650,378),(680,390),(720,402),(770,410),(830,414),(895,416))
  let mr2 = ((510,280),(540,312),(570,340),(600,362),(630,380),(660,398),(700,415),(750,428),(810,436),(860,439),(895,440))
  draw.hobby(..mr.map(p => P(p.at(0), p.at(1))), stroke: 1pt + green)
  draw.hobby(..mr2.map(p => P(p.at(0), p.at(1))), stroke: 1pt + blue, dash: (4pt, 3pt))
  draw.content(P(912, 410), text(size: 12pt)[#text(style: "italic")[MR]], anchor: "center")
  draw.content(P(912, 438), text(size: 12pt)[#text(style: "italic")[MR]′], anchor: "center")

  // 边际成本 MC
  let mc = ((535,431),(560,438),(590,440),(610,437),(630,425),(650,408),(680,385),(710,360),(740,330),(770,300),(800,270),(830,238),(860,200),(895,165))
  draw.hobby(..mc.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.content(P(902, 170), text(size: 12pt)[#text(style: "italic")[MC]], anchor: "center")

  // 阴影区域（近似原图斜线阴影）
  draw.line(P(600, 386), P(648, 400), P(648, 408), P(600, 394), close: true, fill: rgb(120, 140, 200).transparentize(60%), stroke: 0.5pt + rgb(90, 110, 170))

  // 水平虚线
  draw.line(P(505, 255), P(895, 255), stroke: 0.7pt, dash: (4pt, 3pt))
  // 三条竖直虚线
  draw.line(P(610, 115), P(610, 495), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(660, 115), P(660, 495), stroke: 0.7pt, dash: (4pt, 3pt))
  draw.line(P(680, 150), P(680, 495), stroke: 0.7pt, dash: (4pt, 3pt))

  // 三个点
  draw.circle(P(610, 255), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(680, 255), radius: 3.2 * u, fill: black, stroke: none)
  draw.circle(P(660, 300), radius: 3.2 * u, fill: black, stroke: none)
  draw.content(P(615, 236), text(size: 12pt, style: "italic")[B], anchor: "west")
  draw.content(P(700, 240), text(size: 12pt, style: "italic")[A], anchor: "west")
  draw.content(P(662, 318), text(size: 12pt, style: "italic")[C], anchor: "west")
})
