// 标准正态分布密度与 z = -1 分位点：左侧尾部紫色、右侧黄绿色填充（ggplot2 风格）。原图 979×960。
#set page(width: 12.2cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.2 / 979
#let P(x, y) = (x * u, -y * u)
// 标准正态密度
#let gauss(x) = calc.exp(-x * x / 8) / (2 * calc.sqrt(2 * calc.pi))
#let x0 = 112
#let x1 = 930
#let y0 = 78
#let y1 = 818
#let px(v) = x0 + (v + 8) / 16 * (x1 - x0)
#let py(v) = y1 - v / 0.215 * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 白色网格线
  for v in (-5, 0, 5) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 2.2pt + rgb("#ffffff"))
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 2.2pt + rgb("#ffffff"))
  }
  for v in (0, 0.05, 0.1, 0.15, 0.2) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 2.2pt + rgb("#ffffff"))
  }
  for v in (-7.5, -5, -2.5, 0, 2.5, 5, 7.5) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.6pt + rgb("#ffffff"))
  }
  // 密度曲线下填充：z < -1 紫色，z >= -1 黄绿色
  let n = 260
  let z = -1.0
  // 左侧
  let left = range(n + 1).map(i => {
    let x = -7.5 + (z + 7.5) * i / n
    (px(x), py(gauss(x)))
  })
  let left-poly = ((px(-7.5), py(0)),) + left + ((px(z), py(0)),)
  draw.line(..left-poly.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#440a55"), stroke: none)
  // 右侧
  let right = range(n + 1).map(i => {
    let x = z + (7.5 - z) * i / n
    (px(x), py(gauss(x)))
  })
  let right-poly = ((px(z), py(0)),) + right + ((px(7.5), py(0)),)
  draw.line(..right-poly.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8e82a"), stroke: none)
  // z = -1 黑色竖线
  draw.line(P(px(z), py(0)), P(px(z), py(0.2)), stroke: 2.4pt + black)
  // 注释 z = -1
  draw.content(P(px(-2.6), py(0.2) - 26), text(size: 8.5pt)[z = -1], anchor: "center")
  // 坐标刻度
  for v in (-5, 0, 5) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 2pt + black)
    draw.content(P(px(v), y1 + 46), text(size: 8.5pt)[#v], anchor: "center")
  }
  for v in (0.00, 0.05, 0.10, 0.15, 0.20) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 2pt + black)
    draw.content(P(x0 - 44, py(v)), text(size: 7.8pt)[#v], anchor: "east")
  }
  draw.content(P((x0 + x1) / 2, 946), text(size: 9.2pt)[x], anchor: "center")
  draw.content(P(46, (y0 + y1) / 2), text(size: 9.2pt, rot(-90deg, reflow: true)[密度]), anchor: "center")
})
