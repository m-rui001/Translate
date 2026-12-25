// 柱状图：CpGi 与 exon 在 test/control 两组中的百分比（base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 90), text(size: 8.5pt, weight: "bold")[试想 %s], anchor: "center")
  let x0 = 160
  let x1 = 850
  let y0 = 155
  let y1 = 760
  let px(c) = x0 + (x1 - x0) * c / 4
  let py(v) = y1 - (y1 - y0) * v / 70
  // 四根柱
  let bars = (("CpGi", 50, rgb("#ff1010")), ("外显子", 70, rgb("#ff1010")), ("CpGi", 35, rgb("#1010ff")), ("外显子", 25, rgb("#1010ff")))
  for (i, (nm, h, col)) in bars.enumerate() {
    let bx0 = px(i) + 20
    let bx1 = px(i + 1) - 20
    draw.rect(P(bx0, py(h)), P(bx1, py(0)), fill: col, stroke: 1.4pt + black)
    draw.content(P((bx0 + bx1) / 2, py(0) + 44), text(size: 6.7pt)[#nm], anchor: "center")
  }
  // 轴
  draw.line(P(x0, py(0)), P(x1, py(0)), stroke: 1.6pt + black)
  draw.line(P(x0, py(0)), P(x0, py(70)), stroke: 1.6pt + black)
  for v in (0, 10, 20, 30, 40, 50, 60, 70) {
    draw.line(P(x0, py(v)), P(x0 - 14, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 6.4pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(44, 458), text(size: 7.1pt, rot(-90deg, reflow: true)[百分比]), anchor: "center")
  // 图例
  draw.rect(P(672, 150), P(870, 276), stroke: 1.4pt + black)
  draw.rect(P(704, 176), P(742, 204), fill: rgb("#ff1010"), stroke: 1.2pt + black)
  draw.content(P(760, 190), text(size: 6.7pt)[测试], anchor: "west")
  draw.rect(P(704, 230), P(742, 258), fill: rgb("#1010ff"), stroke: 1.2pt + black)
  draw.content(P(760, 244), text(size: 6.7pt)[对照], anchor: "west")
})
