// =====================================================================
// 图 14.2 —— 两个压力源单独、相加与相互作用时的假设反应
// 原图：figures/fig14.2.jpg（794×584 px，书内中文版）
// 五根柱：应激源A 10、应激源B 30（单一压力源）；加和 40（不相互作用）；
// 拮抗 20、协同 60（互动）；两条竖虚线分组。纵轴 0–80（生物反应）。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 794
#let px-h = 584
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f6fae")
#let c-green = rgb("#4f8a3f")
#let c-orange = rgb("#c9682a")
#let c-ink = rgb("#333333")

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)
  // 坐标轴
  let x0 = 82
  let ybase = 508
  let ytop = 12
  draw.line(P(x0, ytop), P(x0, ybase), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  draw.line(P(x0, ybase), P(786, ybase), stroke: (paint: rgb("#b0b0b0"), thickness: 1pt))
  for i in range(9) {
    let v = i * 10
    let yy = ybase - v / 80 * (ybase - ytop)
    draw.content(P(68, yy), anchor: "east", text(size: 12pt, fill: c-ink)[#v])
  }
  draw.content(P(30, 268), anchor: "center", text(size: 8pt, fill: c-ink)[生物反应])

  // 柱：中心 x、数值、颜色
  let bars = (
    (155, 10, c-blue), (282, 30, c-blue), (441, 40, c-green),
    (595, 20, c-orange), (720, 60, c-orange),
  )
  for (cx, v, col) in bars {
    let h = v / 80 * (ybase - ytop)
    draw.rect(P(cx - 44, ybase - h), P(cx + 44, ybase), fill: col, stroke: none)
    draw.content(P(cx, ybase - h - 18), anchor: "center", text(size: 12pt, fill: c-ink)[#v])
  }
  // 竖虚线
  for xd in (345, 500) {
    draw.line(P(xd, ytop), P(xd, ybase), stroke: (paint: rgb("#777777"), thickness: 1.2pt, dash: (5pt, 4pt)))
  }
  // 分组标题
  draw.content(P(205, 74), anchor: "center", text(size: 15pt, fill: c-ink)[单一压力源])
  draw.content(P(422, 68), anchor: "center", text(size: 15pt, fill: c-ink)[不])
  draw.content(P(422, 100), anchor: "center", text(size: 15pt, fill: c-ink)[相互作用])
  draw.content(P(660, 74), anchor: "center", text(size: 15pt, fill: c-ink)[互动])
  // x 轴标签
  for (cx, lab) in ((155, "应激源A"), (282, "应激源B"), (441, "加和"), (595, "拮抗"), (720, "协同")) {
    draw.content(P(cx, ybase + 28), anchor: "center", text(size: 13pt, fill: c-ink)[#lab])
  }
  draw.content(P(434, 570), anchor: "center", text(size: 13pt, fill: c-ink)[压力源])
})
