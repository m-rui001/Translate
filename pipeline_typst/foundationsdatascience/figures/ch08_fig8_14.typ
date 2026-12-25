// 图 8.14：两个社区/种群（左：4 个灰点；右：2 个灰点）
#set page(width: 12cm, height: 5.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 624.0
#let PH = 267.0
#let u = 12cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 左圆
  draw.circle(P(150, 133), radius: 118 * u, stroke: 1.2pt)
  for p in ((130, 72), (72, 133), (188, 133), (130, 198)) {
    draw.circle(P(..p), radius: 16 * u, fill: rgb("#888888"), stroke: 0.9pt)
  }

  // 右圆
  draw.circle(P(480, 133), radius: 118 * u, stroke: 1.2pt)
  for p in ((440, 133), (515, 133)) {
    draw.circle(P(..p), radius: 16 * u, fill: rgb("#888888"), stroke: 0.9pt)
  }
})
