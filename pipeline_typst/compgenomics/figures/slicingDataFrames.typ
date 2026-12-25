// R 数据框切片示意：mat[2,]（整行）、mat[,3]（整列）、mat[2:4,2:3]（子矩阵）。原图 1650×600。
#set page(width: 16cm, height: 5.818cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1650
#let P(x, y) = (x * u, -y * u)

// 绘制 6x6 矩阵网格；高亮行为 hl-rows、列为 hl-cols（数组）
#let matrix(x0, y0, hl-rows, hl-cols, code) = {
  let cw = 78
  let ch = 78
  draw.content(P(x0 + 3 * cw, 32), text(size: 6.6pt, font: ("DejaVu Sans Mono", "Consolas"))[#code], anchor: "center")
  draw.content(P(x0 + 3 * cw, 86), text(size: 6.0pt)[Columns], anchor: "center")
  draw.content(P(x0 - 68, y0 + 3 * ch), text(size: 6.0pt, rot(-90deg, reflow: true)[Rows]), anchor: "center")
  // 列号
  for c in range(6) {
    draw.content(P(x0 + (c + 0.5) * cw, y0 - 28), text(size: 5.8pt)[#(c + 1)], anchor: "center")
  }
  // 行号
  for r in range(6) {
    draw.content(P(x0 - 30, y0 + (r + 0.5) * ch), text(size: 5.8pt)[#(r + 1)], anchor: "center")
  }
  // 高亮底色
  for r in range(6) {
    for c in range(6) {
      let hl = (r in hl-rows) and (hl-cols.len() == 0 or c in hl-cols)
      if hl-cols.len() > 0 and hl-rows.len() == 0 {
        hl = c in hl-cols
      }
      if hl {
        draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: rgb("#9c2020"), stroke: none)
      }
    }
  }
  // 网格线
  for c in range(7) {
    draw.line(P(x0 + c * cw, y0), P(x0 + c * cw, y0 + 6 * ch), stroke: 1.8pt + rgb("#777777"))
  }
  for r in range(7) {
    draw.line(P(x0, y0 + r * ch), P(x0 + 6 * cw, y0 + r * ch), stroke: 1.8pt + rgb("#777777"))
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1650, 600), fill: white, stroke: none)
  matrix(120, 150, (1,), (), "mat[2,]")
  matrix(630, 150, (), (2,), "mat[,3]")
  matrix(1150, 150, (1, 2, 3), (1, 2), "mat[2:4,2:3]")
})
