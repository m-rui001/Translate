// ch05_p1：三个变量的相关矩阵热图（相关系数颜色映射）
// 原图 845×526 px；3×3 网格：对角线为灰色，非对角线为相关系数色块。
#set page(width: 13cm, height: 13cm * 526 / 845, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: rgb("#222222"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13cm / 845
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(845, 526), fill: white, stroke: none)
  // 网格单元（列 x：206/376/538..，行 y：70/212/354..）
  let xs = (206, 376, 538, 698)
  let ys = (70, 212, 354, 493)
  let cols = (rgb("#dadada"), rgb("#ccd9f1"), rgb("#99b3dc"))
  let vals = (
    ((0, 0, 0), (1, 0, 0), (2, 0, 0)),
    ((1, 0, 0), (0, 0, 0), (1, 1, 0)),
    ((2, 0, 0), (1, 1, 0), (0, 0, 0)),
  )
  for r in range(3) {
    for c in range(3) {
      let (ci, off, _) = vals.at(r).at(c)
      draw.rect(P(xs.at(c), ys.at(r)), P(xs.at(c + 1), ys.at(r + 1)), fill: cols.at(ci), stroke: 0.6pt + luma(120))
    }
  }
  // 变量标签（下方旋转 45°）
  let labs = ("Frequency.Total", "Grade.Theory", "Final_grade")
  for i in range(3) {
    let xc = (xs.at(i) + xs.at(i + 1)) / 2
    draw.content(P(xc, 505), anchor: "north", rotate(-30deg, text(size: 8.8pt, labs.at(i))))
    let yc = (ys.at(i) + ys.at(i + 1)) / 2
    draw.content(P(185, yc), anchor: "east", text(size: 8.8pt, labs.at(i)))
  }
})
