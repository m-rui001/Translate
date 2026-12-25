// 20 次重复实验中 PAX6 基因表达的散点与频数分布（base R graphics 风格）。原图 960×1075。
#set page(width: 12cm, height: 13.438cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 1075), fill: white, stroke: none)
  draw.content(P(560, 74), text(size: 9.2pt, weight: "bold")[PAX6 表达], anchor: "center")
  // 上方散点图区
  let x0 = 250
  let x1 = 878
  let y0 = 100
  let y1 = 678
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.6pt + black)
  let px(v) = x0 + (x1 - x0) * v / 12.25
  let py(i) = y1 - (y1 - y0) * (i + 0.5) / 20
  // 实验标签与水平虚线网格
  for i in range(20) {
    let yy = y1 - (y1 - y0) * (i + 0.5) / 20
    draw.line(P(x0 + 6, yy), P(x1 - 6, yy), stroke: (paint: rgb("#999999"), thickness: 0.8pt, dash: "dashed"))
    draw.content(P(x0 - 14, yy), text(size: 6.7pt)[实验 #(i + 1)], anchor: "east")
  }
  // 20 个实验的表达值（按原图位置近似）
  let vals = (6.28, 6.45, 6.48, 6.0, 6.02, 6.7, 4.55, 5.75, 6.22, 6.98, 5.92, 6.4, 6.4, 6.28, 5.5, 6.2, 7.08, 5.62, 6.18, 5.72)
  for (i, v) in vals.enumerate() {
    draw.circle(P(px(v), py(i)), radius: 8 * u, fill: black, stroke: none)
  }
  // 红色竖线（总体均值参考）
  draw.line(P(px(6.05), y1), P(px(6.05), y0), stroke: 1.4pt + rgb("#f01010"))
  // x 轴刻度
  for v in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.6pt + black)
    draw.content(P(px(v), y1 + 44), text(size: 6.7pt)[#v], anchor: "center")
  }
  // 下方直方图
  let hy0 = 790
  let hy1 = 968
  draw.rect(P(x0, hy0), P(x1, hy1), stroke: 1.6pt + black)
  let hy(v) = hy1 - (hy1 - hy0) * v / 6.5
  let bins = ((3.9, 0), (4.1, 1), (4.3, 0), (4.7, 0), (4.9, 2), (5.1, 5), (5.3, 6), (5.5, 4), (5.7, 2), (5.9, 0), (6.1, 4), (6.3, 0), (6.5, 3))
  // 原图柱：4–5.5 区间以及 6–7.5 区间
  let hbins = ((4.0, 4.4, 1), (4.4, 4.8, 0), (4.8, 5.2, 2), (5.2, 5.6, 5), (5.6, 6.0, 6), (6.0, 6.4, 4), (6.4, 6.8, 0), (6.8, 7.2, 3))
  // 实际原图：柱位于 4.2–4.5(1), 5.2–5.5(2), 5.5–5.8(5), 5.8–6.1(6), 6.1–6.4(4), 6.4–6.7(4), 6.7–7.0(2)
  for (a, b, h) in ((4.2, 4.5, 1), (5.1, 5.4, 2), (5.4, 5.7, 5), (5.7, 6.0, 6), (6.0, 6.3, 4), (6.3, 6.6, 4), (6.6, 7.0, 2)) {
    draw.rect(P(px(a), hy(h)), P(px(b), hy(0)), fill: rgb("#f01010"), stroke: 1.2pt + black)
  }
  for v in (0, 2, 4, 6) {
    draw.line(P(x0 - 12, hy(v)), P(x0, hy(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, hy(v)), text(size: 6.7pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(150, (hy0 + hy1) / 2), text(size: 7.4pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  for v in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(px(v), hy1), P(px(v), hy1 + 12), stroke: 1.6pt + black)
    draw.content(P(px(v), hy1 + 38), text(size: 6.7pt)[#v], anchor: "center")
  }
})
