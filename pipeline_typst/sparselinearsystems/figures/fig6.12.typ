// 图 6.12 经行/列置换后的块三角矩阵 PAQ（手工 CeTZ 重绘）
// 蓝色星号为置换对应的对角匹配元素，两条竖线与两条横线标出 3x3 分块。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 560
#let H = 325
#let width = 16cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 10pt)

#let cols = (140, 178.9, 218.9, 258, 297.1, 337, 376.1, 416, 455, 494.8)
#let rows = (42, 69, 95, 130, 157, 183, 209, 244, 271, 297)

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 矩阵外大括号
  paren(P, 109, 126, 28, 312, st: 1.7pt + ink)
  paren(P, 520, 503, 28, 312, st: 1.7pt + ink)
  // 分块线：两条竖线、两条横线
  draw.line(P(316, 31), P(316, 305), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(436, 31), P(436, 305), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(124, 118), P(516, 118), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(124, 226), P(516, 226), stroke: (paint: ink, thickness: 1.0pt))

  // 左侧公式
  draw.content(P(35, 160), anchor: "center", text(size: 19pt, fill: ink)[$P A Q =$])

  // 元素：'B' 为蓝色星号，'*' 为普通黑色星号
  let pats = (
    "*B***.....",
    "..B**..*..",
    ".B........",
    "....B....*",
    "....*B.*..",
    "......B*..",
    "......*B*.",
    "........B*",
    ".........B",
    "........*.",
  )
  for r in range(10) {
    for c in range(10) {
      let ch = pats.at(r).at(c)
      if ch == "*" { star(P, cols.at(c), rows.at(r), rr: 4.2, th: 0.9pt) } else if ch == "B" {
        star(P, cols.at(c), rows.at(r), rr: 4.2, th: 0.9pt, col: blue)
      }
    }
  }
})
