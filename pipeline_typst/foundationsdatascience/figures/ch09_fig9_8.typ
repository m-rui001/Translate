// 图 9.8：变量 c_12 与两端的约束方框（b_2 与 a_1 各恰有一个邻居）
#set page(width: 15cm, height: 7.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1334.0
#let PH = 668.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#let box(x, y, w, h, lab) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), stroke: 1.2pt, fill: white)
  draw.content(P(x, y), anchor: "center", text(size: 14pt, lab))
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let c = (625, 340)
  // 左侧汇聚线（三条）
  draw.line(P(15, 185), P(195, 340), stroke: 1.2pt)
  draw.line(P(15, 340), P(195, 340), stroke: 1.2pt)
  draw.line(P(15, 505), P(195, 340), stroke: 1.2pt)
  // 左约束框与右约束框
  box(345, 340, 280, 125, [$sum_j c_(1 j) = 1$])
  box(905, 340, 260, 125, [$sum_i c_(i 2) = 1$])
  // c12 圆与上方 w12c12 框
  draw.line(P(485, 340), P(625 - 68, 340), stroke: 1.2pt)
  draw.line(P(625 + 68, 340), P(775, 340), stroke: 1.2pt)
  draw.circle(P(..c), radius: 68 * u, fill: white, stroke: 1.2pt)
  draw.content(P(..c), anchor: "center", text(size: 14pt)[$c_(12)$])
  box(625, 155, 200, 110, [$w_(12) c_(12)$])
  draw.line(P(625, 210), P(625, 272), stroke: 1.2pt)

  // 右侧三个邻居圆
  draw.line(P(1035, 340), P(1275, 90 - 60), stroke: 1.2pt)
  draw.line(P(1035, 340), P(1270, 270), stroke: 1.2pt)
  draw.line(P(1035, 340), P(1260, 590), stroke: 1.2pt)
  for (cx, cy, lab) in ((1255, 80, [$c_(32)$]), (1255, 275, [$c_(42)$]), (1255, 590, [$c_(n 2)$])) {
    draw.circle(P(cx, cy), radius: 65 * u, fill: white, stroke: 1.1pt)
    draw.content(P(cx, cy), anchor: "center", text(size: 14pt, lab))
  }

  // 箭头与 beta/alpha
  draw.line(P(555, 480), P(465, 480), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(470, 525), anchor: "center", text(size: 15pt)[$beta(1, 2)$])
  draw.line(P(695, 480), P(775, 480), stroke: 1.2pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(760, 525), anchor: "center", text(size: 15pt)[$alpha(1, 2)$])

  // 底部说明
  draw.content(P(340, 615), anchor: "center", text(size: 16pt)[
    Constraint forcing \
    $b_2$ to have exactly \
    one neighbor
  ])
  draw.content(P(850, 615), anchor: "center", text(size: 16pt)[
    Constraint forcing \
    $a_1$ to have exactly \
    one neighbor
  ])
})
