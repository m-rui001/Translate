// =====================================================================
// 图（第 16 章 图 2）—— 帕诺亚斯圣所平面图
// 原图：pipeline_typst/livedreligion/figures/ga_p333.jpg（785×1083）
// 据 Alföldy 1997, 177, fig. 1。方位：左侧指北；斜向道路贯穿场地，
// 沿路分布三座神庙（I、Ia、II、IIa、III）及灰点标示的核心区（A–F）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 785
#set page(width: W * 1cm, height: 1083 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let ln = rgb("#333333")
#let lt = rgb("#888888")

#context canvas({
  draw.rect(P(0, 0), P(785, 1083), fill: white, stroke: none)

  // 斜向道路（双线）自左下至右上
  let road = ((8, 800), (180, 790), (300, 790), (440, 700), (520, 590), (560, 470), (620, 360), (700, 250), (740, 150), (770, 60))
  for i in range(road.len() - 1) {
    let a = road.at(i)
    let b = road.at(i + 1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / l * 7
    let ny = dx / l * 7
    draw.line(P(a.at(0) + nx, a.at(1) + ny), P(b.at(0) + nx, b.at(1) + ny), stroke: 1.2pt + ln)
    draw.line(P(a.at(0) - nx, a.at(1) - ny), P(b.at(0) - nx, b.at(1) - ny), stroke: 1.2pt + ln)
  }
  // 建筑轮廓：I/Ia（左下，灰填充方形）II（中部菱形）IIa III（右上椭圆）
  // 左下神庙 I/Ia
  draw.rect(P(214, 742), P(282, 808), fill: rgb("#8a8a8a"), stroke: 1pt + ln)
  draw.rect(P(232, 760), P(264, 790), fill: white, stroke: 0.8pt + ln)
  draw.content(P(248, 728), text(size: 10pt)[I], anchor: "center")
  draw.content(P(288, 722), text(size: 10pt)[Ia], anchor: "center")
  draw.content(P(118, 760), text(size: 10pt, weight: "bold")[A], anchor: "center")
  // 中部神庙 II
  draw.line(P(446, 620), P(482, 640), P(466, 678), P(432, 658), close: true, fill: rgb("#8a8a8a"), stroke: 1pt + ln)
  draw.rect(P(448, 640), P(466, 656), fill: white, stroke: 0.6pt + ln)
  draw.content(P(408, 562), text(size: 10pt)[II], anchor: "center")
  draw.content(P(566, 550), text(size: 10pt)[IIa], anchor: "center")
  // 右上神庙 III
  draw.line(P(660, 120), P(720, 102), P(742, 160), P(684, 180), close: true, fill: rgb("#bdbdbd"), stroke: 1pt + ln)
  draw.line(P(690, 128), P(730, 118), P(740, 150), P(700, 162), close: true, fill: rgb("#777777"), stroke: 0.8pt + ln)
  draw.content(P(690, 84), text(size: 10pt)[III], anchor: "center")

  // 灰色种植区（点状灰度块）与字母标记
  let blobs = (
    ((42, 660), 34, "F"), ((240, 906), 30, "E"), ((212, 826), 24, "A"),
    ((360, 866), 30, "D"), ((440, 800), 30, "C"), ((490, 920), 22, "C"),
  )
  for (c, r, lab) in blobs {
    draw.circle(P(c.at(0), c.at(1)), radius: r * 0.9pt, fill: rgb("#c9c9c9"), stroke: 0.8pt + ln)
    draw.content(P(c.at(0), c.at(1)), text(size: 12pt, weight: "bold", fill: rgb("#444444"))[#lab], anchor: "center")
  }
  // 地形轮廓线（浅灰点线）
  for k in range(0, 18) {
    let x = 40 + calc.rem(k * 71, 700)
    let y = 60 + calc.rem(k * 113, 980)
    draw.circle(P(x, y), radius: (14 + calc.rem(k * 11, 22)) * 1pt, stroke: (paint: lt, thickness: 0.5pt, dash: (1pt, 3pt)))
  }
  // 小数字（遗物/标高）
  for (x, y, t) in ((70, 800, "5"), (96, 790, "4"), (112, 780, "3"), (128, 770, "2"), (190, 742, "Ia")) {
    draw.content(P(x, y), text(size: 7pt)[#t], anchor: "center")
  }
  draw.content(P(36, 760), text(size: 9pt)[◁ B], anchor: "west")

  // 指北箭头
  draw.line(P(130, 210), P(146, 100), stroke: 1.6pt + ln)
  draw.line(P(146, 100), P(136, 122), stroke: 1.6pt + ln)
  draw.line(P(146, 100), P(152, 124), stroke: 1.6pt + ln)

  // 比例尺 0–50 m
  draw.line(P(260, 1012), P(740, 1012), stroke: 1.4pt)
  for (k, lab) in ((0, "0"), (1, "10"), (2, "20"), (3, "30"), (4, "40"), (5, "50 m")) {
    let xx = 264 + k * 94
    draw.line(P(xx, 1004), P(xx, 1020), stroke: 1pt)
    draw.content(P(xx, 994), text(size: 9pt)[#lab], anchor: "center")
  }
})
