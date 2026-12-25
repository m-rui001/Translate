// 图 13.14　按发布频率比较的指数序列（Male 面板）
// 图例：quarterly published（灰带）、monthly（灰实线）、weekly（灰虚线）；
// 顶部条带 Male；横轴为 2023 年 3 月至 12 月，纵轴约 -2.5 至 2.5。
#set page(width: 15cm, height: 15cm * 544 / 914, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 914
#let H = 544
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部图例
  draw.rect(P(200, 12), P(224, 30), fill: luma(215), stroke: 0.7pt + luma(30))
  draw.content(P(232, 21), anchor: "west", text(size: 7.4pt, fill: luma(20))[quarterly published])
  draw.rect(P(395, 12), P(419, 30), fill: luma(230), stroke: 0.7pt + luma(30))
  draw.content(P(427, 21), anchor: "west", text(size: 7.4pt, fill: luma(20))[monthly])
  draw.rect(P(530, 12), P(554, 30), fill: white, stroke: 0.7pt + luma(140))
  draw.content(P(562, 21), anchor: "west", text(size: 7.4pt, fill: luma(20))[weekly])

  // 面板边框与 Male 条带
  let x0 = 55
  let x1 = 870
  let y0 = 62
  let y1 = 465
  draw.rect(P(x0, 38), P(x1, 62), fill: luma(215), stroke: 0.7pt + luma(40))
  draw.content(P((x0 + x1) / 2, 50), text(size: 8.0pt, weight: "bold", fill: luma(15))[Male])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.7pt + luma(50))
  let n = 40
  let X(i) = x0 + i / (n - 1) * (x1 - x0)
  let Y(v) = (y0 + y1) / 2 - v / 2.5 * (y1 - y0) / 2
  for k in range(-2, 3) {
    let yy = Y(k)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.3pt + luma(225))
  }
  // 横轴日期标签
  for (i, lab) in ((0, "2023-03-01 (09)"), (11, "2023-06-01 (22)"), (23, "2023-09-01 (35)"), (35, "2023-12-01 (48)")) {
    draw.line(P(X(i), y1), P(X(i), y1 + 4), stroke: 0.5pt + luma(40))
    draw.content(P(X(i), y1 + 10), anchor: "north-east", rotate(-40deg, reflow: true, text(size: 5.8pt, fill: luma(45), lab)))
  }
  draw.content(P(x1 + 16, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 7.0pt, fill: luma(25))[H02]))

  // quarterly published：分季阶梯灰带（上下界）
  let qup = (-0.4, -0.4, 0.2, 0.6, 1.4, 1.0, 0.4, 0.0)
  let qlo = (-1.4, -1.5, -1.2, -1.3, -0.6, -1.2, -1.3, -1.2)
  let steps = 5
  for k in range(8) {
    let i1 = k * steps
    let i2 = calc.min(n - 1, (k + 1) * steps - 1)
    draw.rect(P(X(i1), Y(qup.at(k))), P(X(i2), Y(qlo.at(k))), fill: luma(232), stroke: none)
  }
  // 上下界实线
  for k in range(8) {
    let i1 = k * steps
    let i2 = calc.min(n - 1, (k + 1) * steps - 1)
    draw.line(P(X(i1), Y(qup.at(k))), P(X(i2), Y(qup.at(k))), stroke: 0.8pt + luma(60))
    draw.line(P(X(i1), Y(qlo.at(k))), P(X(i2), Y(qlo.at(k))), stroke: 0.8pt + luma(60))
  }
  // monthly：阶梯深灰线（原图中部）
  let mon = (-0.35, -0.35, -0.3, -0.3, 0.0, 0.0, 0.45, 0.45, 0.2, 0.2, 0.35, 0.35)
  for k in range(12) {
    let i1 = k * 3
    let i2 = calc.min(n - 1, (k + 1) * 3 - 1)
    draw.line(P(X(i1), Y(mon.at(k))), P(X(i2), Y(mon.at(k))), stroke: 1.1pt + luma(30))
    if k > 0 {
      draw.line(P(X(i1), Y(mon.at(k - 1))), P(X(i1), Y(mon.at(k))), stroke: 0.8pt + luma(30))
    }
  }
  // weekly：灰色虚线锯齿
  for i in range(1, n) {
    let v1 = 0.2 * calc.sin(i * 1.9 + 0.3) - 0.35 + 0.25 * calc.exp(-calc.pow((i - 20) / 6.0, 2))
    let v2 = 0.2 * calc.sin(i * 1.9 + 0.3) - 0.35 + 0.25 * calc.exp(-calc.pow((i - 20) / 6.0, 2))
    draw.line(P(X(i - 1), Y(v1)), P(X(i), Y(v2)), stroke: 0.7pt + luma(120), dash: (2pt, 2pt))
  }
  // 水平参考线（0）
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 0.9pt + luma(10))
})
