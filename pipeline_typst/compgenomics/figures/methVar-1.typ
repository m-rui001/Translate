// 每个 CpG 位点甲基化标准差（mds）的直方图（base R graphics 风格，蓝色柱）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 86), text(size: 8.5pt, weight: "bold")[MDS 直方图], anchor: "center")
  let x0 = 182
  let x1 = 850
  let y0 = 168
  let y1 = 744
  // 数据坐标 x 0..50（bin 宽 5），y 0..460
  let px(v) = x0 + (x1 - x0) * v / 50
  let py(v) = y1 - (y1 - y0) * v / 460
  let bars = (455, 168, 110, 76, 64, 50, 35, 16, 4, 4)
  for (i, h) in bars.enumerate() {
    draw.rect(P(px(i * 5), py(h)), P(px((i + 1) * 5), py(0)), fill: rgb("#4472d8"), stroke: 1.8pt + black)
  }
  draw.line(P(px(0), py(0)), P(px(50), py(0)), stroke: 1.6pt + black)
  for v in (0, 10, 20, 30, 40, 50) {
    draw.line(P(px(v), py(0)), P(px(v), py(0) - 18), stroke: 1.6pt + black)
    draw.content(P(px(v), py(0) + 44), text(size: 6.4pt)[#v], anchor: "center")
  }
  draw.line(P(x0, py(0)), P(x0, py(450)), stroke: 1.6pt + black)
  for v in (0, 100, 200, 300, 400) {
    draw.line(P(x0, py(v)), P(x0 - 18, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 40, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(54, 460), text(size: 6.7pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(520, 900), text(size: 6.7pt)[每个 CpG 的标准差], anchor: "center")
})
