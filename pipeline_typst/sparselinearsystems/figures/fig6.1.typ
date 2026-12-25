// 图 6.1 稀疏 LU 因子分解的列/行复制示意（手工 CeTZ 重绘）
// 左：矩阵 A；中：L 中由 u_12 != 0 引起的列复制（红色 f）；
// 右：U 中由 l_32 != 0 引起的行复制（蓝色 f），其余填充用黑色 f。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 1068
#let H = 241
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

// 面板一（矩阵 A）的稀疏模式
#let pat1 = (
  "**.....",
  ".***..*",
  "*.*.*..",
  "*..*...",
  "..*.*..",
  "...****",
  "*.....*",
)
// 面板二（L 中的列复制）
#let pat2 = (
  "**.....",
  ".***..*",
  "*r*.*..",
  "*r.*...",
  "..*.*..",
  "...****",
  "*r....*",
)
// 面板三（U 中的行复制）
#let pat3 = (
  "**.....",
  ".***..*",
  "*r*b*.b",
  "*r*k*..k",
  "..*.*..",
  "...****",
  "*rkk..*",
)

#let rowys = (5.6, 33.6, 60.6, 88.6, 116.6, 144.6, 171.6)

#let draw-panel(x0, pat, brl, brr) = {
  // 大括号
  paren(P, brl, brl + 15, -3, 183, st: 1.25pt + ink)
  paren(P, brr, brr - 15, -3, 183, st: 1.25pt + ink)
  // 行号
  for r in range(7) {
    lab(P, 30, rowys.at(r), str(r + 1), fs: 10.5pt)
  }
  // 矩阵元素
  for r in range(7) {
    let s = pat.at(r)
    for c in range(7) {
      let ch = s.at(c)
      let x = x0 + c * 35.8
      let y = rowys.at(r)
      if ch == "*" { star(P, x, y) } else if ch == "f" { flet(P, x, y) } else if ch == "r" {
        flet(P, x, y, col: red)
      } else if ch == "b" { flet(P, x, y, col: blue) }
    }
  }
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw-panel(81, pat1, 58, 319.5)
  draw-panel(431.9, pat2, 408.5, 672.5)
  draw-panel(784.9, pat3, 762, 1032)
})
