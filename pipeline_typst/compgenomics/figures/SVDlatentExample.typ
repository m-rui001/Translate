// SVD 潜变量示例：单个基因表达 ≈ W1 * 特征向量1 + W2 * 特征向量2。原图 1417×472。
#set page(width: 14cm, height: 4.663cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1417
#let P(x, y) = (x * u, -y * u)
#let cr(x) = int(calc.round(x))
#let gcol(v) = rgb(cr(210 - 130 * v), cr(235 - 70 * v), cr(205 - 120 * v))
#let bcol(v) = rgb(cr(230 - 190 * v), cr(240 - 150 * v), cr(250 - 60 * v))

// 折线图小面板
#let lineplot(x0, x1, y0, y1, vals, ymin, ymax, yticks) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + rgb("#888888"))
  let px(i) = x0 + (x1 - x0) * i / 4
  let py(v) = y1 - (y1 - y0) * (v - ymin) / (ymax - ymin)
  let pts = range(5).map(i => P(px(i), py(vals.at(i))))
  draw.line(..pts, stroke: 2.0pt + black)
  for i in range(5) {
    draw.line(P(px(i), y1), P(px(i), y1 + 6), stroke: 0.8pt + black)
    draw.content(P(px(i), y1 + 18), text(size: 3.1pt)[#(i + 1)], anchor: "center")
  }
  for t in yticks {
    draw.line(P(x0 - 6, py(t)), P(x0, py(t)), stroke: 0.8pt + black)
    draw.content(P(x0 - 10, py(t)), text(size: 2.8pt, rot(-90deg, reflow: true)[#t]), anchor: "center")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1417, 472), fill: white, stroke: none)
  // 三个面板
  lineplot(80, 383, 62, 242, (1.7, 2.8, 1.15, 2.35, 1.55), 1.0, 3.0, (1.5, 2.5))
  lineplot(572, 876, 62, 242, (0.15, -0.1, 0.08, 0.9, 0.15), -0.2, 1.0, (0.0, 0.8))
  lineplot(1065, 1369, 62, 242, (-0.02, 0.88, 0.18, -0.02, 0.28), -0.2, 1.0, (0.0, 0.8))
  // 下方色块（5 个样本）
  let bar(x0, x1, y0, y1, vals, col) = {
    let w = (x1 - x0) / 5
    for i in range(5) {
      draw.rect(P(x0 + i * w, y0), P(x0 + (i + 1) * w, y1), fill: col(vals.at(i)), stroke: 0.4pt + rgb("#cccccc"))
    }
  }
  bar(80, 383, 296, 372, (0.25, 0.55, 0.2, 0.5, 0.25), gcol)
  bar(572, 876, 296, 372, (0.25, 0.2, 0.3, 0.88, 0.32), bcol)
  bar(1065, 1369, 296, 372, (0.28, 0.88, 0.36, 0.25, 0.5), bcol)
  // 波浪号、W1、加号、W2
  draw.content(P(442, 336), text(size: 7.3pt)[~], anchor: "center")
  draw.content(P(500, 336), text(size: 6.2pt)[W#sub[1]], anchor: "center")
  draw.content(P(958, 336), text(size: 7.3pt)[+], anchor: "center")
  draw.content(P(1012, 336), text(size: 6.2pt)[W#sub[2]], anchor: "center")
  // 底部标签
  draw.content(P(231, 428), text(size: 3.9pt)[基因 7 表达], anchor: "center")
  draw.content(P(724, 428), text(size: 3.9pt)[特征向量 1], anchor: "center")
  draw.content(P(1217, 428), text(size: 3.9pt)[特征向量 2], anchor: "center")
})
