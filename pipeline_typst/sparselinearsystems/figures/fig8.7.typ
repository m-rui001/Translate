// 图 8.7 符号 Cholesky / LDL^T 分解的稀疏模式（手工 CeTZ 重绘）
// 7x7 矩阵；⊗ 表示消去时产生取消（或已填满）的元素。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1068
#let H = 334
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let pats = (
  ("**.....", "****...", ".***...", ".***.*.", "....**.", "...****", ".....O*"),
  ("***....", "O***...", "OO***..", ".OO***.", "..OO***", "...OO**", "....OO*"),
  ("**.....", "O***...", ".O**...", ".OO*.*.", "....**.", "...OO**", ".....O*"),
)
#let cols = (
  (58, 97, 136, 175, 214, 254, 293),
  (387, 431, 477, 520, 566, 610, 652),
  (746, 791, 835, 880, 924, 970, 1011),
)
#let rowys = (98, 124, 150, 177, 203, 229, 255)
#let brackets = ((20, 314), (356, 666), (718, 1038))

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for k in range(3) {
    let cs = cols.at(k)
    let (bl, br) = brackets.at(k)
    paren(P, bl, bl + 18, 84, 268, st: 1.3pt + ink)
    paren(P, br, br - 18, 84, 268, st: 1.3pt + ink)
    for r in range(7) {
      for c in range(7) {
        let ch = pats.at(k).at(r).at(c)
        let x = cs.at(c)
        let y = rowys.at(r)
        if ch == "*" {
          star(P, x, y, rr: 4.2, th: 0.9pt)
        } else if ch == "O" {
          draw.circle(P(x, y), radius: 9.5 * u, stroke: (paint: ink, thickness: 0.75pt))
          star(P, x, y, rr: 3.6, th: 0.8pt)
        }
      }
    }
  }
})
