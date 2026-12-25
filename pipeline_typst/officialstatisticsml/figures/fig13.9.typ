// 图 13.9　2022 年 1 月调查数据与模型分位数对比（抽样）
// 横轴 Turnover (survey data) [log10]，纵轴 Turnover (admin data) [log10]，红线为 y = x。
#set page(width: 13cm, height: 13cm * 658 / 1103, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1103
#let H = 658
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110
  let x1 = 1060
  let y0 = 55
  let y1 = 555
  let X(v) = x0 + v / 9.5 * (x1 - x0)
  let Y(v) = y1 - v / 9.0 * (y1 - y0)
  draw.content(P(585, 24), text(size: 11.5pt, fill: luma(15))[Quantiles Survey vs. Model. January 2022. (sampling)])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.5pt + luma(110))
  for k in range(0, 4) {
    let v = k * 2.5
    draw.line(P(X(v), y0), P(X(v), y1), stroke: 0.4pt + luma(225))
    draw.content(P(X(v), y1 + 16), text(size: 8pt, fill: luma(25))[#(v)])
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.4pt + luma(225))
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(size: 8pt, fill: luma(25))[#(v)])
  }
  for k in range(0, 4) {
    let v = 2 + k * 2
    if v <= 8 {
      draw.content(P(x0 - 10, Y(v)), anchor: "east", text(size: 8pt, fill: luma(25))[#v])
    }
  }
  draw.content(P((x0 + x1) / 2, y1 + 46), text(size: 10.5pt, fill: luma(15))[Turnover (survey data) [log10]])
  draw.content(P(34, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 10.5pt, fill: luma(15))[Turnover (admin data) [log10]]))
  // 红色 45 度线
  draw.line(P(X(-0.4), Y(-0.4)), P(X(9.2), Y(9.2)), stroke: 1.5pt + rgb("#d0403a"))
  // 分位点沿对角线
  for i in range(70) {
    let t = i / 69
    let sx = 5.0 + t * 4.3
    let ay = sx + 0.03 * calc.sin(i * 1.7)
    draw.circle(P(X(sx), Y(ay)), radius: 3.4 * u, fill: luma(10), stroke: none)
  }
  // 离群点（x=0 与 y=0 附近）
  draw.circle(P(X(0.0), Y(0.05)), radius: 3.4 * u, fill: luma(10), stroke: none)
  draw.circle(P(X(3.95), Y(0.0)), radius: 3.4 * u, fill: luma(10), stroke: none)
  draw.circle(P(X(4.65), Y(0.0)), radius: 3.4 * u, fill: luma(10), stroke: none)
  draw.circle(P(X(4.95), Y(3.8)), radius: 3.4 * u, fill: luma(10), stroke: none)
})
