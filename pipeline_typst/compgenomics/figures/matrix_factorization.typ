// 矩阵分解示意：数据矩阵 X ≈ 因子矩阵 W × 因子载荷 H。原图 489×184。
#set page(width: 11cm, height: 4.139cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 11.0 / 489
#let P(x, y) = (x * u, -y * u)

#let matrix(x0, y0, w, h, rows, cols, fill) = {
  let cw = w / cols
  let ch = h / rows
  for r in range(rows) {
    for c in range(cols) {
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: fill, stroke: rgb("#333333"))
    }
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(489, 184), fill: white, stroke: none)
  // 左侧 X（6×4 橙）
  matrix(20, 20, 76, 130, 5, 4, rgb("#f5b060"))
  // ≈
  draw.line(P(112, 80), P(128, 80), stroke: 2.6pt + rgb("#666666"))
  draw.line(P(112, 92), P(128, 92), stroke: 2.6pt + rgb("#666666"))
  draw.line(P(112, 104), P(128, 104), stroke: 2.6pt + rgb("#666666"))
  // W（5×2 橙）
  matrix(150, 20, 44, 130, 5, 2, rgb("#f5b060"))
  // ×
  draw.content(P(222, 82), text(size: 19.1pt, weight: "bold", fill: rgb("#444444"))[×], anchor: "center")
  // H（2×4 青）
  matrix(260, 66, 92, 44, 2, 4, rgb("#a8dce8"))
})
