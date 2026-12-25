// 图 10.4 稀疏因子分解一步后的填充（手工 CeTZ 重绘）
// 三幅 6x6 矩阵；δ 表示第 1 行/列中的小绝对值元素，f 表示填充元素。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1068
#let H = 320
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let pats = (
  ("**d...", "**..**", "d.**..", "..**..", ".*..**", ".*..**"),
  ("*....." , "**....", "..*...", "..**..", ".*..*.", ".*..**"),
  ("*....." , "df*...", ".**...", ".*..*.", ".*..**", ".*..**"),
)
#let cols = (
  (153.4, 189.0, 224.8, 260.6, 296.3, 332.0),
  (424.0, 459.7, 495.6, 531.3, 567.0, 603.0),
  (694.3, 731.2, 767.7, 803.6, 839.2, 875.1),
)
#let rowys = (166.9, 195.4, 223.8, 253.5, 281.7, 310.4)

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for k in range(3) {
    let cs = cols.at(k)
    paren(P, cs.at(0) - 24, cs.at(0) - 9, 153, 323, st: 1.2pt + ink)
    paren(P, cs.at(5) + 26, cs.at(5) + 11, 153, 323, st: 1.2pt + ink)
    for r in range(6) {
      for c in range(6) {
        let ch = pats.at(k).at(r).at(c)
        let x = cs.at(c)
        let y = rowys.at(r)
        if ch == "*" { star(P, x, y) } else if ch == "f" {
          flet(P, x, y)
        } else if ch == "d" {
          dsym(P, x, y)
        }
      }
    }
  }
})
