// 图 4.4 不同生活史阶段的存活数量（进入该龄期的数量随阶段下降）
// 原图 903×952 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 952
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 各阶段数量（自原图量取近似值）
#let pts = (
  (1, 23300), (2, 12200), (3, 10400), (4, 9000),
  (5, 8100), (6, 7200), (7, 5100), (8, 2600),
)
#let stages = ("卵", "1龄", "2龄", "3龄", "4龄", "5龄", "蛹", "成虫")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 200
  let x1 = 880
  let y0 = 24
  let y1 = 742

  // y 轴刻度 0–25000（每 5000）
  for v in range(0, 25001, step: 5000) {
    let y = y1 - (y1 - y0) * v / 25000
    draw.line(P(x0 - 10, y), P(x0, y), stroke: 1pt)
    draw.content(P(x0 - 18, y), anchor: "east", text(size: 13pt)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.4pt + rgb("#222222"))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.4pt + rgb("#222222"))

  let n = pts.len()
  let pitch = (x1 - x0) / n
  let xOf(i) = x0 + pitch * (i + 0.5)
  let yOf(v) = y1 - (y1 - y0) * v / 25000

  // 折线与圆点
  let poly = ()
  for (i, (st, v)) in pts.enumerate() {
    poly.push(P(xOf(i), yOf(v)))
  }
  draw.line(..poly, stroke: 2pt + rgb("#111111"))
  for (i, (st, v)) in pts.enumerate() {
    draw.circle(P(xOf(i), yOf(v)), radius: 13 * u, fill: rgb("#111111"), stroke: none)
    // 刻度
    draw.line(P(xOf(i), y1), P(xOf(i), y1 + 10), stroke: 1pt)
    draw.content(P(xOf(i), y1 + 24), anchor: "north", text(size: 16pt)[#stages.at(i)])
  }

  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 145), anchor: "north", text(size: 17pt)[生活史阶段])
  draw.content(P(48, (y0 + y1) / 2), anchor: "center",
    text(size: 20pt)[#rotate(-90deg, reflow: true)[进入该龄期的数量]])
})
