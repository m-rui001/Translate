// 图 13.5　2020 年 2 月至 2021 年 4 月西班牙全国工业生产周转指数的早期估计
// 三个批次面板（batch 1: t+20、batch 2: t+27、batch 3: t+38）：灰色圆点 advanced ± rmse（带误差棒）、
// 红色方块 final、蓝色三角 initial，虚线连接 advanced 点；右侧灰色条带 general。
#set page(width: 15cm, height: 15cm * 972 / 1343, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1343
#let H = 972
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 月度序列（2020-02 至 2024-01 的示意，24 个点）
#let series = (104, 103, 102, 85, 76, 88, 102, 111, 108, 104, 113, 115, 111, 104, 106, 113, 108, 100, 104, 104, 104, 106, 105, 121)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.content(P(671, 28), text(size: 9.6pt, weight: "bold", fill: luma(15))[Industrial Turnover Index])
  // 图例
  draw.content(P(150, 68), anchor: "west", text(size: 6.0pt, fill: luma(25))[Index Version])
  draw.circle(P(330, 68), radius: 3.0 * u, fill: luma(80), stroke: none)
  draw.content(P(340, 68), anchor: "west", text(size: 5.8pt, fill: luma(25))[advanced ± rmse])
  draw.rect(P(500, 64), P(510, 74), fill: rgb("#c0392b"), stroke: none)
  draw.content(P(516, 68), anchor: "west", text(size: 5.8pt, fill: luma(25))[final])
  draw.line(P(620, 74), P(630, 60), P(640, 74), close: true, fill: rgb("#3a4ab0"), stroke: none)
  draw.content(P(646, 68), anchor: "west", text(size: 5.8pt, fill: luma(25))[initial])

  let heads = ([batch 1: t+20], [batch 2: t+27], [batch 3: t+38])
  let pxs = (62, 400, 738)
  let pw = 330
  let y0 = 100
  let y1 = 860
  let ymin = 60
  let ymax = 130
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  // 每月标签（2020-02 至 2024-01）
  let months = ("01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12")
  for (ci, px) in pxs.enumerate() {
    draw.rect(P(px, 85), P(px + pw, 110), fill: luma(215), stroke: 0.5pt + luma(140))
    draw.content(P(px + pw / 2, 97), text(size: 7.0pt, fill: luma(20), heads.at(ci)))
    draw.rect(P(px, y0), P(px + pw, y1), fill: rgb("#fafafa"), stroke: 0.6pt + luma(100))
    // y 刻度（仅第一面板）
    for k in range(0, 5) {
      let v = 60 + k * 15
      let yy = Y(v)
      draw.line(P(px, yy), P(px + pw, yy), stroke: 0.3pt + luma(215))
      if ci == 0 { draw.content(P(px - 8, yy), anchor: "east", text(size: 6.0pt, fill: luma(25))[#v]) }
    }
    // 面板内 24 个月，使用与总序列相近的摆动
    let vals = ()
    for i in range(24) {
      let base = 104 + 8 * calc.sin(i * 0.9 + ci * 0.4) + (if i == 23 { 16 } else { 0 })
      if i == 4 { base = 72 }
      if i == 0 { base = 104 }
      vals.push(base)
    }
    let X(i) = px + 10 + i * ((pw - 20) / 23)
    // 误差棒与 advanced 点（每 2 个月一个圆点，模拟原图）
    for i in range(24) {
      if calc.rem(i, 2) == 0 {
        let err = 8 + 3 * calc.sin(i * 1.3)
        draw.line(P(X(i), Y(vals.at(i) - err)), P(X(i), Y(vals.at(i) + err)), stroke: 0.5pt + luma(40))
        draw.line(P(X(i) - 2.5, Y(vals.at(i) - err)), P(X(i) + 2.5, Y(vals.at(i) - err)), stroke: 0.5pt + luma(40))
        draw.line(P(X(i) - 2.5, Y(vals.at(i) + err)), P(X(i) + 2.5, Y(vals.at(i) + err)), stroke: 0.5pt + luma(40))
      }
    }
    // 虚线连接 advanced
    for i in range(1, 24) {
      draw.line(P(X(i - 1), Y(vals.at(i - 1))), P(X(i), Y(vals.at(i))), stroke: 0.6pt + luma(35), dash: (3pt, 2pt))
    }
    // 点：advanced（灰圆）、final（红方）、initial（蓝三角）
    for i in range(24) {
      let yy = vals.at(i)
      draw.circle(P(X(i), Y(yy)), radius: 3.2 * u, fill: luma(70), stroke: none)
      if calc.rem(i, 2) == 0 {
        draw.rect(P(X(i) - 3.5, Y(yy - 4) - 3.5), P(X(i) + 3.5, Y(yy - 4) + 3.5), fill: rgb("#c0392b"), stroke: none)
      }
      draw.line(P(X(i), Y(yy - 3) - 5), P(X(i) + 4.2, Y(yy - 3) + 3), P(X(i) - 4.2, Y(yy - 3) + 3), close: true, fill: rgb("#3a4ab0"), stroke: none)
    }
    // 横轴标签（每 2 个月，旋转）
    for jj in range(12) {
      let i = jj * 2
      let m = months.at(calc.rem(i, 12))
      let yr = 20 + calc.floor(i / 12) + 20
      draw.content(P(X(i), y1 + 8), anchor: "north-east", rotate(-60deg, reflow: true, text(size: 5.0pt, fill: luma(45))[#m/#(20 + calc.floor(i / 12))]))
    }
  }
  // 右侧 general 条带
  draw.rect(P(1090, 100), P(1125, 860), fill: luma(225), stroke: 0.5pt + luma(140))
  draw.content(P(1108, 480), rotate(-90deg, reflow: true, text(size: 7.0pt, fill: luma(20))[general]))
})
