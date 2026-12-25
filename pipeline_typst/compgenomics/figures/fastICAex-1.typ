// FastICA 潜变量散点图（ica.res$S[,1] 对 $S[,2]），不同颜色表示不同簇。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#let ring(x, y, col) = draw.circle(P(x, y), radius: 7 * u, fill: white, stroke: 1.4pt + col)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 162
  let x1 = 878
  let y0 = 156
  let y1 = 760
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [-2, 2]，y ∈ [-1.8, 1.4]
  let px(v) = x0 + (x1 - x0) * (v + 2.05) / 4.1
  let py(v) = y1 - (y1 - y0) * (v + 1.8) / 3.3
  let green = rgb("#4ad04a")
  let blue = rgb("#3ab0c8")
  let red = rgb("#d84a4a")
  // 绿色簇（左下）
  for (x, y) in ((-1.92, -1.0), (-1.85, -1.15), (-1.78, -0.78), (-1.75, -1.32), (-1.7, -0.9), (-1.68, -0.58),
    (-1.62, -1.18), (-1.58, -0.5), (-1.55, -0.92), (-1.48, -1.05), (-1.42, -0.58), (-1.38, -0.78), (-1.3, -1.0), (-1.25, -0.98)) {
    ring(px(x), py(y), green)
  }
  // 蓝色簇（顶部中央）
  for (x, y) in ((-0.32, 1.17), (-0.1, 0.78), (-0.05, 1.08), (0.0, 1.12), (0.05, 1.17), (0.08, 1.2), (0.12, 1.05),
    (0.14, 1.18), (0.16, 1.1), (0.18, 1.18), (0.2, 1.12), (0.22, 1.05), (0.25, 1.0), (0.28, 1.22), (0.1, 0.94)) {
    ring(px(x), py(y), blue)
  }
  // 红色簇（中部偏右）
  for (x, y) in ((-0.35, 0.4), (-0.33, -0.2), (0.14, 0.18), (0.36, 0.66), (0.42, 0.18), (0.48, -0.72), (0.52, 0.22),
    (0.58, 0.8), (0.75, -0.52), (0.82, -0.28), (0.88, -0.72), (0.92, -0.84), (0.98, -0.84), (0.42, -0.9)) {
    ring(px(x), py(y), red)
  }
  // 黑色簇（右下）
  for (x, y) in ((0.35, -0.7), (0.95, -0.62), (1.0, -0.9), (1.05, -1.08), (1.1, -1.22), (1.15, -1.32), (1.2, -1.22),
    (1.25, -1.4), (1.3, -1.32), (1.32, -1.55), (1.4, -1.32), (1.45, -1.38), (1.55, -1.42), (1.32, -0.5)) {
    ring(px(x), py(y), black)
  }
  // 坐标刻度
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), y1), P(px(v), y1 + 12), stroke: 1.2pt + black)
    draw.content(P(px(v), y1 + 42), text(size: 6.0pt)[#v], anchor: "center")
  }
  for v in (-1.5, -1.0, -0.5, 0.0, 0.5, 1.0) {
    draw.line(P(x0 - 12, py(v)), P(x0, py(v)), stroke: 1.2pt + black)
    draw.content(P(x0 - 36, py(v)), text(size: 6.0pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(520, 914), text(size: 6.4pt)[ica.res#raw("$S[, 1]")], anchor: "center")
  draw.content(P(46, 458), text(size: 6.4pt, rot(-90deg, reflow: true)[ica.res#raw("$S[, 2]")]), anchor: "center")
})
