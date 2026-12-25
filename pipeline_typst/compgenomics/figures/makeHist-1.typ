// 随机样本直方图（base R graphics 风格，红色柱）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 88), text(size: 8.5pt, weight: "bold")[你好，直方图！], anchor: "center")
  let x0 = 158
  let x1 = 878
  let y0 = 222
  let y1 = 744
  // 数据坐标：x ∈ [-3, 2]，y ∈ [0, 13]
  let px(v) = x0 + (x1 - x0) * (v + 3) / 5
  let py(v) = y1 - (y1 - y0) * v / 13
  let bins = ((-2.8, 1), (-1.8, 2), (-1.4, 3), (-1.0, 13), (-0.6, 7), (-0.2, 10), (0.2, 6), (0.6, 6), (1.0, 6), (1.4, 6), (1.8, 2))
  for (cx, h) in bins {
    let w = 0.2
    // 区间宽 0.4：柱中心 cx，左右 ±0.2
    draw.rect(P(px(cx - w), py(h)), P(px(cx + w), py(0)), fill: rgb("#ff1010"), stroke: 1.4pt + black)
  }
  // 坐标轴
  draw.line(P(x0, py(0)), P(x1, py(0)), stroke: 1.6pt + black)
  draw.line(P(x0, py(0)), P(x0, py(13)), stroke: 1.6pt + black)
  for v in (-3, -2, -1, 0, 1, 2) {
    draw.line(P(px(v), py(0)), P(px(v), py(0) - 16), stroke: 1.6pt + black)
    draw.content(P(px(v), py(0) + 44), text(size: 6.7pt)[#v], anchor: "center")
  }
  for v in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(x0, py(v)), P(x0 - 14, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 6.7pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(44, 480), text(size: 7.1pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(520, 900), text(size: 7.1pt)[x], anchor: "center")
})
