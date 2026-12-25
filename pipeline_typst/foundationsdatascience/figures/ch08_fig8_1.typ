// 图 8.1：随机图中巨型连通分量出现的相变（概率随平均度数的 S 形曲线）
#set page(width: 16cm, height: 6.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1969.0
#let PH = 836.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(330, 20), P(330, 760), stroke: 1.1pt)
  draw.line(P(330, 760), P(1940, 760), stroke: 1.1pt)

  // 两条水平虚线（o(1) 与 1-o(1)）
  draw.line(P(330, 80), P(1690, 80), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(330, 685), P(900, 685), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // S 形曲线
  let pts = range(0, 61).map(i => {
    let x = 330 + i / 60 * 1610
    let t = (i / 60 - 0.58) * 9
    let s = 1 / (1 + calc.exp(-t))
    P(x, 760 - 40 - s * 640)
  })
  draw.line(..pts, stroke: 1.3pt)

  // 竖直虚线：x = 1-ε 与 1+ε
  draw.line(P(755, 685), P(755, 760), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(1785, 80), P(1785, 760), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // 坐标标签
  draw.content(P(160, 70), anchor: "center", text(size: 15pt)[$1 - o(1)$])
  draw.content(P(200, 690), anchor: "center", text(size: 15pt)[$o(1)$])
  draw.content(P(140, 420), anchor: "center", text(size: 14pt)[
    巨型 \
    连通分量 \
    的概率
  ])
  draw.content(P(755, 805), anchor: "center", text(size: 15pt)[$1 - epsilon$])
  draw.content(P(1785, 805), anchor: "center", text(size: 15pt)[$1 + epsilon$])
  draw.content(P(1130, 820), anchor: "center", text(size: 15pt)[每人朋友数的期望])
})
