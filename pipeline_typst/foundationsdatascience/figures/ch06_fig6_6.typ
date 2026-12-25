// 图 6.6：集合 A 与 B 的交叉标记（A 中部分元素对应到 B 中的位置）
#set page(width: 16cm, height: 1.72cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1863.0
#let PH = 200.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 画一个 × 标记
#let xmark(x, y) = {
  let s = 20
  draw.line(P(x - s, y - s), P(x + s, y + s), stroke: 1.2pt)
  draw.line(P(x - s, y + s), P(x + s, y - s), stroke: 1.2pt)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 上方集合 A
  draw.content(P(560, 68), anchor: "center", text(size: 24pt)[$A$])
  draw.line(P(615, 65), P(1845, 65), stroke: 1.2pt)
  for x in (800, 905, 1190, 1450, 1565, 1800) {
    xmark(x, 65)
  }

  // 下方集合 B
  draw.content(P(35, 180), anchor: "center", text(size: 24pt)[$B$])
  draw.line(P(90, 180), P(1400, 180), stroke: 1.2pt)
  for x in (190, 425, 505, 585, 870, 1010, 1170) {
    xmark(x, 180)
  }

  // 从 A 指向 B 的三条箭头
  for (xa, xb) in ((800, 810), (905, 915), (1190, 1200)) {
    draw.line(P(xa, 115), P(xb, 150), stroke: 1.1pt, mark: (end: "stealth", fill: black, scale: 0.7))
  }
})
