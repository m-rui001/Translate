// 图 4.2 发育速率随温度的变化（散点 + 拟合曲线，带网格）
// 原图 903×602 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 602
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 观测点：(温度 °C, 发育速率 /天)
#let pts = (
  (9.0, 0.0045), (13.0, 0.0075), (17.2, 0.0165), (21.0, 0.0275),
  (25.0, 0.0360), (28.0, 0.0320), (30.0, 0.0370), (32.0, 0.0265),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let x0 = 160
  let x1 = 850
  let y0 = 24
  let y1 = 506

  // 网格与刻度
  for v in range(0, 51, step: 10) {
    let y = y1 - (y1 - y0) * v / 50
    draw.line(P(x0, y), P(x1, y), stroke: 0.8pt + rgb("#CCCCCC"))
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 1pt)
    draw.content(P(x0 - 16, y), anchor: "east",
      text(size: 11pt)[#if v == 0 { "0" } else { "0." + str(v) }])
  }
  for v in range(5, 36, step: 5) {
    let x = x0 + (x1 - x0) * (v - 5) / 30
    draw.line(P(x, y0), P(x, y1), stroke: 0.8pt + rgb("#CCCCCC"))
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 1pt)
    draw.content(P(x, y1 + 18), anchor: "north", text(size: 12pt)[#v])
  }
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1pt + rgb("#AAAAAA"))

  // 数据点 → 拟合曲线：过点的平滑曲线（采用多项式型手绘折线平滑）
  let xMap(t) = x0 + (x1 - x0) * (t - 5) / 30
  let yMap(r) = y1 - (y1 - y0) * r
  // 拟合曲线采样：左侧指数上升、峰值约 28.5°C、之后下降（示意）
  let curve = ()
  for k in range(80) {
    let t = 9.0 + 23.5 * k / 79
    let r = if t <= 28.5 {
      0.0365 * calc.exp(-((t - 28.5) * (t - 28.5)) / (2 * 9.0 * 9.0)) * (0.45 + 0.55 * (t - 9) / 19.5)
    } else {
      0.0365 * (1 - ((t - 28.5) / 5.6) * ((t - 28.5) / 5.6) * 0.72)
    }
    curve.push(P(xMap(t), yMap(r)))
  }
  draw.line(..curve, stroke: 3pt + rgb("#111111"))

  // 散点
  for (t, r) in pts {
    draw.circle(P(xMap(t), yMap(r)), radius: 11 * u, fill: rgb("#111111"), stroke: none)
  }

  // 轴标题
  draw.content(P((x0 + x1) / 2, y1 + 64), anchor: "north", text(size: 16pt)[温度（°C）])
  draw.content(P(42, (y0 + y1) / 2), anchor: "center",
    text(size: 7pt)[#rotate(-90deg, reflow: true)[发育速率（1/天）]])
})
