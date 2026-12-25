// iCluster 多组学联合分解示意：3 种数据矩阵各自 ≈ 载荷 × 共享因子，得到 3 组输出结果。原图 638×387。
#set page(width: 13cm, height: 7.888cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13.0 / 638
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
  draw.rect(P(0, 0), P(638, 387), fill: white, stroke: none)
  let ys = (26, 138, 250)
  let fills = (rgb("#f7e2c8"), rgb("#dcd2f0"), rgb("#d6ecf4"))
  for k in range(3) {
    let y = ys.at(k)
    // 数据矩阵
    matrix(24, y, 66, 78, 4, 4, fills.at(k))
    // ≈ 号
    draw.line(P(100, y + 32), P(118, y + 32), stroke: 2pt + rgb("#444444"))
    draw.line(P(100, y + 42), P(118, y + 42), stroke: 2pt + rgb("#444444"))
    draw.line(P(100, y + 52), P(118, y + 52), stroke: 2pt + rgb("#444444"))
    // 载荷（高 6×2 橙）
    matrix(132, y, 30, 78, 6, 2, rgb("#f5b060"))
    // 小矩阵 ×
    draw.content(P(220, y + 40), text(size: 15.0pt, weight: "bold", fill: rgb("#444444"))[×], anchor: "center")
  }
  // 右侧：共享因子矩阵（3×4 橙）放在中间
  matrix(270, 150, 66, 66, 3, 4, rgb("#f5b060"))
  // 大括号
  draw.line(P(160, 26), P(170, 26), P(170, 328), P(160, 328), stroke: 2.2pt + rgb("#555555"))
  draw.line(P(170, 170), P(182, 170), stroke: 2pt + rgb("#555555"))
  // × 与输出矩阵（右侧三种颜色）
  draw.content(P(354, 184), text(size: 16.2pt, weight: "bold", fill: rgb("#444444"))[×], anchor: "center")
  for k in range(3) {
    let y = ys.at(k)
    let fill = (rgb("#f7dcc0"), rgb("#d8ccf0"), rgb("#cce6f0")).at(k)
    matrix(470, y, 86, 78, 4, 4, fill)
    // 花括号连接
    draw.line(P(392, 184), P(408, 184), P(408, y + 20), P(420, y + 20), stroke: 1.8pt + rgb("#555555"))
    draw.line(P(420, y + 20), P(452, y + 20), P(452, y + 60), P(470, y + 60), stroke: 1.8pt + rgb("#555555"))
  }
})
