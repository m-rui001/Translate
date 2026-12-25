// 图 8.6：期望值与“至少出现一次”的概率对比示意
#set page(width: 16cm, height: 5.66cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1504.0
#let PH = 532.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 主体矩形框
  draw.rect(P(18, 18), P(1448, 343), stroke: 1.4pt, fill: none)
  // 右侧窄矩形
  draw.rect(P(1163, 18), P(1448, 343), stroke: 1.4pt, fill: none)

  // 左侧说明文字
  draw.content(P(610, 300), anchor: "center", text(size: 20pt)[没有项])

  // 右侧说明文字
  draw.content(P(1305, 150), anchor: "center", text(size: 13pt)[
    10% 的图中 \
    至少出现 \
    一次该项
  ])

  // 底部不等式与文字
  draw.content(P(600, 470), anchor: "center", text(size: 20pt)[$E(x) >= 0.1$])
  draw.content(P(1330, 460), anchor: "center", text(size: 13pt)[
    对 10% 的图，\
    $x >= 1$
  ])
})
