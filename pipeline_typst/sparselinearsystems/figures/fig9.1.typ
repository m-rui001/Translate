// 图 9.1 行/列重排前后的稀疏矩阵模式（手工 CeTZ 重绘）
// 三幅 6x6 矩阵，f 表示填充元素。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1068
#let H = 231
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let pats = (
  ("***...", "**f***", "*f*f f f".replace(" ", ""), ".*f***", ".*f***", ".*f***"),
  ("***.**", "**f.**", "*f**ff", "..**ff", "**ff**", "**ff**"),
  ("**..**", "**..**", "..**..", "..**..", "**..**", "**..**"),
)
#let cols = (
  (86.6, 127.1, 169.1, 211.1, 253.1, 295.1),
  (446.6, 487.1, 529.1, 571.1, 613.1, 655.1),
  (806.6, 846.1, 885.6, 925.6, 965.1, 1004.6),
)
#let rowys = (6.5, 36.0, 67.0, 98.0, 128.4, 159.4)
#let lblx = (33.4, 393.6, 753.5)
#let rowlabels = (
  ("1", "2", "3", "4", "5", "6"),
  ("2", "4", "1", "3", "5", "6"),
  ("2", "4", "1", "3", "5", "6"),
)

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for k in range(3) {
    let cs = cols.at(k)
    paren(P, cs.at(0) - 22, cs.at(0) - 7, -6, 172, st: 1.15pt + ink)
    paren(P, cs.at(5) + 26, cs.at(5) + 11, -6, 172, st: 1.15pt + ink)
    for r in range(6) {
      lab(P, lblx.at(k), rowys.at(r), rowlabels.at(k).at(r), fs: 10.5pt)
      for c in range(6) {
        let ch = pats.at(k).at(r).at(c)
        if ch == "*" { star(P, cs.at(c), rowys.at(r)) } else if ch == "f" {
          flet(P, cs.at(c), rowys.at(r))
        }
      }
    }
  }
})
