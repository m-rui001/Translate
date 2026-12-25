// 图 6.1：低空间算法处理输入流并产生输出的流程示意
#set page(width: 15cm, height: 3.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1383.0
#let PH = 308.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 输入流
  draw.content(P(225, 155), anchor: "center", text(size: 13pt)[输入流 $a_1, a_2, ..., a_n$])
  draw.line(P(490, 155), P(590, 155), stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 0.8))

  // 算法方框
  draw.rect(P(595, 18), P(840, 292), stroke: 1.2pt, fill: white)
  draw.content(P(717, 155), anchor: "center", text(size: 13pt)[
    算法 \
    （低空间）
  ])

  // 输出
  draw.line(P(845, 155), P(955, 155), stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.content(P(1120, 155), anchor: "center", text(size: 13pt)[某个输出])
})
