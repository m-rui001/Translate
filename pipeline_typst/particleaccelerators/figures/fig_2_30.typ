// 图 2.30  光学函数：βx、βy 与色散 D 随 s 的变化（来自 zgoubi.TWISS.out）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.41cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt)
#let W = 256
#let H = 158
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#3b5fc0")
#let red = rgb("#c03a2b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(36, 36), P(224, 132), stroke: (paint: black, thickness: 0.5pt), fill: none)
  draw.content(P(128, 8), anchor: "center", text(5.5pt)[光学函数， 来自 zgoubi.TWISS.out])
  // 左轴 β 0..1.4
  for k in range(8) {
    let y = 132 - k * 12
    draw.line(P(36, y), P(41, y), stroke: 0.4pt)
    draw.content(P(32, y), anchor: "east", text(4pt)[#(k * 0.2)])
  }
  // 右轴 D 0..0.45
  for k in range(6) {
    let y = 132 - k * 19.2
    draw.line(P(224, y), P(219, y), stroke: 0.4pt)
    draw.content(P(228, y), anchor: "west", text(4pt)[#(k * 0.1)])
  }
  // 横轴 0..3.5
  for k in range(8) {
    let x = 36 + k * 26.9
    draw.line(P(x, 132), P(x, 127), stroke: 0.4pt)
    draw.content(P(x, 140), anchor: "center", text(4pt)[#(k * 0.5)])
  }
  draw.content(P(130, 150), anchor: "center", text(5pt)[s [m]])
  // βx：四个周期峰（蓝）
  let bx = ()
  for k in range(141) {
    let s = k / 40
    let ph = s * 1.9
    let v = 0.28 + 0.82 * calc.abs(calc.sin(ph)) * (0.55 + 0.45 * calc.sin(ph * 1.3))
    bx.push(P(36 + s * 53.7, 132 - v * 60))
  }
  draw.line(..bx, stroke: (paint: blue, thickness: 0.6pt))
  // βy：与 βx 反相的峰（蓝/另一颜色）
  let by = ()
  for k in range(141) {
    let s = k / 40
    let ph = s * 1.9
    let v = 1.05 + 0.25 * calc.sin(ph * 2)
    by.push(P(36 + s * 53.7, 132 - v * 60))
  }
  draw.line(..by, stroke: (paint: rgb("#2f8f5f"), thickness: 0.55pt))
  // D：红色缓慢起伏曲线
  let dd = ()
  for k in range(141) {
    let s = k / 40
    let v = 0.22 + 0.06 * calc.sin(s * 1.1) - 0.03 * calc.cos(s * 2.2)
    dd.push(P(36 + s * 53.7, 132 - v * 133))
  }
  draw.line(..dd, stroke: (paint: red, thickness: 0.6pt))
  // 图例
  draw.line(P(56, 20), P(66, 20), stroke: (paint: blue, thickness: 0.6pt))
  draw.content(P(68, 20), anchor: "west", text(4.2pt)[$beta_x$])
  draw.line(P(96, 20), P(106, 20), stroke: (paint: rgb("#2f8f5f"), thickness: 0.6pt))
  draw.content(P(108, 20), anchor: "west", text(4.2pt)[$beta_y$])
  draw.line(P(136, 20), P(146, 20), stroke: (paint: red, thickness: 0.6pt))
  draw.content(P(148, 20), anchor: "west", text(4.2pt)[$D$])
  draw.content(P(12, 84), anchor: "center", text(5pt, rotate(-90deg)[$beta_x, beta_y$ / m]))
})
