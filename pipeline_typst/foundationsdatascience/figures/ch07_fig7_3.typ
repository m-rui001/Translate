// 图 7.3：四个球（上方两个大球、下方两个小球）的公切线构成距离/间隔示意
#set page(width: 9cm, height: 14.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 625.0
#let PH = 1005.0
#let u = 9cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 四个球
  let A = (170, 175)
  let B = (448, 170)
  let C = (182, 895)
  let D = (450, 895)
  let rA = 150
  let rB = 152
  let rC = 78
  let rD = 78

  draw.circle(P(..A), radius: rA * u, stroke: 1.2pt)
  draw.circle(P(..B), radius: rB * u, stroke: 1.2pt)
  draw.circle(P(..C), radius: rC * u, stroke: 1.2pt)
  draw.circle(P(..D), radius: rD * u, stroke: 1.2pt)

  // 外侧公切线（左、右）
  draw.line(P(20, 175), P(102, 872), stroke: 1.0pt)
  draw.line(P(600, 170), P(530, 872), stroke: 1.0pt)
  // 上方两球之间的外公切线
  draw.line(P(80, 10), P(560, 10), stroke: 1.0pt)
  // 两条交叉内公切线
  draw.line(P(250, 55), P(420, 830), stroke: 1.0pt)
  draw.line(P(370, 50), P(210, 830), stroke: 1.0pt)
  // 下方两球之间的外公切线
  draw.line(P(115, 985), P(515, 985), stroke: 1.0pt)
})
