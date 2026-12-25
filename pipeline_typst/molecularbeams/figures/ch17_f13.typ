// 图 17.13　H₂ 势能曲线上的共振激发与动能释放（KER）示意
// 横轴核间距（a₀），纵轴势能（eV）；蓝色虚线为 H₂⁺ 基态，绿色点线示解离阈值。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 957
#let H = 1243
#let w-cm = 9.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#1a1a1a")
  let blue = rgb("#2233aa")
  let red = rgb("#d02020")
  let green = rgb("#11a050")
  // 坐标映射：x(R) 0..9 → 50..770；y(E) 0..30 → 1080..30
  let X(r) = 50 + r / 9 * 720
  let Y(e) = 1080 - e / 30 * 1050
  // 外框
  draw.rect(P(50, 30), P(770, 1080), stroke: 2.0pt + ink, fill: none)
  draw.content(P(490, 22), text(size: 7.2pt)[H₂ 势能（eV）])
  // 坐标刻度：x 0..8
  for r in (0, 2, 4, 6, 8) {
    draw.line(P(X(r), 1080), P(X(r), 1060), stroke: 1.4pt + ink)
    draw.content(P(X(r), 1112), text(size: 6pt)[#r])
  }
  // y 刻度 0,10,20
  for e in (0, 10, 20) {
    draw.line(P(50, Y(e)), P(72, Y(e)), stroke: 1.4pt + ink)
    draw.content(P(28, Y(e)), text(size: 6pt)[#e])
  }
  // 解离极限水平线
  draw.line(P(50, Y(0)), P(770, Y(0)), stroke: 1.0pt + ink)
  // 绿色点线
  let gd = (paint: green, thickness: 1.8pt, dash: "dotted")
  draw.line(P(50, Y(10.2)), P(770, Y(10.2)), stroke: gd)
  draw.line(P(50, Y(20.3)), P(770, Y(20.3)), stroke: gd)
  // 右侧解离极限标注
  draw.content(P(800, Y(20.3) - 20), text(size: 7.2pt)[H(2l)])
  draw.content(P(800, Y(20.3) + 22), text(size: 7.2pt)[+ H(2l)])
  draw.content(P(800, Y(10.2) - 20), text(size: 7.2pt)[H(1s)])
  draw.content(P(800, Y(10.2) + 22), text(size: 7.2pt)[+ H(2l)])
  draw.content(P(800, Y(0) - 20), text(size: 7.2pt)[H(1s)])
  draw.content(P(800, Y(0) + 22), text(size: 7.2pt)[+ H(1s)])

  // 若干激发态势能曲线（Morse 型，渐近值分别为 13.8, 14.4, 15.4, 16.6, 18.4, 21.5 eV）
  let curves = (
    (12.8, 1.9, 0.72, 13.6), (13.4, 2.1, 0.75, 14.2), (14.2, 2.4, 0.80, 15.0),
    (15.2, 2.7, 0.86, 16.3), (16.0, 3.0, 0.90, 18.0), (17.2, 2.0, 1.08, 20.8),
  )
  for (de, re, a, asym) in curves {
    let pts = ()
    for k in range(0, 90) {
      let r = 0.65 + k * 0.07
      let e = if r < 0.8 { 30 } else { asym + de * (calc.exp(-2 * a * (r - re)) - 2 * calc.exp(-a * (r - re))) }
      if e > 0 and e < 31 { pts.push(P(X(r), Y(e))) }
    }
    if pts.len() > 1 { draw.line(..pts, stroke: 1.0pt + ink) }
  }
  // 基态黑色曲线（Morse：De=4.75 eV，Re=1.4，a=1.03）
  let g = ()
  for k in range(0, 100) {
    let r = 0.45 + k * 0.075
    let e = 4.75 * (calc.pow(1 - calc.exp(-1.03 * (r - 1.40)), 2) - 1)
    if e > -4.8 and r < 2.2 { g.push(P(X(r), Y(e))) }
  }
  draw.line(..g, stroke: 1.6pt + ink)
  // 基态在 R>2 的虚线延伸（蓝色粗虚线 H₂⁺ 曲线，渐近 2.65 eV）
  let ion = ()
  for k in range(0, 120) {
    let r = 0.8 + k * 0.065
    let e = 2.65 * (1 - calc.exp(-0.9 * (r - 1.06)))
    let e2 = 2.65 + 4.5 * (calc.exp(-2.1 * (r - 2.0)) - 2 * calc.exp(-1.05 * (r - 2.0))) + 0.5
    let ee = if r < 2.2 { e2 } else { e }
    ion.push(P(X(r), Y(6.5 + ee * 0.0 + 0.0)))
  }
  // H₂⁺ 蓝色粗虚线（两条：一支陡降趋于 13.8 eV，一支平缓趋于 2.65 eV）
  let ion1 = ()
  let ion2 = ()
  for k in range(0, 120) {
    let r = 0.75 + k * 0.065
    let e1 = 13.75 + 9.0 * (calc.exp(-2.0 * (r - 2.0)) - 2 * calc.exp(-1.0 * (r - 2.0)))
    ion1.push(P(X(r), Y(calc.max(11.9, e1))))
    let e2 = 2.65 + 4.6 * (calc.exp(-2.1 * (r - 2.0)) - 2 * calc.exp(-1.05 * (r - 2.0)))
    ion2.push(P(X(r), Y(calc.max(0.0, e2))))
  }
  draw.line(..ion1, stroke: (paint: blue, thickness: 3.4pt, dash: "dashed"))
  draw.line(..ion2, stroke: (paint: blue, thickness: 3.4pt, dash: "dashed"))
  draw.content(P(680, Y(14.0)), text(size: 8.4pt, fill: blue)[H₂⁺])
  // 红色水平能级组（共振激发态）与灰色水平线
  for k in range(0, 5) {
    let y = Y(9.1 - k * 0.44)
    draw.line(P(X(1.35), y), P(X(2.35), y), stroke: 2.2pt + red)
  }
  draw.line(P(X(1.05), Y(3.95)), P(X(2.6), Y(3.95)), stroke: 1.4pt + rgb("#555555"))
  // 绿色波浪竖直箭头（向下跃迁）
  let wy(x, y0, y1) = {
    let pts = ()
    for k in range(0, 17) {
      let f = k / 16
      let yy = y0 + (y1 - y0) * f
      let xx = x + 0.12 * calc.sin(k * 1.9)
      pts.push(P(X(xx), Y(yy)))
    }
    draw.line(..pts, stroke: 2.6pt + green)
  }
  wy(1.55, 8.7, 5.5)
  draw.line(P(X(1.55), Y(5.6)), P(X(1.55), Y(3.95)), stroke: 3.0pt + green, mark: (end: "stealth", fill: green, scale: 0.9))
  // 绿色光子能量箭头与 hω 标签
  draw.line(P(X(1.75), Y(6.2)), P(X(3.6), Y(7.0)), stroke: 2.2pt + green, mark: (end: "stealth", fill: green, scale: 0.8))
  draw.line(P(X(1.75), Y(6.35)), P(X(3.55), Y(6.55)), stroke: 2.2pt + green, mark: (end: "stealth", fill: green, scale: 0.8))
  draw.content(P(X(4.15), Y(6.9)), text(size: 9.6pt, fill: green)[[ℏω]])
  // 红色 KER 双向箭头
  draw.line(P(X(0.85), Y(0.55)), P(X(0.85), Y(3.65)), stroke: 2.6pt + red, mark: (start: "stealth", end: "stealth", fill: red, scale: 0.7))
  draw.content(P(X(0.55), Y(3.0)), text(size: 7.2pt, fill: red)[KER])
  // 蓝色末端箭头
  draw.line(P(650, Y(1.2)), P(770, Y(1.2)), stroke: 5pt + blue, mark: (end: "stealth", fill: blue, scale: 1.2))
})
