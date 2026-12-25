// 多因子分析（MFA）示意：多个组学数据矩阵拼接后近似分解为载荷 × 因子得分。原图 380×356。
#set page(width: 10cm, height: 9.368cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 10.0 / 380
#let P(x, y) = (x * u, -y * u)

// 绘制网格矩阵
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
  draw.rect(P(0, 0), P(380, 356), fill: rgb("#050505"), stroke: none)
  // 左侧 3 组数据矩阵
  matrix(20, 20, 88, 100, 6, 4, rgb("#f5dcc0"))
  matrix(20, 124, 88, 100, 6, 4, rgb("#dcd0ee"))
  matrix(20, 228, 88, 100, 6, 4, rgb("#d8eaf2"))
  // ≈ 号（灰）
  draw.line(P(122, 168), P(148, 168), stroke: 3.4pt + rgb("#888888"))
  draw.line(P(122, 184), P(148, 184), stroke: 3.4pt + rgb("#888888"))
  draw.line(P(122, 200), P(148, 200), stroke: 3.4pt + rgb("#888888"))
  // 中间：载荷矩阵 V（高 6×2? 原图 10×2）
  matrix(170, 20, 40, 310, 15, 2, rgb("#f5b060"))
  // ×
  draw.content(P(230, 265), text(size: 25.4pt, weight: "bold", fill: rgb("#d0d0d0"))[×], anchor: "center")
  // 右下：因子得分矩阵 H（3×4）
  matrix(298, 272, 72, 52, 3, 4, rgb("#f5b060"))
})
