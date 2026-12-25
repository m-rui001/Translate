// CpG 覆盖度直方图（test2 样本，绿色柱，柱顶标注百分比）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 90), text(size: 8.5pt, weight: "bold")[CpG 覆盖度直方图], anchor: "center")
  draw.content(P(520, 150), text(size: 5.3pt)[test2], anchor: "center")
  let x0 = 190
  let x1 = 875
  let y0 = 215
  let y1 = 755
  // 数据坐标：x 1.0..2.75，y 0..520
  let px(v) = x0 + (x1 - x0) * (v - 1.0) / 1.75
  let py(v) = y1 - (y1 - y0) * v / 520
  // 柱：bin 宽 0.2，高度对应频数（括号内为百分比标注）
  let bars = ((1.1, 495, "24.4"), (1.3, 505, "25.5"), (1.5, 535, "28.4"), (1.7, 320, "15.8"),
    (1.9, 98, "4.8"), (2.1, 31, "1.5"), (2.3, 21, "1"), (2.5, 6, "0.2"), (2.7, 9, "0.4"))
  for (v, h, lab) in bars {
    draw.rect(P(px(v - 0.1), py(h)), P(px(v + 0.1), py(0)), fill: rgb("#4a8a10"), stroke: 2.0pt + black)
    draw.content(P(px(v), py(h) - 14), text(size: 5.3pt)[#lab], anchor: "center")
  }
  // 坐标轴
  draw.line(P(x0, py(0)), P(x1, py(0)), stroke: 2.0pt + black)
  for v in (1.0, 1.5, 2.0, 2.5) {
    draw.line(P(px(v), py(0)), P(px(v), py(0) - 16), stroke: 2.0pt + black)
    draw.content(P(px(v), py(0) + 44), text(size: 6.4pt)[#v], anchor: "center")
  }
  draw.line(P(x0, py(0)), P(x0, py(520)), stroke: 2.0pt + black)
  for v in (0, 100, 200, 300, 400, 500) {
    draw.line(P(x0, py(v)), P(x0 - 18, py(v)), stroke: 2.0pt + black)
    draw.content(P(x0 - 36, py(v)), text(size: 6.4pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(58, 485), text(size: 6.7pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(530, 900), text(size: 6.7pt)[每碱基读段覆盖度的 log10], anchor: "center")
})
