// 图 11.3：GAM 相对 logistic 回归的拟合改进量直方图，灰竖线标出某个参考值
#set page(width: 12cm, height: (12 * 737 / 795) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 795
#let H = 737
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// x：0..50 映射 px132..774；y：0..60 映射 px607..22
#let X(x) = 132.0 + x * (642.0 / 50.0)
#let Y(y) = 607.0 - y * (585.0 / 60.0)
// 每个 5 单位区间的频数（从原图柱高量取）
#let bars = ((0, 59), (5, 23), (10, 5), (15, 4), (20, 1), (25, 2), (30, 3), (35, 2), (40, 1), (45, 1))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 柱子（浅灰填充、深灰描边）
  for (x0, h) in bars {
    draw.rect(P(X(x0), Y(0)), P(X(x0 + 5), Y(h)), fill: luma(225), stroke: 0.6pt + ink)
  }
  // 坐标轴与刻度
  draw.rect(P(107, 22), P(774, 607), stroke: 0.9pt + ink)
  xaxis(P, 607, ((132, [0]), (261, [10]), (389, [20]), (517, [30]), (645, [40]), (774, [50])))
  yaxis(P, 107, ((607, [0]), (509, [10]), (412, [20]), (315, [30]), (217, [40]), (120, [50]), (23, [60])))
  draw.content(P(440, 675), text(size: 9pt)[GAM 相对逻辑回归的拟合改善量], anchor: "center")
  draw.content(P(40, 320), text(size: 9pt, rotate(-90deg, reflow: true)[频率]), anchor: "center")
  // 参考竖线（约 x=4.6）与底部小刻度
  draw.line(P(X(4.6), 607), P(X(4.6), 22), stroke: 1.4pt + luma(120))
  draw.line(P(X(4.6), 607), P(X(4.6), 614), stroke: 0.7pt + ink)
})
