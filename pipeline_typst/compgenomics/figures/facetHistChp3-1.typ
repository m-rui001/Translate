// 分面直方图：x 与 y 两组数值的频数分布（ggplot2 分面）。原图 960×576。
#set page(width: 12cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#let panel(x0, x1, y0, y1, name, bins) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  draw.rect(P(x0, y0 - 28), P(x1, y0), fill: rgb("#d9d9d9"), stroke: none)
  draw.content(P((x0 + x1) / 2, y0 - 14), text(size: 8pt)[#name], anchor: "center")
  let px(v) = x0 + (x1 - x0) * (v + 2.85) / 5.3
  let py(v) = y1 - (y1 - y0) * v / 5.4
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.9pt + white)
  }
  for v in (0, 1, 2, 3, 4, 5) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.9pt + white)
  }
  for (v, h) in bins {
    let w = 0.145
    draw.rect(P(px(v - w), py(h)), P(px(v + w), py(0)), fill: rgb("#3a3a3a"), stroke: none)
  }
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), y1), P(px(v), y1 + 6), stroke: 0.8pt + black)
    draw.content(P(px(v), y1 + 22), text(size: 11pt)[#v], anchor: "center")
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  // x、y 组的柱（17 个柱，范围约 -2.6 到 1.9）
  let bx = ((-2.55, 1), (-2.05, 1), (-1.75, 1), (-1.45, 2), (-1.25, 2), (-1.05, 3), (-0.85, 5), (-0.65, 4), (-0.5, 3), (-0.35, 2), (-0.2, 3), (-0.05, 4), (0.1, 3), (0.3, 4), (0.5, 3), (0.65, 1), (0.8, 2), (0.95, 1), (1.1, 1), (1.4, 5), (1.6, 2), (1.9, 2))
  let by = ((-2.05, 1), (-1.75, 1), (-1.45, 2), (-1.2, 2), (-1.05, 4), (-0.85, 2), (-0.65, 1), (-0.4, 3), (-0.2, 2), (0.05, 4), (0.25, 3), (0.45, 2), (0.65, 4), (0.85, 3), (1.05, 3), (1.25, 5), (1.45, 2), (1.65, 1), (1.9, 1))
  panel(76, 494, 62, 484, "x", bx)
  panel(528, 940, 62, 484, "y", by)
  // 左 y 轴
  for v in (0, 1, 2, 3, 4, 5) {
    let yy = 484 - (484 - 62) * v / 5.4
    draw.line(P(68, yy), P(76, yy), stroke: 0.8pt + black)
    draw.content(P(60, yy), text(size: 11pt)[#v], anchor: "east")
  }
  draw.content(P(22, 273), text(size: 12pt, rot(-90deg, reflow: true)[计数]), anchor: "center")
  draw.content(P(510, 548), text(size: 12pt)[数值], anchor: "center")
})
