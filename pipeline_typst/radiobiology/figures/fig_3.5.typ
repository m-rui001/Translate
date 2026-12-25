// =====================================================================
// 图 3.5 —— 单链断裂（SSB）示意
// 原图：pipeline_typst/radiobiology/figures/fig_3.5.png（933×617 px）下部
// 红色虚线圆标出断裂的磷酸二酯键（DNA 交联部分见单独的图 3.4）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 933
#set page(width: 440 * u * 1cm, height: 330 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
// 原图 y 范围 305–617，向上平移 305 单位
#let P(x, y) = (x * u, -(y - 305) * u)

// 小号磷酸 / 糖 / 碱基
#let phos(x, y, r: 8) = {
  draw.circle(P(x, y), radius: r * u, fill: rgb(150, 150, 150), stroke: rgb(80, 80, 80) + 0.5pt)
  draw.content(P(x, y), text(size: 5.5pt, fill: white)[P], anchor: "center")
}
#let sug(x, y) = {
  draw.circle(P(x, y), radius: 7 * u, fill: rgb(165, 165, 165), stroke: rgb(90, 90, 90) + 0.5pt)
}
#let nuc(x, y, ch, fill: rgb(175, 175, 175)) = {
  draw.line(P(x - 7, y - 6), P(x + 6, y - 7), P(x + 9, y + 1), P(x + 3, y + 7), P(x - 7, y + 6),
    fill: fill, stroke: rgb(70, 70, 70) + 0.5pt, close: true)
  draw.content(P(x, y), text(size: 5.5pt)[#ch], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 305), P(440, 617), fill: white, stroke: none)

  // 两条灰色骨架带
  draw.rect(P(68, 318), P(128, 560), fill: rgb(236, 236, 236), stroke: none)
  draw.rect(P(300, 318), P(358, 560), fill: rgb(236, 236, 236), stroke: none)
  for (i, (y, l, r)) in ((330, [A], [T]), (392, [C], [G]), (448, [T], [A]), (502, [G], [C])).enumerate() {
    let py = y + (if calc.rem(i, 2) == 0 { 8 } else { -10 })
    phos(82, py, r: 11)
    draw.line(P(82, py), P(120, y), stroke: 1.4pt + rgb(80, 80, 80))
    sug(120, y + 10)
    draw.line(P(125, y + 10), P(165, y + 2), stroke: 1.1pt + rgb(100, 100, 100))
    nuc(190, y + 2, l)
    nuc(245, y + 2, r)
    draw.line(P(258, y + 2), P(295, y + 10), stroke: 1.1pt + rgb(100, 100, 100))
    sug(295, y + 10)
    draw.line(P(298, y + 10), P(338, py), stroke: 1.4pt + rgb(80, 80, 80))
    phos(350, py, r: 11)
    // 氢键
    draw.line(P(205, y - 2), P(230, y - 2), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: "dashed"))
    draw.line(P(205, y + 9), P(230, y + 9), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: "dashed"))
  }
  draw.content(P(210, 545), text(size: 8pt)[氢键], anchor: "center")
  // 5'/3' 箭头
  draw.content(P(20, 326), text(size: 8pt)[5'], anchor: "center")
  draw.content(P(405, 326), text(size: 8pt)[3'], anchor: "center")
  draw.line(P(12, 345), P(12, 545), stroke: 1pt + black)
  draw.line(P(12, 545), P(16, 533), stroke: 1pt + black)
  draw.line(P(12, 545), P(8, 533), stroke: 1pt + black)
  draw.line(P(418, 345), P(418, 545), stroke: 1pt + black)
  draw.line(P(418, 345), P(422, 357), stroke: 1pt + black)
  draw.line(P(418, 345), P(414, 357), stroke: 1pt + black)
  draw.content(P(20, 560), text(size: 8pt)[3'], anchor: "center")
  draw.content(P(405, 560), text(size: 8pt)[5'], anchor: "center")

  // 断裂位点：淡黄色光晕 + 红色虚线圆 + 红箭头
  draw.circle(P(345, 435), radius: (44 * u, 34 * u), fill: rgb(252, 240, 180), stroke: none)
  draw.circle(P(340, 432), radius: (44 * u, 34 * u), fill: none, stroke: (paint: rgb(215, 40, 40), thickness: 2pt, dash: "dashed"))
  draw.line(P(250, 415), P(325, 432), stroke: 3pt + rgb(215, 40, 40))
  draw.line(P(325, 432), P(310, 425), stroke: 3pt + rgb(215, 40, 40))
  draw.line(P(325, 432), P(310, 440), stroke: 3pt + rgb(215, 40, 40))
  // 标注 SSB
  draw.content(P(250, 598), text(size: 20pt)[SSB], anchor: "center")
})
