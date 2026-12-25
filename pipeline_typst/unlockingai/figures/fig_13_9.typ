// =====================================================================
// 图 13.9  两种设置（constant / randomized）下的碰撞等指标对比
// 原图：fig_13_9.png（947×663 px）。上下面板各 2 组 × 6 柱 + 误差棒；
// 数值按原图柱高近似，底部图例 3 列 × 2 行。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 947
#let H = 663
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let cols = (rgb("#0000ff"), rgb("#00e000"), rgb("#00a6d6"), rgb("#d00000"), rgb("#f5c2c2"), rgb("#ffff00"))
#let names = ([RL 基线], [VIPER 基线], [SafeVIPER 基线], [RL 安全性], [VIPER 安全性], [SafeVIPER 安全性])

#canvas({
  draw.rect(P(0, 0), P(947, 663), fill: white, stroke: none)
  let panel(y0, y1, data-c, data-r, err-c, err-r, title) = {
    draw.line(P(20, y0), P(20, y1), stroke: 1pt + black)
    draw.line(P(20, y1), P(910, y1), stroke: 1pt + black)
    for k in range(1, 4) {
      let yy = y1 - (y1 - y0) * k / 3
      draw.line(P(20, yy), P(910, yy), stroke: 0.5pt + luma(190))
    }
    let bw = 26
    let group(cx, vals, errs) = {
      for i in range(6) {
        let v = vals.at(i)
        let x1 = cx + i * bw
        let h = v * (y1 - y0) * 0.96
        draw.rect(P(x1, y1 - h), P(x1 + bw - 6, y1), fill: cols.at(i), stroke: 0.7pt + black)
        let e = errs.at(i)
        if e > 0 {
          let xe = x1 + (bw - 6) / 2
          let eh = e * (y1 - y0) * 0.96
          draw.line(P(xe, y1 - h - eh), P(xe, y1 - h + eh), stroke: 0.8pt + black)
          draw.line(P(xe - 5, y1 - h - eh), P(xe + 5, y1 - h - eh), stroke: 0.8pt + black)
          draw.line(P(xe - 5, y1 - h + eh), P(xe + 5, y1 - h + eh), stroke: 0.8pt + black)
        }
      }
    }
    group(130, data-c, err-c)
    group(560, data-r, err-r)
    if title != none {
      draw.content(P(452, y1 + 24), text(size: 11pt, title), anchor: "center")
    }
  }
  // 上面板：Crashes
  panel(20, 230, (0.96, 0.86, 0.94, 0.87, 0.88, 0.88), (0.84, 0.69, 0.86, 0.68, 0.62, 0.65),
    (0.015, 0.04, 0.01, 0.02, 0.03, 0.015), (0.03, 0.075, 0.01, 0.035, 0.03, 0.02), [碰撞数])
  // 下面板：其他指标
  panel(300, 540, (0.025, 0.30, 0.04, 0.0, 0.0, 0.0), (0.17, 0.57, 0.115, 0.04, 0.21, 0.015),
    (0.005, 0.225, 0.01, 0.0, 0.0, 0.0), (0.11, 0.19, 0.07, 0.01, 0.17, 0.005), none)
  draw.content(P(236, 564), text(size: 10pt)[恒定], anchor: "center")
  draw.content(P(668, 564), text(size: 10pt)[随机化], anchor: "center")
  // 图例
  draw.rect(P(108, 590), P(840, 650), fill: white, stroke: 0.9pt + black)
  for i in range(6) {
    let col = calc.rem(i, 3)
    let row = calc.floor(i / 3)
    let x = 124 + col * 240
    let y = 610 + row * 26
    draw.rect(P(x, y - 8), P(x + 11, y + 8), fill: cols.at(i), stroke: 0.6pt + black)
    draw.content(P(x + 18, y), text(size: 11pt, names.at(i)), anchor: "west")
  }
})
