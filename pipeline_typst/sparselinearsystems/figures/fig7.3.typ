// 图 7.3 非对称矩阵 A 与 A^T 的二分匹配（手工 CeTZ 重绘）
// 左：A 的稀疏模式（蓝色为匹配边）；中：A^T；右：压缩后的 3x3 模式。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 888
#let H = 205
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let patA = (
  "*.*..",
  "..***",
  "**.**",
  "..***",
  "..*..",
)
#let patB = (
  "*.*..",
  "***..",
  "..***",
  "..***",
  "..*..",
)
#let rows5 = (17.5, 58.5, 98.5, 139.5, 180.5)
#let colsA = (36, 87, 138, 189, 240)
#let colsB = (390.5, 441.5, 492.5, 543.5, 594.5)
// 蓝色（已匹配）位置
#let blueA = ((0, 1), (1, 4), (2, 0), (3, 3), (4, 2))
#let blueB = ((0, 1), (1, 0), (2, 4), (3, 3), (4, 2))

#let draw5(cs, pat, bl) = {
  paren(P, cs.at(0) - 24, cs.at(0) - 9, -12, 195, st: 1.1pt + ink)
  paren(P, cs.at(4) + 29, cs.at(4) + 14, -12, 195, st: 1.1pt + ink)
  for r in range(5) {
    lab(P, cs.at(0) - 55, rows5.at(r), str(r + 1), fs: 10.5pt)
    for c in range(5) {
      if pat.at(r).at(c) == "*" {
        let col = if (r, c) in bl { blue } else { ink }
        star(P, cs.at(c), rows5.at(r), col: col)
      }
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw5(colsA, patA, blueA)
  draw5(colsB, patB, blueB)
  // 右侧压缩矩阵（3x3，仅显示 3 行）
  let c3 = (745, 796, 847)
  let r3 = (58.5, 98.5, 139.5)
  paren(P, 721.5, 736.5, 43, 155, st: 1.1pt + ink)
  paren(P, 875, 860, 43, 155, st: 1.1pt + ink)
  let p3 = ("***", "**.", "*.*")
  for r in range(3) {
    for c in range(3) {
      if p3.at(r).at(c) == "*" { star(P, c3.at(c), r3.at(r)) }
    }
  }
})
