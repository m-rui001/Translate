// 图 12.22　2014 年 11 月至 2024 年 9 月意大利电力进口时间序列
// 绿色折线为 12 个月差分（Lag 12 months differences），橙色线为均值；
// 纵轴范围约 -2e9 至 2e9。
#set page(width: 15cm, height: 15cm * 600 / 1382, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 600
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 115
  let x1 = 1350
  let y0 = 105
  let y1 = 490
  let ymid = (y0 + y1) / 2
  let Y(v) = ymid - v / 2000000000 * (y1 - y0) / 2

  // 外框
  draw.rect(P(55, 40), P(1368, 558), fill: white, stroke: 0.6pt + luma(190))
  draw.content(P(72, 62), anchor: "west", text(size: 7.2pt, fill: luma(40))[Time Series: Italy - All countries])
  draw.content(P(1320, 62), anchor: "east", text(size: 6.4pt, fill: rgb("#2f6fa8"))[Download  ▾])

  // 网格与刻度
  for k in range(0, 9) {
    let v = -2000000000 + k * 500000000
    let yy = Y(v)
    draw.line(P(x0, yy), P(x1, yy), stroke: 0.4pt + luma(225))
    draw.content(P(x0 - 6, yy), anchor: "east", text(size: 5.4pt, fill: luma(40))[#(v / 1000000)])
  }
  // 0 线
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 0.6pt + luma(140))
  // 横轴月份刻度（每年 3 月与 9 月），竖排
  let months = ("Nov 2014", "Mar 2015", "Sep 2015", "Mar 2016", "Sep 2016", "Mar 2017", "Sep 2017", "Mar 2018", "Sep 2018", "Mar 2019", "Sep 2019", "Mar 2020", "Sep 2020", "Mar 2021", "Sep 2021", "Mar 2022", "Sep 2022", "Mar 2023", "Sep 2023", "Mar 2024", "Sep 2024")
  for (k, m) in months.enumerate() {
    let xx = x0 + (x1 - x0) * k / (months.len() - 1)
    draw.line(P(xx, y1), P(xx, y1 + 4), stroke: 0.5pt + luma(80))
    draw.content(P(xx, y1 + 10), anchor: "north-east", rotate(-55deg, reflow: true, text(size: 5.2pt, fill: luma(50), m)))
  }
  // 图例（顶部中间）
  draw.rect(P(560, 84), P(577, 92), fill: rgb("#3a9a5c"), stroke: none)
  draw.content(P(582, 88), anchor: "west", text(size: 6.0pt, fill: luma(40))[Lag 12 months differences])
  draw.rect(P(840, 84), P(857, 92), fill: rgb("#f2d24a"), stroke: none)
  draw.content(P(862, 88), anchor: "west", text(size: 6.0pt, fill: luma(40))[Mean])

  // 月度序列（约 119 个月）：2014-11 至 2021 平稳，2022 上升，2023 转负，2024 回升
  let n = 118
  let vals = ()
  for i in range(n) {
    let t = i / (n - 1)
    let v = 0.0
    if t < 0.70 {
      v = 60000000 * calc.sin(i * 1.7) + 30000000 * calc.cos(i * 0.9)
    } else if t < 0.82 {
      v = (t - 0.70) / 0.12 * 1500000000 + 120000000 * calc.sin(i * 2.0)
    } else if t < 0.88 {
      v = 1500000000 - (t - 0.82) / 0.06 * 2900000000 + 90000000 * calc.sin(i * 2.2)
    } else {
      v = -1400000000 + (t - 0.88) / 0.12 * 1300000000 + 180000000 * calc.sin(i * 1.9)
    }
    vals.push(v)
  }
  for i in range(1, n) {
    let xa = x0 + (x1 - x0) * (i - 1) / (n - 1)
    let xb = x0 + (x1 - x0) * i / (n - 1)
    draw.line(P(xa, Y(vals.at(i - 1))), P(xb, Y(vals.at(i))), stroke: 1.1pt + rgb("#3a9a5c"))
  }
  // 均值线（接近 0）
  draw.line(P(x0, Y(23000000)), P(x1, Y(23000000)), stroke: 1.2pt + rgb("#e6c23a"))

  // 底部统计文字
  draw.content(P(560, 586), anchor: "west", text(size: 5.6pt, fill: luma(55))[Mean: 23,668,757  Standard deviation: 402,180,261])
})
