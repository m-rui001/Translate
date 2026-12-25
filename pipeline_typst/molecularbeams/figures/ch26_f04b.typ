// 图 26.4(b)　H₂O 分子束飞行时间分布（喷嘴直径 D=50 μm 与 D=10 μm）
// 横轴飞行时间（ms），纵轴按通道归一化计数；两条实验曲线含噪声起伏。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 970
#let H = 739
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  // 绘图区：左 118 右 928；上 52 下 588
  let X(t) = 118 + t / 3.0 * 810
  let Y(v) = 588 - v * 536
  draw.rect(P(118, 52), P(928, 588), stroke: 1.6pt + ink, fill: none)
  // x 轴：0, 1.0, 2.0, 3.0
  for (t, lab) in ((0, "0"), (1.0, "1.0"), (2.0, "2.0"), (3.0, "3.0")) {
    draw.line(P(X(t), 588), P(X(t), 568), stroke: 1.2pt + ink)
    draw.content(P(X(t), 625), text(size: 6.6pt)[#lab])
  }
  // y 轴：0, 0.5, 1.0
  for (v, lab) in ((0, "0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.line(P(118, Y(v)), P(138, Y(v)), stroke: 1.2pt + ink)
    draw.content(P(84, Y(v)), text(size: 6.6pt)[#lab])
  }
  draw.content(P(520, 700), text(size: 6.6pt, style: "italic")[Time of Flight /ms])
  draw.line(P(760, 700), P(862, 700), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(66, 330), text(size: 6.1pt, rotate(-90deg, reflow: true)[Counts per ToF-Channel/Max]))
  draw.content(P(105, 665), text(size: 6.1pt)[(b)])
  draw.content(P(760, 120), text(size: 7.7pt)[H₂O])
  draw.content(P(160, 170), text(size: 6.1pt, style: "italic")[D=50 μm])
  draw.content(P(510, 185), text(size: 6.1pt, style: "italic")[D=10 μm])

  // 平滑导引曲线（下降沿宽、上升沿窄）
  let shape(t, rise, fall, peak: 1.0) = {
    let a = calc.max(0, (t - 0.52) / (1.0 - 0.52))
    let b = calc.exp(-(calc.max(0, t - 1.05)) / fall)
    peak * calc.pow(calc.min(1, a), 1.6) * b
  }
  // D=50 μm：窄峰（峰约 0.95，快速下降）
  let c50 = ()
  for k in range(0, 151) {
    let t = k / 50
    let v = calc.min(1.0, shape(t, 0.5, 0.26, peak: 0.97))
    c50.push(P(X(t), Y(v)))
  }
  draw.line(..c50, stroke: 1.4pt + ink)
  // D=10 μm：宽峰（长尾）
  let c10 = ()
  for k in range(0, 151) {
    let t = k / 50
    let v = calc.min(1.0, shape(t + 0.03, 0.55, 0.55, peak: 1.0))
    c10.push(P(X(t), Y(v)))
  }
  draw.line(..c10, stroke: 1.4pt + ink)

  // 实验噪声折线（手选关键点 + 确定性伪随机起伏）
  let noisy(base-fn, amp: 0.03, seed: 7) = {
    let pts = ()
    let s = seed
    for k in range(0, 301) {
      let t = k / 100
      let v = calc.max(0.0, base-fn(t) + amp * calc.sin(k * 2.1 + s) * calc.sin(k * 0.73 + 1.3))
      pts.push(P(X(t), Y(v)))
    }
    pts
  }
  draw.line(..noisy(t => calc.min(1.0, shape(t, 0.5, 0.24, peak: 0.98)), amp: 0.035, seed: 3), stroke: 1.2pt + ink)
  draw.line(..noisy(t => calc.min(1.0, shape(t + 0.03, 0.55, 0.55, peak: 1.0)), amp: 0.030, seed: 11), stroke: 1.2pt + ink)
  // 基线附近的小幅噪声
  draw.line(..noisy(t => 0.015 + 0.01 * calc.exp(-(t) / 0.3), amp: 0.018, seed: 5), stroke: 1.0pt + ink)
})
