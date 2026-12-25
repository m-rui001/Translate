// 图 15.17：波矢相加示意（K₁、K₂ 与水平合成矢量 K₁ + K₂ 及夹角 θ）
#set page(width: 14cm, height: 7.54cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 20pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 292
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 原点
  let O = (10, 145)
  // 三分量箭头
  draw.line(P(O.at(0), O.at(1)), P(268, 8), stroke: 2.2pt + ink)
  draw.line(P(268, 8), P(246, 14), stroke: 2.2pt + ink)
  draw.line(P(268, 8), P(250, 22), stroke: 2.2pt + ink)
  draw.line(P(O.at(0), O.at(1)), P(252, 276), stroke: 2.2pt + ink)
  draw.line(P(252, 276), P(244, 254), stroke: 2.2pt + ink)
  draw.line(P(252, 276), P(236, 260), stroke: 2.2pt + ink)
  draw.line(P(O.at(0), O.at(1)), P(530, 145), stroke: 2.4pt + ink)
  draw.line(P(530, 145), P(508, 137), stroke: 2.4pt + ink)
  draw.line(P(530, 145), P(508, 153), stroke: 2.4pt + ink)
  // 虚线（矢量差/合成关系）
  draw.line(P(268, 8), P(528, 142), stroke: (paint: ink, thickness: 1.6pt, dash: (8pt, 5pt)))
  // 角度弧（上矢量到水平、下矢量到水平）
  let arc1 = range(0, 21).map(i => {
    let a = -32deg + i * 1.6deg
    P(10 + 95 * calc.cos(a), 145 + 95 * calc.sin(a))
  })
  draw.line(..arc1, stroke: 1.4pt + ink)
  let arc2 = range(0, 21).map(i => {
    let a = 32deg - i * 1.6deg
    P(10 + 95 * calc.cos(a), 145 + 95 * calc.sin(a))
  })
  draw.line(..arc2, stroke: 1.4pt + ink)
  // 标注
  draw.content(P(95, 48), anchor: "center", text(size: 22pt, fill: ink)[K$sub[1]$])
  draw.content(P(95, 230), anchor: "center", text(size: 22pt, fill: ink)[K$sub[2]$])
  draw.content(P(165, 180), anchor: "center", text(size: 22pt, fill: ink)[θ])
  draw.content(P(318, 188), anchor: "center", text(size: 22pt, fill: ink)[K$sub[1]$ + K$sub[2]$])
})
