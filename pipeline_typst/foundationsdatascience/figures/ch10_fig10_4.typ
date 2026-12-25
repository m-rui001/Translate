// 图 10.4：树（trees）与基因组位置的矩阵分解：基因型 = 树 × 权重，表型为外部表现
#set page(width: 15cm, height: 8.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1625.0
#let PH = 935.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左侧大横框
  draw.rect(P(170, 85), P(895, 365), stroke: 1.1pt, fill: none)
  draw.content(P(535, 42), anchor: "center", text(size: 14pt)[基因组位置])
  draw.content(P(70, 225), anchor: "center", text(size: 14pt)[树])

  // 中间高竖框（基因型）
  draw.rect(P(950, 78), P(1020, 778), stroke: 1.1pt, fill: none)
  draw.content(P(985, 840), anchor: "center", text(size: 14pt)[
    基因型：\
    内部编码
  ])

  // 等号
  draw.content(P(1065, 195), anchor: "center", text(size: 18pt)[$=$])

  // 右侧窄竖框
  draw.rect(P(1120, 78), P(1190, 365), stroke: 1.1pt, fill: none)
  // 右侧说明
  draw.content(P(1040, 430), anchor: "north-west", text(size: 14pt)[
    表型：外在表现 \
    与可观测特征
  ])
})
