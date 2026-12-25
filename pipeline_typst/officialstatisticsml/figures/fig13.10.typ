// 图 13.10　2022 年 1 月调查数据与模型分位数对比（总体）
// 横轴 Turnover (survey data) [log10]，纵轴 Turnover (admin data) [log10]，红线为 y = x。
#set page(width: 13cm, height: 13cm * 670 / 1119, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1119
#let H = 670
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 1070
  let y0 = 60
  let y1 = 570
  let X(v) = x0 + (v - 4.3) / 2.3 * (x1 - x0)
  let Y(v) = y1 - (v - 4.3) / 2.3 * (y1 - y0)
  draw.content(P(585, 26), text(size: 11.5pt, fill: luma(15))[Quantiles Survey data vs. Model. January 2022. (population)])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.5pt + luma(110))
  let xt = ((4.5, "4.5"), (5.0, "5.0"), (5.5, "5.5"), (6.0, "6.0"), (6.5, "6.5"))
  let yt = ((4.5, "4.5"), (5.0, "5.0"), (5.5, "5.5"), (6.0, "6.0"), (6.5, "6.5"))
  for (v, lab) in xt {
    draw.line(P(X(v), y0), P(X(v), y1), stroke: 0.4pt + luma(225))
    draw.content(P(X(v), y1 + 16), text(size: 8pt, fill: luma(25), lab))
  }
  for (v, lab) in yt {
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.4pt + luma(225))
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(size: 8pt, fill: luma(25), lab))
  }
  draw.content(P((x0 + x1) / 2, y1 + 48), text(size: 11pt, fill: luma(15))[Turnover (survey data) [log10]])
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 11pt, fill: luma(15))[Turnover (admin data) [log10]]))
  draw.line(P(X(4.3), Y(4.3)), P(X(6.6), Y(6.6)), stroke: 1.5pt + rgb("#d0403a"))
  // 分位点沿对角线，局部偏离
  for i in range(64) {
    let t = i / 63
    let sx = 4.42 + t * 1.93
    let ay = sx + 0.06 * calc.sin(i * 0.7) - 0.05 * calc.exp(-calc.pow((i - 22) / 5.0, 2))
    draw.circle(P(X(sx), Y(ay)), radius: 3.4 * u, fill: luma(10), stroke: none)
  }
})
