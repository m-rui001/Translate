// 图 8.10 对称矩阵的秩揭示 / 行列重排模式（手工 CeTZ 重绘）
// 三幅 5x5 矩阵，⊗ 表示已处理的主元行/列，f 表示填充元素。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1068
#let H = 192
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let pats = (
  ("***.*", ".*c*.", "*.*.*", ".***.", "**..*"),
  ("*.*..", ".****", ".*.**", "*c**.", ".**.*"),
  ("**...", "**.*.", ".****", "..***", ".**f*"),
)
#let cols = (
  (160.5, 198.1, 235.1, 275.5, 316.1),
  (469.1, 506.5, 546.5, 587.1, 624.5),
  (777.5, 815.1, 852.1, 890.5, 929.1),
)
#let rowys = (6.5, 35.5, 64.5, 93.5, 122.5)
#let lblx = (110.5, 419.5, 728.0)
#let rowlabels = (
  ("1", "2", "3", "4", "5"),
  ("2", "1", "3", "4", "5"),
  ("2", "4", "1", "3", "5"),
)

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for k in range(3) {
    let cs = cols.at(k)
    paren(P, cs.at(0) - 24, cs.at(0) - 9, -5, 134, st: 1.2pt + ink)
    paren(P, cs.at(4) + 26, cs.at(4) + 11, -5, 134, st: 1.2pt + ink)
    for r in range(5) {
      lab(P, lblx.at(k), rowys.at(r), rowlabels.at(k).at(r), fs: 10.5pt)
      for c in range(5) {
        let ch = pats.at(k).at(r).at(c)
        let x = cs.at(c)
        let y = rowys.at(r)
        if ch == "*" {
          star(P, x, y)
        } else if ch == "c" {
          // 带圆圈的星号
          draw.circle(P(x, y), radius: 10 * u, stroke: (paint: ink, thickness: 0.8pt))
          star(P, x, y, rr: 3.8, th: 0.85pt)
        } else if ch == "f" {
          flet(P, x, y)
        }
      }
    }
  }
})
