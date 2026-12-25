// =====================================================================
// 图 13.7  constant / randomized 设置下 6 种方法的相对表现柱状图（2 面板）
// 原图：fig_13_7.png（947×630 px）。上下面板各 2 组 × 6 柱，含误差棒；
// 数值按原图柱高近似；底部图例 3 列 × 2 行。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 947
#let H = 630
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let cols = (rgb("#0000ff"), rgb("#00e000"), rgb("#00a6d6"), rgb("#d00000"), rgb("#f5c2c2"), rgb("#ffff00"))
#let names = ([RL 基线], [VIPER 基线], [SafeVIPER 基线], [RL 安全性], [VIPER 安全性], [SafeVIPER 安全性])

#canvas({
  draw.rect(P(0, 0), P(947, 630), fill: white, stroke: none)
  let panel(y0, y1, data-c, data-r, title) = {
    // 面板边框（左、下轴）
    draw.line(P(44, y0), P(44, y1), stroke: 1pt + black)
    draw.line(P(44, y1), P(910, y1), stroke: 1pt + black)
    // 网格线
    for k in range(1, 4) {
      let yy = y1 - (y1 - y0) * k / 4
      draw.line(P(44, yy), P(910, yy), stroke: 0.5pt + luma(70))
    }
    let bw = 20
    let group(cx, vals, errs) = {
      for i in range(6) {
        let v = vals.at(i)
        let x1 = cx + i * bw
        let h = v * (y1 - y0) * 0.95
        draw.rect(P(x1, y1 - h), P(x1 + bw - 4, y1), fill: cols.at(i), stroke: 0.7pt + black)
        let e = errs.at(i)
        if e > 0 {
          let xe = x1 + (bw - 4) / 2
          draw.line(P(xe, y1 - h - e * (y1 - y0) * 0.95), P(xe, y1 - h + e * (y1 - y0) * 0.95), stroke: 0.8pt + black)
          draw.line(P(xe - 5, y1 - h - e * (y1 - y0) * 0.95), P(xe + 5, y1 - h - e * (y1 - y0) * 0.95), stroke: 0.8pt + black)
          draw.line(P(xe - 5, y1 - h + e * (y1 - y0) * 0.95), P(xe + 5, y1 - h + e * (y1 - y0) * 0.95), stroke: 0.8pt + black)
        }
      }
    }
    group(140, data-c, (0.03, 0.035, 0.015, 0.02, 0.03, 0.01))
    group(580, data-r, (0.03, 0.05, 0.02, 0.025, 0.03, 0.015))
    draw.content(P(460, y1 + 22), text(size: 10pt, title), anchor: "center")
  }
  // 上面板：Crashes（值高）
  panel(24, 250, (0.97, 0.87, 0.95, 0.88, 0.89, 0.88), (0.85, 0.70, 0.87, 0.69, 0.63, 0.66), [碰撞数])
  // 下面板：其他指标（值低）
  panel(340, 566, (0.03, 0.30, 0.04, 0.005, 0.005, 0.003), (0.17, 0.57, 0.12, 0.04, 0.21, 0.02), [])
  draw.content(P(235, 588), text(size: 10pt)[恒定], anchor: "center")
  draw.content(P(675, 588), text(size: 10pt)[随机化], anchor: "center")
  // 图例
  draw.rect(P(108, 598), P(840, 628), fill: white, stroke: 0.9pt + black)
  for i in range(6) {
    let col = calc.rem(i, 3)
    let row = calc.floor(i / 3)
    let x = 124 + col * 240
    let y = 607 + row * 13
    draw.rect(P(x, y - 4), P(x + 10, y + 5), fill: cols.at(i), stroke: 0.6pt + black)
    draw.content(P(x + 16, y), text(size: 8.5pt, names.at(i)), anchor: "west")
  }
})
