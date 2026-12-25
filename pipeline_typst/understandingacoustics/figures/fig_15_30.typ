// 图 15.30：五个波形片段的退化/变形序列（正弦、激波、三角波、锯齿波与调幅波）
#set page(width: 14cm, height: 1.34cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 107
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(40)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 波形 1：完整正弦波（周期约 150）
  let w1 = range(0, 166).map(x => P(x, 50 - 42 * calc.cos(2 * calc.pi * (x - 75) / 150)))
  draw.line(..w1, stroke: 1.8pt + ink)
  // 波形 2：上凸上升 + 垂直跌落 + 线性恢复
  let w2 = range(0, 76).map(i => {
    let t = i / 75
    P(220 + t * 75, 60 - 48 * calc.pow(t, 2.2))
  })
  draw.line(..w2, stroke: 1.8pt + ink)
  draw.line(P(295, 12), P(295, 88), stroke: 1.8pt + ink)
  draw.line(P(295, 88), P(400, 55), stroke: 1.8pt + ink)
  // 波形 3：线性上升 + 垂直跌落 + 线性恢复
  draw.line(P(430, 62), P(530, 10), stroke: 1.8pt + ink)
  draw.line(P(530, 10), P(530, 76), stroke: 1.8pt + ink)
  draw.line(P(530, 76), P(610, 55), stroke: 1.8pt + ink)
  // 波形 4：微凸上升 + 垂直跌落 + 线性恢复
  draw.line(P(665, 60), P(752, 38), stroke: 1.8pt + ink)
  draw.line(P(752, 38), P(752, 78), stroke: 1.8pt + ink)
  draw.line(P(752, 78), P(845, 55), stroke: 1.8pt + ink)
  // 波形 5：平滑起伏的调幅波
  let w5 = range(0, 216).map(x => P(890 + x, 56 - 17 * calc.sin(2 * calc.pi * x / 215) + 12 * calc.sin(2 * calc.pi * x / 107.5)))
  draw.line(..w5, stroke: 1.8pt + ink)
})
