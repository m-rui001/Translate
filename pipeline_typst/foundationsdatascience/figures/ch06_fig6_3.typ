// 图 6.3：阈值 t 对应的舍弃区域与最小值出现条件
#set page(width: 15cm, height: 4.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1486.0
#let PH = 487.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左上角 t
  draw.content(P(30, 45), anchor: "center", text(size: 30pt)[$t$])

  // 水平轴
  draw.line(P(485, 115), P(1450, 115), stroke: 1.8pt)
  // 三个刻度
  for x in (710, 940, 1170) {
    draw.line(P(x, 80), P(x, 150), stroke: 1.4pt)
  }
  draw.content(P(710, 200), anchor: "center", text(size: 20pt)[$frac(M, 6 d)$])
  draw.content(P(940, 200), anchor: "center", text(size: 20pt)[$frac(M, d)$])
  draw.content(P(1170, 200), anchor: "center", text(size: 20pt)[$frac(6 M, d)$])

  // 左侧花括号
  draw.line(P(480, 275), P(500, 250), P(640, 250), P(660, 235), P(680, 250), P(820, 250), P(840, 275), stroke: 3.0pt)
  // 右侧花括号
  draw.line(P(1165, 275), P(1185, 250), P(1325, 250), P(1345, 235), P(1365, 250), P(1440, 250), P(1460, 275), stroke: 3.0pt)

  draw.content(P(660, 385), anchor: "center", text(size: 17pt)[
    Min here if \
    there exists \
    $i, h(b_i) <= frac(M, 6 d)$
  ])
  draw.content(P(1345, 385), anchor: "center", text(size: 17pt)[
    Min here \
    if for all $i$, \
    $h(b_i) >= frac(6 M, d)$
  ])
})
