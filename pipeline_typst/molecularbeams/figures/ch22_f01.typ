// 图 22.1　三种分子束源的前向速度通量分布（effusive / supersonic / buffer-gas）
// 横轴前向速度（m/s），纵轴单位速度通量（10⁸ molecules (srs m/s)⁻¹）。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1485
#let H = 756
#let w-cm = 14
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.5pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let blue = rgb("#4a6fb5")
  let orange = rgb("#e08a10")
  let green = rgb("#6aa81e")
  // 绘图区：左 300 右 1300；上 18 下 628
  let X(v) = 300 + v / 900 * 1000
  let Y(v) = 628 - v / 7.5 * 610
  draw.rect(P(300, 18), P(1300, 628), stroke: 1.4pt + ink, fill: none)
  // x 轴：0..900 每 100，标 0,200,...
  for k in range(0, 10) {
    let len = if calc.rem(k, 2) == 0 { 18 } else { 9 }
    draw.line(P(X(k * 100), 628), P(X(k * 100), 628 - len), stroke: 1.0pt + ink)
    draw.line(P(X(k * 100), 18), P(X(k * 100), 18 + len), stroke: 1.0pt + ink)
    if calc.rem(k, 2) == 0 {
      draw.content(P(X(k * 100), 668), text(size: 7.9pt)[#(k * 100)])
    }
  }
  draw.content(P(800, 726), text(size: 9pt)[前向速度（m/s）])
  // y 轴：0..7
  for k in range(0, 8) {
    draw.line(P(300, Y(k)), P(318, Y(k)), stroke: 1.0pt + ink)
    draw.line(P(1300, Y(k)), P(1282, Y(k)), stroke: 1.0pt + ink)
    draw.content(P(255, Y(k)), text(size: 7.9pt)[#k])
  }
  draw.content(P(120, 330), text(size: 9pt, rotate(-90deg, reflow: true)[单位速度通量]))
  draw.content(P(160, 290), text(size: 7.9pt, rotate(-90deg, reflow: true)[10⁸ 分子 (srs m/s)⁻¹]))

  // 绿色 buffer-gas：高斯峰 7.1 在 v=170，σ=78
  let bg = ()
  for k in range(0, 301) {
    let v = k * 3
    let f = 7.1 * calc.exp(-0.5 * calc.pow((v - 170) / 78, 2))
    bg.push(P(X(v), Y(f)))
  }
  draw.line(..bg, stroke: 2.2pt + green)
  // 橙色 supersonic：高斯峰 4.85 在 v=562，σ=35
  let sp = ()
  for k in range(0, 301) {
    let v = k * 3
    let f = 4.85 * calc.exp(-0.5 * calc.pow((v - 562) / 35, 2))
    sp.push(P(X(v), Y(f)))
  }
  draw.line(..sp, stroke: 2.2pt + orange)
  // 蓝色 effusive：v³ exp(−v²/v0²) 型宽分布，峰值约 0.22
  let ef = ()
  for k in range(0, 301) {
    let v = k * 3
    let x = v / 450
    let f = 0.23 * calc.pow(x, 3) * calc.exp(3 * (1 - x))
    ef.push(P(X(v), Y(f)))
  }
  draw.line(..ef, stroke: 2.2pt + blue)

  // 图例
  let leg(y, c, t) = {
    draw.line(P(1030, y), P(1095, y), stroke: 2.6pt + c)
    draw.content(P(1160, y), text(size: 7.9pt)[#t])
  }
  leg(80, blue, "泻流")
  leg(135, orange, "超声")
  leg(190, green, "缓冲气体")
})
