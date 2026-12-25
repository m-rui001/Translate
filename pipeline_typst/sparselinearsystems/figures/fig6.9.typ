// 图 6.9 二部图与最大匹配（手工 CeTZ 重绘）
// 左：原二部图；右：删去匹配/交替边后的图（蓝色虚线为被删边）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 770
#let H = 519
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let R = 21
#let ys = (40, 127, 215, 302, 389, 477)
#let all-edges = (
  (1, 1), (1, 3), (2, 1), (2, 3), (2, 6), (3, 3), (3, 4),
  (4, 2), (4, 4), (5, 2), (5, 5), (6, 3), (6, 4), (6, 6),
)
// 右图用蓝色虚线删除的边
#let dashed = ((1, 3), (2, 1), (3, 4), (4, 2), (5, 5), (6, 6))

#let draw-bip(lx, rx, panel) = {
  // 所有边
  for (i, j) in all-edges {
    let x1 = lx
    let y1 = ys.at(i - 1)
    let x2 = rx
    let y2 = ys.at(j - 1)
    let dx = x2 - x1
    let dy = y2 - y1
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    let p1 = (x1 + ux * (R + 2), y1 + uy * (R + 2))
    let p2 = (x2 - ux * (R + 2), y2 - uy * (R + 2))
    let is-dash = panel == 2 and (i, j) in dashed
    let st = if is-dash {
      (paint: blue, thickness: 1.15pt, dash: (6pt, 4pt))
    } else {
      (paint: ink, thickness: 1.1pt)
    }
    draw.line(P(..p1), P(..p2), stroke: st)
  }
  // 节点
  for i in range(6) {
    node(P, u, lx, ys.at(i), R, str(i + 1), fs: 13.5pt, st: 1.0pt + ink)
    node(P, u, rx, ys.at(i), R, str(i + 1) + "′", fs: 13.5pt, st: 1.0pt + ink)
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw-bip(40, 302, 1)
  draw-bip(463, 724, 2)
})
