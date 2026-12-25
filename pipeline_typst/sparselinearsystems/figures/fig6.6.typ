// 图 6.6 对称剪枝 / 对称路径剪枝后的稀疏模式（手工 CeTZ 重绘）
// 三幅 6x6 矩阵：左为原始 S{L+U}；中、右为剪枝后的模式。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1068
#let H = 216
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let pats = (
  ("*#..#*", "##....", "..#..#", ".#.###", "...###", "#..###"),
  ("*#..#*", "##....", "..#..#", ".#.##.", "...###", "#...##"),
  ("*#...*", "##....", "..#..#", ".#.##.", "...###", "....##"),
)
#let colx = (
  (82, 119, 155.5, 192, 228, 265),
  (453, 490, 526, 563, 600, 636),
  (824, 861, 898, 934, 971, 1008),
)
#let rowys = (4, 34, 62, 90.5, 118.5, 146.5)

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for k in range(3) {
    let cs = colx.at(k)
    let brl = cs.at(0) - 24
    let brr = cs.at(5) + 24
    paren(P, brl, brl + 15, -8, 158, st: 1.2pt + ink)
    paren(P, brr, brr - 15, -8, 158, st: 1.2pt + ink)
    for r in range(6) {
      lab(P, cs.at(0) - 52, rowys.at(r), str(r + 1), fs: 10pt)
      for c in range(6) {
        if pats.at(k).at(r).at(c) == "*" { star(P, cs.at(c), rowys.at(r)) }
      }
    }
  }
})
