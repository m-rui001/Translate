// 偏差-方差权衡示意：Bias²、Variance 与 Total Error 随模型复杂度变化（ggplot2 风格）。原图 1181×708。
#set page(width: 14cm, height: 8.392cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1181
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1181, 708), fill: white, stroke: none)
  let x0 = 100
  let x1 = 780
  let y0 = 40
  let y1 = 600
  let px(v) = x0 + v * (x1 - x0)
  let py(v) = y1 - v * (y1 - y0)
  // 背景网格
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.6pt + rgb("#e8e8e8"))
  }
  for v in (0.2, 0.4, 0.6, 0.8) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.6pt + rgb("#e8e8e8"))
  }
  // 三条曲线
  let n = 120
  let curves = (
    (rgb("#1f6fd4"), x => 0.95 * calc.pow(1 - x, 2.2) + 0.03),
    (rgb("#f0a020"), x => 0.05 + 0.85 * calc.pow(x, 2.3)),
    (rgb("#202020"), x => 0.95 * calc.pow(1 - x, 2.2) + 0.05 + 0.85 * calc.pow(x, 2.3)),
  )
  for (col, f) in curves {
    let pts = range(n + 1).map(i => {
      let x = i / n
      (px(x), py(f(x)))
    })
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 3.2pt + col)
  }
  // 坐标轴
  draw.line(P(x0, y0), P(x1, y0), stroke: 2pt + black)
  draw.line(P(x0, y0), P(x0, y1), stroke: 2pt + black)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0 - 12, py(v)), P(x0, py(v)), stroke: 1.8pt + black)
    draw.content(P(x0 - 18, py(v)), text(size: 6.7pt)[#v], anchor: "east")
  }
  for v in (0.2, 0.4, 0.6, 0.8) {
    draw.line(P(px(v), y0), P(px(v), y0 + 12), stroke: 1.8pt + black)
    draw.content(P(px(v), y0 + 34), text(size: 6.7pt)[#v], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 670), text(size: 8.7pt)[模型复杂度], anchor: "center")
  draw.content(P(36, (y0 + y1) / 2), text(size: 8.7pt, rot(-90deg, reflow: true)[Error]), anchor: "center")
  // 图例
  let lx = 830
  let ly = 160
  for (i, (s, col)) in (("总误差", rgb("#202020")), ("偏差²", rgb("#1f6fd4")), ("方差", rgb("#f0a020"))).enumerate() {
    let yy = ly + i * 52
    draw.line(P(lx, yy), P(lx + 60, yy), stroke: 4pt + col)
    draw.content(P(lx + 74, yy - 10), text(size: 7.4pt)[#s], anchor: "west")
  }
})
