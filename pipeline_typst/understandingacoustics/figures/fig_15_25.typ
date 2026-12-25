// 图 15.25：带颈部的声腔截面（颈部修正长度 dx 与腔长 L 标注）
#set page(width: 14cm, height: 5.28cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 205
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 主腔矩形
  draw.rect(P(55, 42), P(535, 158), stroke: 2.4pt + ink)
  // 左壁加厚
  draw.rect(P(55, 42), P(70, 158), fill: ink, stroke: none)
  // 左端细颈
  draw.line(P(0, 88), P(55, 88), stroke: 4pt + ink)
  draw.line(P(0, 112), P(55, 112), stroke: 4pt + ink)
  // 颈部修正虚线
  draw.line(P(97, 44), P(97, 157), stroke: (paint: luma(120), thickness: 1.6pt, dash: (7pt, 5pt)))
  // 顶部 dx 尺寸标注（两箭头向内指）
  draw.line(P(55, 20), P(55, 42), stroke: 1.4pt + luma(110))
  draw.line(P(97, 20), P(97, 42), stroke: 1.4pt + luma(110))
  draw.line(P(20, 26), P(55, 26), stroke: 1.6pt + ink)
  draw.line(P(55, 26), P(41, 20), stroke: 1.6pt + ink)
  draw.line(P(55, 26), P(41, 32), stroke: 1.6pt + ink)
  draw.line(P(97, 26), P(140, 26), stroke: 1.6pt + ink)
  draw.line(P(97, 26), P(111, 20), stroke: 1.6pt + ink)
  draw.line(P(97, 26), P(111, 32), stroke: 1.6pt + ink)
  draw.content(P(162, 26), anchor: "center", text(size: 17pt, fill: ink)[dx])
  // 底部 L 尺寸标注
  draw.line(P(70, 182), P(70, 158), stroke: 1.4pt + luma(110))
  draw.line(P(535, 182), P(535, 158), stroke: 1.4pt + luma(110))
  draw.line(P(70, 182), P(250, 182), stroke: 1.4pt + ink)
  draw.line(P(300, 182), P(535, 182), stroke: 1.4pt + ink)
  draw.line(P(70, 182), P(86, 176), stroke: 1.4pt + ink)
  draw.line(P(70, 182), P(86, 188), stroke: 1.4pt + ink)
  draw.line(P(535, 182), P(519, 176), stroke: 1.4pt + ink)
  draw.line(P(535, 182), P(519, 188), stroke: 1.4pt + ink)
  draw.content(P(275, 182), anchor: "center", text(size: 17pt, fill: ink)[L])
})
