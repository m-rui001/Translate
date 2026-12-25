// 图 10.1：线性响应函数（黑色直线 y = 3 - 2x）与标准差函数（灰色曲线 σ(x) = 1 + x²/2）
#set page(width: 12cm, height: (12 * 736 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 736
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 像素坐标到数据坐标的映射（由原图刻度量取）
#let X(x) = 453.0 + x * 64.1     // x=0 位于 px453，每单位 64.1px
#let Y(y) = 175.5 - y * 28.7     // y=0 位于 px175.5，每单位 28.7px
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 绘图边框
  draw.rect(P(107, 9), P(800, 630), stroke: 1pt + ink)
  // 坐标刻度
  xaxis(P, 630, ((196.5, [-4]), (325, [-2]), (453, [0]), (581, [2]), (709.5, [4])))
  yaxis(P, 107, ((32, [5]), (175.5, [0]), (319, [-5]), (463, [-10]), (606, [-15])))
  // 轴标签
  draw.content(P(453, 700), text(size: 8pt)[索引], anchor: "center")
  draw.content(P(43, 320), text(size: 8pt, rotate(-90deg, reflow: true)[0]), anchor: "center")
  // 黑色直线：y = 3 - 2x，在绘图区内从左边界上方到右边界
  let xl = (3 - 6.05) / 2   // 直线与绘图区上边界的交点（y≈6.05）
  let xr = 5.42
  draw.line(P(X(xl), Y(3 - 2 * xl)), P(X(xr), Y(3 - 2 * xr)), stroke: 0.9pt + ink)
  // 灰色曲线：σ(x) = 1 + x²/2
  let pts = ()
  for i in range(0, 101) {
    let x = -3.05 + i * 0.061   // 只画入绘图区内的部分（|x|<=3.05）
    pts.push(P(X(x), Y(1 + x * x / 2)))
  }
  draw.line(..pts, stroke: 1pt + gray)
})
