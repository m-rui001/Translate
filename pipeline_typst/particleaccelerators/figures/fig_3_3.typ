// 图 3.3  各大陆/地区回旋加速器数量随年份的增长（曲线 a–f）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 10.65cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 886
#let H = 726
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#let green = rgb("#2f8f5f")
#let blackc = rgb("#222")
// 曲线配色
#let cols = (blackc, red, blue, green, rgb("#8a5a2b"), rgb("#444"))
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 绘图框：x 1940–2010，y 0–600
  let X(x0) = 90 + (x0 - 1940) * 11.2
  let Y(y0) = 620 - y0 * 0.83
  draw.rect(P(90, 120), P(874, 620), stroke: (paint: black, thickness: 0.5pt), fill: none)
  for k in range(15) {
    let x = X(1940 + k * 5)
    draw.line(P(x, 620), P(x, 612), stroke: 0.4pt)
    draw.content(P(x, 632), anchor: "center", text(5.5pt)[#(1940 + k * 5)])
  }
  for k in range(7) {
    let y = Y(k * 100)
    draw.line(P(90, y), P(98, y), stroke: 0.4pt)
    draw.content(P(82, y), anchor: "east", text(5.5pt)[#(k * 100)])
  }
  draw.content(P(480, 690), anchor: "center", text(7pt)[Year])
  draw.content(P(30, 370), anchor: "center", text(7pt, rotate(-90deg)[数目]))
  // 六条增长曲线（近似终值 100/130/160/240/330/560，起始年不同）
  let final = (95, 110, 150, 220, 330, 560)
  let start = (1968, 1960, 1956, 1948, 1944, 1940)
  for j in range(6) {
    let pts = ()
    for k in range(29) {
      let yr = 1940 + k * 2.5
      let t = calc.max(0, yr - start.at(j)) / (2010 - start.at(j))
      let v = final.at(j) * t * t * (0.85 + 0.15 * t)
      pts.push(P(X(yr), Y(v)))
    }
    draw.line(..pts, stroke: (paint: cols.at(j), thickness: 1.4pt))
  }
  // 曲线末端字母标注
  for j in range(6) {
    let letter = ("a", "b", "c", "d", "e", "f").at(j)
    draw.content(P(882, Y(final.at(j)) + 4), anchor: "west", text(6pt, weight: "bold")[#letter])
  }
  // 图例框
  draw.rect(P(530, 150), P(868, 360), stroke: (paint: black, thickness: 0.4pt), fill: rgb("#fbfbfb"))
  for j in range(6) {
    let letter = ("a", "b", "c", "d", "e", "f").at(j)
    let y = 180 + j * 30
    draw.line(P(548, y), P(580, y), stroke: (paint: cols.at(j), thickness: 1.4pt))
    draw.content(P(588, y), anchor: "west", text(5.2pt)[#letter ...])
  }
})
