// 图 25.5　He 从水面反射的概率随垂直波矢 k_perp 的变化（双对数坐标）
// 多条彩色曲线为不同表面温度/模型结果；黑虚线为 1/k² 参考，绿点划线为另一模型。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 987
#let H = 667
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  // 绘图区：左 145 右 950；上 42 下 515
  let X(k) = 145 + k / 0.30 * 805
  let Y(p) = 515 + (calc.log(p, base: 10) + 3) / 3 * 473 // log10 0.001..1
  // 注意：Y 向上为概率增大，故用 515 - ...
  let YY(p) = 515 - (calc.log(p, base: 10) + 3) / 3 * 473
  draw.rect(P(145, 42), P(950, 515), stroke: 1.5pt + ink, fill: none)
  // x 轴：0.00..0.30，标 0.00,0.05,...,0.30
  for k in range(0, 7) {
    let v = k * 0.05
    draw.line(P(X(v), 515), P(X(v), 492), stroke: 1.1pt + ink)
    draw.line(P(X(v), 42), P(X(v), 65), stroke: 1.1pt + ink)
    draw.content(P(X(v), 555), text(size: 6.8pt)[#(calc.round(v, digits: 2))])
  }
  draw.content(P(548, 632), text(size: 8pt)[Perpendicular wave vector $k_"perp"$ [nm⁻¹]])
  // y 轴：10⁻³..10⁰
  for e in range(-3, 1) {
    let y = YY(calc.pow(10, e))
    draw.line(P(145, y), P(168, y), stroke: 1.1pt + ink)
    draw.line(P(950, y), P(927, y), stroke: 1.1pt + ink)
    draw.content(P(88, y), text(size: 7.2pt)[10^#e])
  }
  draw.content(P(45, 280), text(size: 8pt, rotate(-90deg, reflow: true)[反射概率]))

  // 黑色虚线参考线：log10 p = -0.72 - 3.55*log10?? 在双对数图上斜率约 -2
  let ref = ()
  for k in range(0, 61) {
    let x = 0.002 + k * 0.005
    let p = 0.30 * calc.pow(x / 0.01, -1.95)
    if p < 1.3 and p > 1e-3 { ref.push(P(X(x), YY(p))) }
  }
  draw.line(..ref, stroke: (paint: ink, thickness: 2.0pt, dash: "dashed"))

  // 绿点划线（上方缓慢下降的模型曲线）
  let gr = ()
  for k in range(0, 151) {
    let x = k * 0.002
    let p = calc.exp(-calc.pow(x / 0.30, 2.1) * 3.4 + 0.04 * x)
    gr.push(P(X(x), YY(calc.min(1.0, p))))
  }
  draw.line(..gr, stroke: (paint: rgb("#1b7a2a"), thickness: 2.4pt, dash: (6pt, 4pt)))

  // 一组彩色曲线：从 (0.005, 0.5) 沿幂律下降到 (0.30, 0.004)
  let cols = (rgb("#8c2d8c"), rgb("#c0392b"), rgb("#1f6fb5"), rgb("#2e8b57"), rgb("#d08a1e"), rgb("#7a3fa0"), rgb("#222222"), rgb("#3b6fb5"))
  for i in range(0, 8) {
    let pts = ()
    let off = (i - 3.5) * 0.02
    let slope = 1.12 + (i - 3.5) * 0.025
    for k in range(0, 120) {
      let x = 0.004 + k * 0.0025
      let p = 0.62 * calc.pow(x / 0.01, -1.13) * calc.exp(off * 1.4 - 1.2 * x) * (1 + 0.06 * slope * calc.sin(k * 0.5 + i))
      if p < 0.72 and p > 0.002 { pts.push(P(X(x), YY(p))) }
    }
    if pts.len() > 2 {
      draw.line(..pts, stroke: 1.1pt + cols.at(i))
    }
  }
  // 蓝色曲线的折角段（k≈0.015..0.025 处的小肩）
  draw.line(P(X(0.018), YY(0.30)), P(X(0.024), YY(0.28)), P(X(0.030), YY(0.21)), P(X(0.037), YY(0.15)), P(X(0.043), YY(0.125)), stroke: 1.2pt + rgb("#3b6fb5"))

  // 箭头与 He 标签
  draw.line(P(X(0.119), YY(0.115)), P(X(0.119), YY(0.038)), stroke: 1.8pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(X(0.206), YY(0.045)), text(size: 13.6pt, weight: "bold", fill: rgb("#3636a8"))[He])
})
