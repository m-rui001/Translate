// =====================================================================
// 图 4.16 —— 泵与阀磨损模拟的旁通回路及压力传感器布置
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-16.png（895×397 px）
// 主管路自左向右：压力传感器 → 泵（模拟磨损）→ 压力传感器 → 阀（模拟磨损）
//   → 压力传感器；泵与阀各自带有带旁通阀的旁路支路（向上汇回主管路）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 895
#set page(width: 14cm, height: 397 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 压力传感器（圆 + 斜箭头 + 竖管）
#let sensor(x, ytop, ypipe) = {
  draw.circle(P(x, ytop), radius: 20 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.line(P(x + 8, ytop + 9), P(x - 7, ytop - 8), stroke: 1.0pt + c-ink)
  draw.line(P(x - 7, ytop - 8), P(x - 1, ytop - 5), P(x - 4, ytop - 2), close: true, fill: c-ink, stroke: none)
  draw.line(P(x, ytop + 20), P(x, ypipe), stroke: 1.0pt + c-ink)
}

// 泵（圆 + 内接黑三角 + 顶部短轴）
#let pump(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.1pt + c-ink)
  let tri = ((x - r * 0.38, y - r * 0.42), (x - r * 0.38, y + r * 0.42), (x + r * 0.52, y))
  draw.line(..tri.map(p => P(p.at(0), p.at(1))), close: true, fill: c-ink, stroke: none)
  draw.line(P(x, y - r), P(x, y - r - 15), stroke: 1.1pt + c-ink)
}

// 阀（上下两条向中心收拢的弧 + 斜穿箭头）
#let valve(x, y) = {
  let top-pts = range(13).map(i => {
    let t = -1 + 2 * i / 12
    (x + 38 * t, y - 22 + 22 * (1 - t * t))
  })
  let bot-pts = range(13).map(i => {
    let t = -1 + 2 * i / 12
    (x + 38 * t, y + 22 - 22 * (1 - t * t))
  })
  draw.line(..top-pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-ink)
  draw.line(..bot-pts.map(p => P(p.at(0), p.at(1))), stroke: 1.0pt + c-ink)
  draw.line(P(x - 25, y + 16), P(x + 20, y - 16), stroke: 1.1pt + c-ink)
  draw.line(P(x + 27, y - 22), P(x + 13, y - 20), P(x + 22, y - 7), close: true, fill: c-ink, stroke: none)
}

// 旁通阀（蝴蝶结 + P 小圆）
#let bypass-valve(x, y) = {
  draw.line(..((x - 23, y - 14), (x - 23, y + 14), (x, y)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.1pt + c-ink)
  draw.line(..((x + 23, y - 14), (x + 23, y + 14), (x, y)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.1pt + c-ink)
  draw.line(P(x, y - 14), P(x, y - 26), stroke: 1.0pt + c-ink)
  draw.circle(P(x, y - 36), radius: 9 * u, fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(x, y - 36), text(size: 8pt, style: "italic")[P], anchor: "center")
}

// 向上箭头
#let up-arrow(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1 + 10), stroke: 1.0pt + c-ink)
  draw.line(P(x, y1), P(x - 6, y1 + 14), P(x + 6, y1 + 14), close: true, fill: c-ink, stroke: none)
}

// 一组旁路支路：左竖管 xL、右竖管 xR、底部阀 xv、顶箭头高度 ytip
#let bypass(xL, xR, xv) = {
  draw.line(P(xL, 160), P(xL, 265), P(xv - 23, 265), stroke: 1.0pt + c-ink)
  draw.line(P(xv + 23, 265), P(xR, 265), P(xR, 160), stroke: 1.0pt + c-ink)
  bypass-valve(xv, 265)
  up-arrow(xL, 160, 120)
  up-arrow(xR, 160, 120)
}

#canvas({
  draw.rect(P(0, 0), P(895, 397), fill: white, stroke: none)

  // 虚线框
  draw.rect(P(120, 92), P(345, 386), fill: none, stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  draw.rect(P(505, 92), P(720, 386), fill: none, stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  draw.content(P(160, 42), text(size: 10.5pt)[泵], anchor: "center")
  draw.content(P(160, 68), text(size: 10pt)[（模拟磨损）], anchor: "center")
  draw.content(P(560, 42), text(size: 10.5pt)[阀], anchor: "center")
  draw.content(P(560, 68), text(size: 10pt)[（模拟磨损）], anchor: "center")

  // 主管路
  draw.line(P(10, 160), P(865, 160), stroke: 1.3pt + c-ink)
  draw.line(P(878, 160), P(858, 153), P(858, 167), close: true, fill: c-ink, stroke: none)

  // 压力传感器
  sensor(95, 99, 160)
  sensor(425, 99, 160)
  sensor(800, 99, 160)
  for xx in (95, 425, 800) {
    draw.content(P(xx, 224), text(size: 9.5pt)[压力], anchor: "center")
    draw.content(P(xx, 251), text(size: 9.5pt)[传感器], anchor: "center")
  }

  // 泵与阀
  pump(245, 160, 33)
  valve(620, 160)

  // 旁路支路
  bypass(130, 315, 210)
  bypass(510, 685, 600)
  draw.content(P(140, 292), text(size: 10.5pt)[旁路], anchor: "west")
  draw.content(P(140, 322), text(size: 10.5pt)[带旁通阀], anchor: "west")
  draw.content(P(513, 292), text(size: 10.5pt)[旁路], anchor: "west")
  draw.content(P(513, 322), text(size: 10.5pt)[带旁通阀], anchor: "west")
})
