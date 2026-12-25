// 图 11.3　100 次流水线运行中克拉默 V 的分布（箱线图）
// 左箱：matched（匹配程序所得 V 的分布）；右箱：observed（样本中观测到的分布）；
// 绿色虚线为完整数据中观测到的 V，蓝色点划线为 D'Orazio (2019a) 的最佳/次佳结果参考。
#set page(width: 14cm, height: 14cm * 883 / 1053, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1053
#let H = 883
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#let boxplot(cx, ylo, q1, med, q3, yhi) = {
  let bw = 176
  draw.line(P(cx, ylo), P(cx, yhi), stroke: 1.6pt + luma(15))
  draw.rect(P(cx - bw, q3), P(cx + bw, q1), fill: white, stroke: 1.6pt + luma(15))
  draw.line(P(cx - bw, med), P(cx + bw, med), stroke: 2.6pt + luma(15))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 12
  let x1 = 1045
  let y0 = 10
  let y1 = 838
  // 绘图区背景与网格
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.0pt + luma(15))
  for k in range(1, 8) {
    let yy = y0 + k * (y1 - y0) / 8
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.5pt + luma(225))
  }
  draw.line(P(535, y0), P(535, y1), stroke: 0.5pt + luma(225))

  // 纵轴范围 0–1（对应 0.00–1.00）
  let Y(v) = y1 - v * (y1 - y0)
  // 水平参考线
  // 完整数据的 V = 0.478（绿色虚线）
  draw.line(P(x0 + 6, Y(0.478)), P(x1 - 6, Y(0.478)), stroke: 2.6pt + rgb("#1fa36a"), dash: (10pt, 5pt))
  // 最佳与次佳结果（蓝色点划线）
  draw.line(P(x0 + 6, Y(0.391)), P(x1 - 6, Y(0.391)), stroke: 2.0pt + rgb("#1f4fa8"), dash: (12pt, 4pt, 3pt, 4pt))
  draw.line(P(x0 + 6, Y(0.057)), P(x1 - 6, Y(0.057)), stroke: 2.0pt + rgb("#1f4fa8"), dash: (12pt, 4pt, 3pt, 4pt))

  // 箱线图：matched（左）
  boxplot(288, Y(0.16), Y(0.32), Y(0.397), Y(0.47), Y(0.70))
  // observed（右）
  boxplot(762, Y(0.43), Y(0.455), Y(0.470), Y(0.497), Y(0.55))

  // 横轴标签
  draw.content(P(288, y1 + 28), text(size: 10.5pt, fill: luma(70))[matched])
  draw.content(P(762, y1 + 28), text(size: 10.5pt, fill: luma(70))[observed])
})
