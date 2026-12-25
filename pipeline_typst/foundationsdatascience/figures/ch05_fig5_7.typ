// 图 5.7：误差（Error）随权重（Weights）变化的示意图（分段线性曲线）
#set page(width: 14cm, height: 5.29cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 875.0
#let PH = 329.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(142, 15), P(142, 258), stroke: 1.4pt)
  draw.line(P(142, 258), P(865, 258), stroke: 1.4pt)
  draw.content(P(70, 125), anchor: "center", text(size: 19pt)[误差])
  draw.content(P(480, 300), anchor: "center", text(size: 19pt)[权重])

  // 分段线性误差曲线
  let pts = ((142, 58), (365, 125), (490, 240), (605, 130), (850, 70))
  draw.line(..pts.map(p => P(..p)), stroke: 1.4pt)
})
