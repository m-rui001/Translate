// 图 6.11 二部图上的匹配扩展过程（手工 CeTZ 重绘）
// 三幅二部图，蓝色边表示当前匹配或增广路径上的边。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1050
#let H = 453
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let R = 22
#let ys = (41, 115, 189, 263, 336, 409)

#let base-edges = (
  (1, 1), (1, 3), (2, 1), (2, 3), (2, 6), (3, 3), (3, 4),
  (4, 2), (4, 4), (5, 2), (5, 5), (6, 3), (6, 4), (6, 6),
)
#let blue2 = ((2, 3), (3, 3), (3, 4), (4, 2), (4, 4))
#let blue3 = ((2, 3), (3, 4), (4, 2), (6, 6))

#let draw-panel(lx, rx, panel) = {
  for (i, j) in base-edges {
    if panel == 3 and ((i, j) == (1, 1) or (i, j) == (5, 5)) { continue }
    let y1 = ys.at(i - 1)
    let y2 = ys.at(j - 1)
    let dx = rx - lx
    let dy = y2 - y1
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    let p1 = (lx + ux * (R + 2), y1 + uy * (R + 2))
    let p2 = (rx - ux * (R + 2), y2 - uy * (R + 2))
    let is-blue = (panel == 2 and (i, j) in blue2) or (panel == 3 and (i, j) in blue3)
    let col = if is-blue { blue } else { ink }
    let lw = if is-blue { 1.6pt } else { 1.1pt }
    draw.line(P(..p1), P(..p2), stroke: (paint: col, thickness: lw))
  }
  for i in range(6) {
    node(P, u, lx, ys.at(i), R, str(i + 1), fs: 13pt, st: 1.0pt + ink)
    node(P, u, rx, ys.at(i), R, str(i + 1) + "′", fs: 13pt, st: 1.0pt + ink)
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw-panel(41, 262, 1)
  draw-panel(412, 633, 2)
  draw-panel(783, 1004, 3)
})
