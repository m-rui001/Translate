// 图 4.3 种群指数增长 (a) 与逻辑斯谛增长 (b) 曲线
// 原图 1193×1537 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1193
#let PH = 1537
#let W = 12.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 5.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ===================== 面板 (a) 指数增长 =====================
  let x0 = 205
  let x1 = 1135
  let y0 = 22
  let y1 = 650

  // 坐标轴与刻度
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.4pt + rgb("#222222"))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.4pt + rgb("#222222"))
  for v in range(0, 20001, step: 5000) {
    let y = y1 - (y1 - y0) * v / 20000
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 1pt)
    draw.content(P(x0 - 16, y), anchor: "east", text(size: 8.4pt)[#v])
  }
  for v in range(0, 17, step: 2) {
    let x = x0 + (x1 - x0) * v / 16
    draw.line(P(x, y1), P(x, y1 + 8), stroke: 1pt)
    draw.content(P(x, y1 + 18), anchor: "north", text(size: 8.4pt)[#v])
  }
  draw.content(P(188, 48), anchor: "west", text(size: 12.0pt)[a)])
  // 指数曲线：t 从 1 到 10，N = 20000 * exp(-12*(10-t)) 近似原图（在 t=10 达到 20000）
  let cA = ()
  for k in range(80) {
    let t = 1 + 9 * k / 79
    let n = 20000 * calc.exp(-13.5 * (10 - t) / 9) * 1.0
    // 归一使 t=10 时等于 20000
    n = 20000 * calc.exp(-13.5 * (10 - t) / 9)
    cA.push(P(x0 + (x1 - x0) * t / 16, y1 - (y1 - y0) * calc.min(n, 20000) / 20000))
  }
  // 采用分段指数：起点 t=1 接近 0
  let cA2 = ()
  for k in range(90) {
    let t = 1 + 9.1 * k / 89
    let n = 20000 * calc.exp(-15.5 * (10.1 - t))
    cA2.push(P(x0 + (x1 - x0) * t / 16, y1 - (y1 - y0) * n / 20000))
  }
  draw.line(..cA2, stroke: 4pt + rgb("#111111"))

  // 公式 dN/dt = rN
  draw.content(P(520, 455), anchor: "center",
    text(size: 14.4pt)[$ (dif N)/(dif t) = r N $])

  // 轴标题
  draw.content(P(605, 782), anchor: "north", text(size: 12.6pt)[时间])
  draw.content(P(40, (y0 + y1) / 2), anchor: "center",
    text(size: 13.2pt)[#rotate(-90deg, reflow: true)[种群增长率]])

  // ===================== 面板 (b) 逻辑斯谛增长 =====================
  let by0 = 812
  let by1 = 1418
  draw.line(P(x0, by0), P(x0, by1), stroke: 1.4pt + rgb("#222222"))
  draw.line(P(x0, by1), P(x1, by1), stroke: 1.4pt + rgb("#222222"))
  // 左轴 0–5000
  for v in range(0, 5001, step: 1000) {
    let y = by1 - (by1 - by0) * v / 5000
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 1pt)
    draw.content(P(x0 - 16, y), anchor: "east", text(size: 8.4pt)[#v])
  }
  // 右轴 0–1600（每 200）
  draw.line(P(x1, by0), P(x1, by1), stroke: 1.4pt + rgb("#222222"))
  for v in range(0, 1601, step: 200) {
    let y = by1 - (by1 - by0) * v / 1600
    draw.line(P(x1, y), P(x1 + 8, y), stroke: 1pt)
    draw.content(P(x1 + 16, y), anchor: "west", text(size: 8.4pt)[#v])
  }
  // x 轴 0–16
  for v in range(0, 17, step: 2) {
    let x = x0 + (x1 - x0) * v / 16
    draw.line(P(x, by1), P(x, by1 + 8), stroke: 1pt)
    draw.content(P(x, by1 + 18), anchor: "north", text(size: 8.4pt)[#v])
  }
  draw.content(P(188, 838), anchor: "west", text(size: 12.0pt)[b)])

  // 环境容纳量 K=4000 虚线
  let yK = by1 - (by1 - by0) * 4000 / 5000
  draw.line(P(x0, yK), P(x1, yK),
    stroke: (paint: rgb("#222222"), thickness: 2.2pt, dash: "dotted"))

  // 逻辑斯谛数量增长曲线（实线）：N(t) = K/(1 + ((K-N0)/N0) e^{-r t})
  let cLog = ()
  for k in range(120) {
    let t = 0.8 + 16 * k / 119
    let n = 4000 / (1 + 399 * calc.exp(-0.65 * t))
    cLog.push(P(x0 + (x1 - x0) * t / 16, by1 - (by1 - by0) * n / 5000))
  }
  draw.line(..cLog, stroke: 4pt + rgb("#111111"))

  // 增长率曲线（点划线）：dN/dt 峰值约 800/1600*? 右轴
  let cRate = ()
  for k in range(120) {
    let t = 0.8 + 16 * k / 119
    let n = 4000 / (1 + 399 * calc.exp(-0.65 * t))
    let rate = 0.65 * n * (1 - n / 4000) * 1.27  // 缩放到右轴峰值约 830
    cRate.push(P(x0 + (x1 - x0) * t / 16, by1 - (by1 - by0) * rate / 1600))
  }
  draw.line(..cRate,
    stroke: (paint: rgb("#111111"), thickness: 2.6pt, dash: "dash-dotted"))

  // 最大增长率标注 + 箭头
  draw.content(P(410, 1010), anchor: "center", text(size: 10.8pt, align(center)[最大人口 \ 增长率]))
  draw.line(P(510, 1060), P(520, 1090), stroke: 2.6pt + rgb("#111111"),
    mark: (end: "stealth", fill: rgb("#111111"), scale: 0.9))

  // 左下方增长率公式
  draw.content(P(300, 1285), anchor: "center",
    text(size: 12.0pt)[$ (dif N)/(dif t) = r N ((K - N))/K $])
  // 右上方逻辑斯谛公式
  draw.content(P(905, 1040), anchor: "center",
    text(size: 13.2pt)[$ N_t = K / (1 + ((K - N_0)/N_0) e^(-r t)) $])

  // 图例
  let lx = 730
  let ly = 855
  draw.line(P(lx, ly), P(lx + 110, ly), stroke: 3pt + rgb("#111111"))
  draw.content(P(lx + 220, ly), anchor: "center", text(size: 10.2pt)[数量增长])
  draw.line(P(lx, ly + 55), P(lx + 110, ly + 55),
    stroke: (paint: rgb("#111111"), thickness: 2.4pt, dash: "dotted"))
  draw.content(P(lx + 220, ly + 55), anchor: "center", text(size: 7.8pt)[环境容纳量（K）])
  draw.line(P(lx, ly + 110), P(lx + 110, ly + 110),
    stroke: (paint: rgb("#111111"), thickness: 2.4pt, dash: "dash-dotted"))
  draw.content(P(lx + 220, ly + 110), anchor: "center", text(size: 10.2pt)[增长率])

  // 轴标题
  draw.content(P(605, 1500), anchor: "north", text(size: 12.6pt)[时间])
  draw.content(P(40, (by0 + by1) / 2), anchor: "center",
    text(size: 13.2pt)[#rotate(-90deg, reflow: true)[种群数量]])
  draw.content(P(1160, (by0 + by1) / 2), anchor: "center",
    text(size: 13.2pt)[#rotate(-90deg, reflow: true)[种群增长率]])
})
