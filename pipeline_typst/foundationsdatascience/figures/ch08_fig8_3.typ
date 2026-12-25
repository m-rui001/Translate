// 图 8.3：二项分布与幂律分布的形状对比
#set page(width: 14cm, height: 8.32cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1243.0
#let PH = 739.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

// 由锚点线性插值生成光滑折线
#let poly(anchors) = {
  let pts = ()
  for i in range(anchors.len() - 1) {
    let (xa, ya) = anchors.at(i)
    let (xb, yb) = anchors.at(i + 1)
    for j in range(10) {
      let t = j / 10
      pts.push(P(xa + (xb - xa) * t, ya + (yb - ya) * t))
    }
  }
  pts.push(P(..anchors.at(anchors.len() - 1)))
  pts
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(15, 10), P(15, 690), stroke: 1.2pt)
  draw.line(P(15, 690), P(1225, 690), stroke: 1.2pt)

  // 二项分布：单峰，先升后降并拖尾
  let binom = ((15, 420), (55, 330), (100, 250), (150, 195), (200, 172),
    (260, 185), (320, 250), (380, 365), (440, 500), (500, 610), (560, 665),
    (620, 682), (700, 687), (850, 690))
  draw.line(..poly(binom), stroke: 1.4pt)

  // 幂律分布：从左上角单调凸衰减至右下
  let power = ((15, 15), (28, 130), (50, 240), (85, 330), (135, 400),
    (205, 455), (300, 505), (430, 550), (590, 592), (790, 632), (1010, 665), (1230, 686))
  draw.line(..poly(power), stroke: 1.4pt)

  // 标签与箭头
  draw.content(P(720, 355), anchor: "center", text(size: 18pt)[二项分布])
  draw.line(P(505, 360), P(380, 360), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
  draw.content(P(895, 495), anchor: "center", text(size: 18pt)[幂律分布])
  draw.line(P(730, 505), P(655, 560), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.8))
})
