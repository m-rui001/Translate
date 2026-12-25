// 样本相关性矩阵圆圈图（10×10，CASE 与 CTRL 各 5 例，数值标注在圆内）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let labels = ("CASE_2", "CASE_4", "CASE_5", "CASE_1", "CASE_3", "CTRL_3", "CTRL_5", "CTRL_1", "CTRL_2", "CTRL_4")
// 相关矩阵（对称，近似原图显示值）
#let vals = (
  (1.00, 0.99, 0.99, 0.99, 0.99, 0.97, 0.94, 0.97, 0.98, 0.97),
  (0.99, 1.00, 0.99, 0.99, 1.00, 0.96, 0.95, 0.97, 0.97, 0.97),
  (0.99, 0.99, 1.00, 0.99, 0.99, 0.95, 0.93, 0.96, 0.97, 0.96),
  (0.99, 0.99, 0.99, 1.00, 1.00, 0.95, 0.93, 0.96, 0.96, 0.95),
  (0.99, 1.00, 0.99, 1.00, 1.00, 0.96, 0.94, 0.96, 0.96, 0.96),
  (0.97, 0.96, 0.95, 0.95, 0.96, 1.00, 0.99, 0.99, 0.98, 0.99),
  (0.94, 0.95, 0.93, 0.93, 0.94, 0.99, 1.00, 0.99, 0.96, 0.97),
  (0.97, 0.97, 0.96, 0.96, 0.96, 0.99, 0.99, 1.00, 0.99, 0.99),
  (0.98, 0.97, 0.97, 0.96, 0.96, 0.98, 0.96, 0.99, 1.00, 1.00),
  (0.97, 0.97, 0.96, 0.95, 0.96, 0.99, 0.97, 0.99, 1.00, 1.00),
)
// 颜色：0.93 蓝 -> 1.00 深蓝（原图全为蓝色系，越接近 1 越深）
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, (v - 0.90) / 0.10))
  let pal = (rgb("#b8d8f0"), rgb("#9ac4e8"), rgb("#7fb0e0"), rgb("#5a90d0"), rgb("#2f6ab8"), rgb("#1a4a9a"), rgb("#123078"))
  pal.at(calc.max(0, calc.min(6, int(calc.floor(t * 6 + 0.5)))))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 158
  let y0 = 160
  let cell = 52
  // 网格与圆
  for i in range(10) {
    for j in range(10) {
      let cx = x0 + (j + 0.5) * cell
      let cy = y0 + (i + 0.5) * cell
      // 白色背景格
      draw.rect(P(x0 + j * cell, y0 + i * cell), P(x0 + (j + 1) * cell, y0 + (i + 1) * cell), fill: rgb("#f4f4f4"), stroke: rgb("#dddddd"))
      let v = vals.at(i).at(j)
      let r = 19 * (0.72 + 0.28 * (v - 0.90) / 0.10)
      draw.circle(P(cx, cy), radius: r * u, fill: cmap(v), stroke: rgb("#333333"))
      let lab = if i == j { "1" } else { str(v) }
      let col = if v > 0.96 { white } else { rgb("#111111") }
      draw.content(P(cx, cy), text(size: 4.6pt, fill: col)[#lab], anchor: "center")
    }
  }
  // 标签（顶部旋转 90° 红色，左侧红色）
  for (j, s) in labels.enumerate() {
    draw.content(P(x0 + (j + 0.5) * cell + 6, y0 - 12), text(size: 7.8pt, fill: rgb("#d02020"), rot(-90deg, reflow: true)[#s]), anchor: "west")
  }
  for (i, s) in labels.enumerate() {
    draw.content(P(x0 - 12, y0 + (i + 0.5) * cell), text(size: 7.8pt, fill: rgb("#d02020"))[#s], anchor: "east")
  }
  // 前 5×5 与后 5×5 的黑框
  draw.rect(P(x0, y0), P(x0 + 5 * cell, y0 + 5 * cell), fill: none, stroke: 2.4pt + black)
  draw.rect(P(x0 + 5 * cell, y0 + 5 * cell), P(x0 + 10 * cell, y0 + 10 * cell), fill: none, stroke: 2.4pt + black)
  // 右侧色标 -1..1
  let cx = 780
  let cy0 = 170
  let cy1 = 660
  let nseg = 40
  for k in range(nseg) {
    let t = 1 - 2 * k / nseg
    // 蓝(1)->白(0)->红(-1)
    let col = if t >= 0 {
      let pal = (rgb("#f4f4f4"), rgb("#d0dcec"), rgb("#a8c0e0"), rgb("#7fa0d4"), rgb("#4a78c0"), rgb("#2450a0"), rgb("#122c78"), rgb("#0a1a5a"))
      pal.at(calc.max(0, calc.min(7, int(calc.floor(t * 7 + 0.5)))))
    } else {
      let pal = (rgb("#f4f4f4"), rgb("#f2d0d0"), rgb("#e8a8a8"), rgb("#dc7a7a"), rgb("#c84a4a"), rgb("#a82020"), rgb("#7a0a0a"))
      pal.at(calc.max(0, calc.min(6, int(calc.floor((-t) * 6 + 0.5)))))
    }
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / nseg), P(cx + 34, cy0 + (k + 1) * (cy1 - cy0) / nseg), fill: col, stroke: none)
  }
  for (v, s) in ((1, "1"), (0.8, "0.8"), (0.6, "0.6"), (0.4, "0.4"), (0.2, "0.2"), (0, "0"), (-0.2, "-0.2"), (-0.4, "-0.4"), (-0.6, "-0.6"), (-0.8, "-0.8"), (-1, "-1")) {
    let yy = cy0 + (1 - v) / 2 * (cy1 - cy0)
    draw.content(P(cx + 44, yy), text(size: 7.1pt)[#s], anchor: "west")
  }
})
