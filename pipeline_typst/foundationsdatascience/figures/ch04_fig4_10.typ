// 图 4.10：(a) 三层嵌套方形网格；(b) 0、1、2、3 各层间并联电阻数目的递推
#set page(width: 15cm, height: 7.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1585.0
#let PH = 828.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (a) 7×7 方格与三层粗线方框 ----------
  let gx0 = 20
  let gy0 = 20
  let cell = 100
  let n = 7
  // 细网格
  for i in range(n + 1) {
    draw.line(P(gx0 + i * cell, gy0), P(gx0 + i * cell, gy0 + n * cell), stroke: 0.8pt)
    draw.line(P(gx0, gy0 + i * cell), P(gx0 + n * cell, gy0 + i * cell), stroke: 0.8pt)
  }
  // 三层粗方框：外层（0..7）、中层（1..6）、内层（2..5）
  for (a, b) in ((0, 7), (1, 6), (2, 5)) {
    draw.rect(P(gx0 + a * cell, gy0 + a * cell), P(gx0 + b * cell, gy0 + b * cell), stroke: 1.8pt, fill: none)
  }
  draw.content(P(gx0 + 3.5 * cell, 785), anchor: "center", text(size: 13pt)[$(a)$])

  // ---------- (b) 并联电阻数目的链式示意 ----------
  let py = 400
  let xs = (850, 1020, 1190, 1360)
  draw.line(P(xs.at(0), py), P(1550, py), stroke: 1.4pt)
  for i in range(4) {
    draw.circle(P(xs.at(i), py), radius: 12 * u, fill: black)
    draw.content(P(xs.at(i), py - 48), anchor: "center", text(size: 13pt)[$#i$])
  }
  // 节点间的并联电阻数目
  for (i, lab) in ((0, "4"), (1, "12"), (2, "20")) {
    draw.content(P((xs.at(i) + xs.at(i + 1)) / 2, py + 55), anchor: "center", text(size: 12pt)[$#lab$])
  }
  // 右侧省略号
  for k in range(3) {
    draw.circle(P(1560 + k * 16, py), radius: 3 * u, fill: black)
  }
  // 说明文字
  draw.content(P(1100, 530), anchor: "center", text(size: 15pt)[并联电阻])
  draw.content(P(1100, 590), anchor: "center", text(size: 15pt)[数目])
  draw.content(P(1100, 785), anchor: "center", text(size: 13pt)[$(b)$])
})
