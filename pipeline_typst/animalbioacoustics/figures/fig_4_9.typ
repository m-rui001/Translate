// 图 4.9 梳状滤波/干涉响应曲线（蓝实线与红色点线参考）
#set page(width: 9.5cm, height: 8.93cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 559
#let H = 526
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#2860b0")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 34
  let x1 = 544
  let y0 = 20
  let y1 = 440
  // 外框与刻度
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.8pt + ink)
  draw.line(P(x1, y0), P(x1, y1), stroke: 0.8pt + ink)
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.8pt + ink)
  // 轴刻度（无数字，仅短刻度）
  for i in range(1, 10) {
    let x = x0 + i / 10 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 0.6pt + ink)
    draw.line(P(x, y0), P(x, y0 + 6), stroke: 0.6pt + ink)
  }
  for i in range(1, 5) {
    let y = y1 - i / 5 * (y1 - y0)
    draw.line(P(x0, y), P(x0 - 5, y), stroke: 0.6pt + ink)
  }
  // 响应函数：近似 |cos(a / x)|，左侧密、右侧疏
  let resp(xx) = {
    // xx 为 0..1，取相位 ~ 0.9 / (xx + 0.012)
    let ph = 1.05 / (xx + 0.006)
    calc.abs(calc.cos(ph * 1.9)) * (0.86 - 0.18 * xx)
  }
  let pts = ()
  for i in range(0, 1000) {
    let xx = i / 999
    let x = x0 + xx * (x1 - x0)
    let v = resp(xx)
    pts.push(P(x, y1 - v * (y1 - y0)))
  }
  draw.line(..pts, stroke: 2.0pt + blue)
  // 左侧密集振荡区（0..~32 px）实心填充效果
  for i in range(0, 26) {
    let xx = i / 900
    let x = x0 + xx * (x1 - x0)
    let v = resp(xx)
    draw.line(P(x, y1), P(x, y1 - v * (y1 - y0)), stroke: 1.0pt + blue)
  }
  // 红色点线：从约 x0+170 处的高位线性下降
  let rpts = ()
  for i in range(0, 100) {
    let t = i / 99
    let x = x0 + 170 + t * (x1 - x0 - 170)
    let v = 0.92 - 0.34 * t
    rpts.push(P(x, y1 - v * (y1 - y0)))
  }
  for i in range(calc.floor((rpts.len() - 1) / 3)).map(k => k * 3) {
    draw.line(rpts.at(i), rpts.at(i + 1), stroke: 1.8pt + red)
  }
})
