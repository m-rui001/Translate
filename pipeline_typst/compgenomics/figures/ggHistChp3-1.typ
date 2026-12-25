// 随机变量直方图（ggplot2 风格，深灰柱）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(40, 44), text(size: 7.4pt)[随机变量的直方图], anchor: "west")
  let x0 = 70
  let x1 = 938
  let y0 = 62
  let y1 = 852
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  let px(v) = x0 + (x1 - x0) * (v + 2.75) / 5.3
  let py(v) = y1 - (y1 - y0) * v / 5.45
  // 网格
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.2pt + white)
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 24), text(size: 5.0pt)[#v], anchor: "center")
  }
  for v in (0, 1, 2, 3, 4, 5) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.2pt + white)
    draw.line(P(x0 - 6, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 16, py(v)), text(size: 5.0pt)[#v], anchor: "east")
  }
  // 柱：0.2 宽的 15 个 bin，频数按原图
  let bins = ((-2.7, 1), (-2.3, 0), (-2.1, 1), (-1.7, 0), (-1.5, 2), (-1.3, 0), (-1.1, 1), (-0.9, 4),
    (-0.7, 5), (-0.5, 3), (-0.3, 2), (-0.15, 3), (0.0, 4), (0.15, 3), (0.3, 3), (0.5, 2),
    (0.65, 1), (0.85, 4), (1.0, 2), (1.15, 1), (1.35, 2), (1.55, 3), (1.75, 0), (1.95, 2))
  for (v, h) in bins {
    if h > 0 {
      draw.rect(P(px(v - 0.1), py(h)), P(px(v + 0.1), py(0)), fill: rgb("#3a3a3a"), stroke: none)
    }
  }
  draw.content(P(32, 450), text(size: 5.7pt, rot(-90deg, reflow: true)[Count]), anchor: "center")
  draw.content(P(510, 922), text(size: 5.7pt)[我的变量], anchor: "center")
})
