// 图 13.8　2022 年 12 月调查数据与行政数据的对比
// 横轴 Turnover (survey data)，纵轴 Turnover (admin data)；黑点为各企业，红线为对角/回归线，另有若干离群点。
#set page(width: 15cm, height: 15cm * 735 / 1147, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1147
#let H = 735
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 105
  let x1 = 1110
  let y0 = 60
  let y1 = 620
  let vmax = 3.2e9
  let X(v) = x0 + v / 2.1e9 * (x1 - x0)
  let Y(v) = y1 - v / vmax * (y1 - y0)

  draw.content(P(600, 26), text(size: 12pt, fill: luma(15))[Survey data vs. Administrative data. December 2022])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.6pt + luma(100))
  // 网格与刻度
  for k in range(0, 5) {
    let v = k * 5e8
    draw.line(P(X(v), y0), P(X(v), y1), stroke: 0.4pt + luma(225))
    draw.content(P(X(v), y1 + 14), text(size: 7.6pt, fill: luma(25))[#(v)])
  }
  for k in range(0, 4) {
    let v = k * 1e9
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(225))
    let lab = if k == 0 { "0e+00" } else { str(k) + "e+09" }
    draw.content(P(x0 - 10, yy), anchor: "east", text(size: 7.6pt, fill: luma(25), lab))
  }
  draw.content(P((x0 + x1) / 2, y1 + 48), text(size: 10pt, fill: luma(15))[Turnover (survey data)])
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 10pt, fill: luma(15))[Turnover (admin data)]))
  // 红色直线
  draw.line(P(X(0), Y(0)), P(X(2.1e9), Y(2.2e9)), stroke: 1.6pt + rgb("#d0403a"))
  // 密集点簇（小企业）与若干大企业点
  for i in range(120) {
    let sv = 0.05e9 + (i / 120) * 0.55e9 + 0.02e9 * calc.sin(i * 7.1)
    let av = sv * (0.75 + 0.45 * calc.abs(calc.sin(i * 2.3))) + 0.01e9 * calc.cos(i * 5.3)
    draw.circle(P(X(sv), Y(av)), radius: 2.4 * u, fill: luma(15), stroke: none)
  }
  let outliers = ((0.30e9, 0.52e9), (0.42e9, 0.44e9), (0.50e9, 0.48e9), (0.87e9, 0.85e9), (1.42e9, 2.3e9), (1.86e9, 0.14e9), (1.96e9, 0.18e9), (2.02e9, 2.02e9), (0.65e9, 3.45e9), (0.53e9, 0.32e9), (0.36e9, 0.30e9), (0.73e9, 0.55e9))
  for (sv, av) in outliers {
    draw.circle(P(X(sv), Y(av)), radius: 3.2 * u, fill: luma(15), stroke: none)
  }
})
