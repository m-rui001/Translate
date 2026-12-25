// 最近转录起始位点距离（log10）的直方图（base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 84), text(size: 7.8pt, weight: "bold")[Distances], anchor: "center")
  let x0 = 164
  let x1 = 850
  let y0 = 230
  let y1 = 744
  // 数据坐标：x 2.4..6.6，y 0..215
  let px(v) = x0 + (x1 - x0) * (v - 2.3) / 4.4
  let py(v) = y1 - (y1 - y0) * v / 215
  // 柱：宽度 0.5，2.5-3 到 6-6.5
  let bins = ((2.75, 8), (3.25, 16), (3.75, 34), (4.25, 95), (4.75, 155), (5.25, 215), (5.75, 60), (6.25, 1))
  for (v, h) in bins {
    draw.rect(P(px(v - 0.25), py(h)), P(px(v + 0.25), py(0)), fill: rgb("#c0c0c0"), stroke: 1.4pt + black)
  }
  // x 轴
  draw.line(P(px(2.5), y1), P(px(6.6), y1), stroke: 2.0pt + black)
  for v in (3, 4, 5, 6) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.6pt + black)
    draw.content(P(px(v), y1 + 42), text(size: 6.4pt)[#v], anchor: "center")
  }
  // y 轴
  draw.line(P(x0, py(0)), P(x0, py(200)), stroke: 1.6pt + black)
  for v in (0, 50, 100, 150, 200) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 28, py(v)), text(size: 6.4pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(36, 480), text(size: 6.4pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(520, 930), text(size: 6.4pt)[log10（到最近 TSS 的距离）], anchor: "center")
})
