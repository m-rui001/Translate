// 甲基化值分布直方图（base R graphics 蓝色柱，双峰特征）。原图 864×960。
#set page(width: 11cm, height: 12.222cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 11.0 / 864
#let P(x, y) = (x * u, -y * u)
// 13 个柱高度（从 0.025 到 0.975，步长 0.075）近似值
#let hs = (1320000, 390000, 145000, 62000, 42000, 36000, 35000, 37000, 40000, 46000, 55000, 78000, 118000, 165000, 162000, 120000, 48000)
#let x0 = 240
#let x1 = 825
#let y0 = 795
#let y1 = 258
#let px(v) = x0 + v * (x1 - x0)
#let py(v) = y0 - v / 1300000 * (y0 - y1)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(864, 960), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 2.2pt + black)
  draw.line(P(x0, y0), P(x1, y0), stroke: 2.2pt + black)
  // y 刻度 0, 400000, 800000, 1200000
  for (v, lab) in ((0, "0"), (400000, "400000"), (800000, "800000"), (1200000, "1200000")) {
    draw.line(P(x0, py(v)), P(x0 - 16, py(v)), stroke: 2.0pt + black)
    draw.content(P(x0 - 26, py(v)), text(size: 8.7pt, rot(-90deg, reflow: true)[#lab]), anchor: "center")
  }
  // 柱子（每格宽 0.06）
  let bw = 0.058
  for (i, h) in hs.enumerate() {
    let xa = 0.01 + i * 0.06
    draw.rect(P(px(xa), py(h)), P(px(xa + bw), py(0)), fill: rgb("#5b84eb"), stroke: rgb("#ffffff"))
  }
  // x 刻度 0.0..1.0
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(px(v), y0), P(px(v), y0 + 16), stroke: 2.0pt + black)
    draw.content(P(px(v), y0 + 54), text(size: 8.7pt)[#v], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 928), text(size: 10.8pt)[甲基化值], anchor: "center")
  draw.content(P(32, (y0 + y1) / 2), text(size: 10.8pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
})
