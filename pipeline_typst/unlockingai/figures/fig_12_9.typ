// =====================================================================
// 图 12.9  Mahalanobis 距离阈值与拒绝图像块比例
// 原图：fig_12_9.png（1087×445 px）。三条折线：分布内正确（蓝）、
// 分布内错误（红）、分布外（绿）；数值按原图量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 1087
#let H = 445
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#4472c4")
#let red = rgb("#c0392b")
#let green = rgb("#7ea63c")

#canvas({
  draw.rect(P(0, 0), P(1087, 445), fill: white, stroke: none)
  // 绘图区：x 212..1010；y 0..1 → 305..26
  let Y(v) = 305 - v * 279
  // 水平网格与 y 刻度
  for k in range(11) {
    let v = k / 10
    draw.line(P(212, Y(v)), P(1010, Y(v)), stroke: 0.6pt + luma(200))
    draw.content(P(200, Y(v)), text(size: 9pt)[#if k == 0 { "0" } else if k == 10 { "1" } else { str(v) }], anchor: "east")
  }
  // x 类别
  let xlabels = ([w/o], [500], [250], [150], [125], [110], [90], [80], [25])
  let xs = range(9).map(i => 240 + i * 94)
  for (i, xl) in xlabels.enumerate() {
    draw.content(P(xs.at(i), 326), text(size: 10pt, xl), anchor: "center")
  }
  // 三条折线
  let series = (
    (blue, (0, 0, 0, 0, 0, 0.01, 0.02, 0.05, 0.66)),
    (red, (0, 0.11, 0.135, 0.20, 0.24, 0.28, 0.36, 0.41, 0.96)),
    (green, (0, 0.06, 0.24, 0.36, 0.42, 0.47, 0.56, 0.61, 0.97)),
  )
  for (col, ys) in series {
    let pts = ()
    for i in range(9) { pts.push(P(xs.at(i), Y(ys.at(i)))) }
    draw.line(..pts, stroke: 2pt + col)
    for i in range(9) {
      draw.circle(P(xs.at(i), Y(ys.at(i))), radius: 4 * u, fill: col, stroke: none)
    }
  }
  // 轴标题
  draw.content(P(610, 372), text(size: 11pt)[马氏距离阈值], anchor: "center")
  draw.content(P(60, 170), text(size: 11pt, rotate(-90deg)[被拒绝图块比例]), anchor: "center")
  // 图例
  let lg = ((blue, [分布内正确], 200), (red, [分布内错误], 470), (green, [分布外], 730))
  for (col, t, x) in lg {
    draw.line(P(x, 410), P(x + 34, 410), stroke: 2pt + col)
    draw.circle(P(x + 17, 410), radius: 4 * u, fill: col, stroke: none)
    draw.content(P(x + 44, 410), text(size: 10pt, t), anchor: "west")
  }
})
