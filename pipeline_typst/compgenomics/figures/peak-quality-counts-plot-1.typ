// H3K36me3 峰内 reads 百分比：实验组与 Input 的富集对比（灰=非峰，红=峰）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let col-not = rgb("#b3b3b3")
#let col-peak = rgb("#f40000")
// 各组数值（Not Peak, Peak，基线 0.0，最大值约 0.85）
#let groups = (
  (285, 0.43, 0.575),
  (620, 0.78, 0.235),
)
#let gx0 = 100
#let gx1 = 728
#let gy0 = 60
#let gy1 = 876
#let px(v) = gx0 + (v + 0.05) * (gx1 - gx0)
#let py(v) = gy1 - v / 0.82 * (gy1 - gy0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(430, 34), text(size: 9.6pt)[H3K36me3 峰内读段占比], anchor: "center")
  // 背景网格
  for v in (0.2, 0.4, 0.6) {
    draw.line(P(gx0, py(v)), P(gx1, py(v)), stroke: 1.6pt + rgb("#e6e6e6"))
  }
  for x in (285, 620) {
    draw.line(P(x, gy0), P(x, gy1), stroke: 1.6pt + rgb("#e6e6e6"))
  }
  draw.line(P(gx0, gy0), P(gx1, gy0), P(gx1, gy1), P(gx0, gy1), P(gx0, gy0), stroke: 1.6pt + rgb("#333333"))
  // 刻度
  for v in (0.0, 0.2, 0.4, 0.6) {
    draw.line(P(gx0, py(v)), P(gx0 - 12, py(v)), stroke: 1.6pt + rgb("#333333"))
    draw.content(P(gx0 - 22, py(v)), text(size: 9.6pt)[#v], anchor: "east")
  }
  // 柱子（每组件 I: 非峰左、峰右，宽度 0.22）
  let barw = 246
  for (cx, notp, peakt) in groups {
    let xa = cx - barw - 2
    draw.rect(P(xa, py(notp)), P(xa + barw, py(0)), fill: col-not, stroke: none)
    let xb = cx + 2
    draw.rect(P(xb, py(peakt)), P(xb + barw, py(0)), fill: col-peak, stroke: none)
    draw.line(P(xa, py(0)), P(xb + barw, py(0)), stroke: 1.6pt + rgb("#333333"))
  }
  draw.content(P(285, gy1 + 32), text(size: 9.6pt)[H3K36me3], anchor: "center")
  draw.content(P(620, gy1 + 32), text(size: 9.6pt)[Input], anchor: "center")
  draw.content(P(414, 940), text(size: 10.6pt, weight: "bold")[实验], anchor: "center")
  draw.content(P(62, 470), text(size: 10.6pt, weight: "bold", rot(-90deg, reflow: true)[区域内读段占比]), anchor: "center")
  // 图例
  draw.content(P(800, 380), text(size: 9.2pt)[富集], anchor: "west")
  draw.rect(P(800, 420), P(840, 458), fill: col-not, stroke: none)
  draw.content(P(852, 428), text(size: 8.5pt)[非峰区], anchor: "west")
  draw.rect(P(800, 474), P(840, 512), fill: col-peak, stroke: none)
  draw.content(P(852, 482), text(size: 8.5pt)[峰区], anchor: "west")
})
