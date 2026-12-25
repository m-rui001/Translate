// 图 17.12　H₂ 势能曲线与光解离示意（Q 约 25 eV、KER 动能释放）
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
  draw.line(P(650, Y(1.2)), P(770, Y(1.2)), stroke: 5pt + blue, mark: (end: "stealth", fill: blue, scale: 1.2))

  // 红色竖直双向箭头（Q 跃迁）与 KER
  let arrow(x, y0, y1) = draw.line(P(x, Y(y0)), P(x, Y(y1)), stroke: 2.4pt + red, mark: (start: "stealth", end: "stealth", fill: red, scale: 0.6))
  arrow(X(1.75), 6.3, 13.45); arrow(X(2.05), 4.6, 13.45); arrow(X(2.42), 3.0, 13.45)
  draw.content(P(X(3.38), Y(4.6)), text(size: 6.8pt, fill: red)[Q (−25 eV)])
  // 右侧 KER 双向箭头与三条虚线
  arrow(X(6.12), 0.55, 4.35); arrow(X(6.75), 0.55, 2.72); arrow(X(7.35), 0.55, 1.55)
  for (e, x1, x2) in ((4.35, 130, 580), (2.72, 150, 630), (1.55, 170, 690)) {
    draw.line(P(x1, Y(e)), P(x2, Y(e)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  }
  draw.content(P(700, Y(2.5)), text(size: 7.2pt, fill: red)[KER])
})
