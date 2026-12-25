// 图 19.11：边之间的差异（自助法两两比较矩阵，15×15）
// 原图 558×558 px；对角彩色表示边权差异大小（深蓝=差异大，浅粉=差异小），次对角灰带，其余黑格。
#import "/figures/ch1922_util.typ": *
#let W = 558
#let H = 558
#let u = 12.2cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 8.5pt, fill: INK)
#let DARK = rgb("#131313")
#let GRAY = rgb("#d3d2d3")
#let STRIP = rgb("#d9d9d9")

#let labels = (
  "Competence--Emotion",
  "Competence--Autonomy",
  "Competence--Motivation",
  "Autonomy--Motivation",
  "Emotion--Motivation",
  "Autonomy--SRL",
  "Relatedness--Autonomy",
  "Motivation--SRL",
  "Relatedness--Emotion",
  "Relatedness--Competence",
  "Competence--SRL",
  "Relatedness--Motivation",
  "Relatedness--SRL",
  "Autonomy--Emotion",
  "Emotion--SRL",
)

// 对角线颜色（从深蓝到浅粉，对应边权强度从大到小）
#let diag-cols = (
  rgb("#353e9f"), rgb("#363d9f"), rgb("#363c9f"), rgb("#383c9f"), rgb("#7e82c8"),
  rgb("#898bd0"), rgb("#8f90d2"), rgb("#9292d3"), rgb("#a9a9df"), rgb("#bbbaE9"),
  rgb("#dbdbf3"), rgb("#e1e1f7"), rgb("#e2e2f8"), rgb("#eeedf9"), rgb("#faf1f1"),
)

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let x0 = 190
  let y0 = 34
  let cw = 24
  let ch = 22
  // 顶部标题灰条
  draw.rect(P(x0, y0), P(x0 + 15 * cw, 2), fill: STRIP, stroke: none)
  T(P, x0 + 15 * cw / 2, y0 / 2 + 1, "边", size: 12pt)
  // 矩阵单元格：行 i（上→下），列 j（左→右），对角位置 col = 14 - i
  for i in range(15) {
    for j in range(15) {
      let d = j - (14 - i)
      let col = if d == 0 {
        diag-cols.at(i)
      } else if calc.abs(d) == 1 or calc.abs(d) == 2 {
        GRAY
      } else {
        DARK
      }
      draw.rect(P(x0 + j * cw, y0 + i * ch), P(x0 + (j + 1) * cw, y0 + (i + 1) * ch), fill: col, stroke: 0.4pt + rgb("#b0b0b0"))
    }
  }
  // 行标签（右对齐于矩阵左边）
  for i in range(15) {
    T(P, x0 - 8, y0 + (i + 0.5) * ch, labels.at(i), size: 8.5pt, anchor: "east")
  }
  // 列标签（自下而上旋转，左→右为逆序）
  for j in range(15) {
    let lab = labels.at(14 - j)
    let body = rotate(-90deg, reflow: true, text(font: "Arial", size: 8.5pt, lab))
    draw.content(P(x0 + (j + 0.5) * cw, y0 + 15 * ch + 8), body, anchor: "north-east", padding: 0pt)
  }
})
