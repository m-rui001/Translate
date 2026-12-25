// =====================================================================
//  图 ch15_fig15 —— 电荷电容对振荡频率与单脉冲能耗的影响
//  横轴 Charge Capacitance [pF]；左纵轴 Oscillation frequency [Hz]（对数刻度，
//  黑/灰曲线随电容增大而下降）；右纵轴 Energy per Spike [fJ]（红色曲线上升）
//  原图：figures/ch15_fig15.png（685×428）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 428, wcm: 13.0)
#let (P, rect, circle, txt, ln, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.pl, kit.u)
#set page(width: 13.0cm, height: 428 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let grayc = rgb("#909090")
#let redc = rgb("#d04040")

#context canvas({
  draw.rect(P(0, 0), P(685, 428), fill: white, stroke: none)

  let x0 = 138
  let x1 = 640
  let y0 = 30
  let y1 = 392
  let X(c) = x0 + c / 35 * (x1 - x0)
  let Yf(f) = y1 - (calc.log(f, base: 10) - calc.log(2.5, base: 10)) / (calc.log(10, base: 10) - calc.log(2.5, base: 10)) * (y1 - y0)
  let Ye(e) = y1 - (e - 1) / 7 * (y1 - y0)

  // 坐标框与轴
  rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#cccccc"), 0.6pt))
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt))
  draw.line(P(x1, y0), P(x1, y1), stroke: st(ink, 0.9pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt))
  // x 轴刻度
  for c in (0, 5, 10, 15, 20, 25, 30) {
    let x = X(c)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: st(ink, 0.7pt))
    txt(x, y1 + 16, [#c], size: 9pt)
  }
  txt((x0 + x1) / 2, y1 + 40, [充电电容 [pF]], size: 11pt)
  // 左 y 轴（log）：2.5, 5, 10 及次刻度
  for (f, lab) in ((2.5, [2.5]), (5, [5]), (10, [10])) {
    let y = Yf(f)
    draw.line(P(x0, y), P(x0 - 5, y), stroke: st(ink, 0.7pt))
    txt(x0 - 8, y, lab, size: 9pt, anchor: "east")
  }
  for f in (3, 4, 6, 7, 8, 9) {
    let y = Yf(f)
    draw.line(P(x0, y), P(x0 - 3, y), stroke: st(ink, 0.6pt))
  }
  txt(x0 - 46, (y0 + y1) / 2, [振荡频率 [Hz]], size: 11pt, angle: 90deg)

  // 右 y 轴（线性 1..8 fJ）
  for e in (1, 2, 3, 4, 5, 6, 7, 8) {
    let y = Ye(e)
    draw.line(P(x1, y), P(x1 + 5, y), stroke: st(ink, 0.7pt))
    txt(x1 + 8, y, [#e], size: 9pt, anchor: "west")
  }
  txt(x1 + 42, (y0 + y1) / 2, [每个脉冲的能量 [fJ]], size: 11pt, angle: 90deg)

  // 灰色方块：Post Simulation（频率，随 C 迅速下降趋于 2.5 Hz）
  let gray-data = ((2, 10), (4, 7.5), (6, 5.5), (8, 4.5), (10, 3.9), (13, 3.4), (16, 3.0), (20, 2.75), (25, 2.58), (32, 2.5))
  let gpts = ()
  for (c, f) in gray-data {
    let x = X(c)
    let y = Yf(f)
    let p0 = if gpts.len() > 0 { gpts.at(gpts.len()-1) } else { (x, y) }
    draw.line(P(p0.at(0), p0.at(1)), P(x, y), stroke: st(grayc, 0.8pt, dash: (4pt, 3pt)))
    gpts.push((x, y))
  }
  for (c, f) in gray-data {
    rect(X(c) - 4, Yf(f) - 4, X(c) + 4, Yf(f) + 4, fill: grayc, stroke: none)
  }
  // 黑色圆点：Measurements
  let black-data = ((2, 3.9), (5, 3.55), (10, 3.2), (15, 2.95), (20, 2.78), (25, 2.62), (32, 2.5))
  let bpts = black-data.map(p => (X(p.at(0)), Yf(p.at(1))))
  pl(bpts, stroke: st(ink, 1.1pt))
  for p in bpts { circle(p.at(0), p.at(1), 4, fill: ink, stroke: none) }

  // 红色圆点：Post Simulation 能量（右轴，随电容线性升高）
  let red-data = ((2, 1.5), (5, 2.4), (10, 3.3), (15, 4.1), (20, 4.9), (25, 5.8), (32, 7.0))
  let rpts = red-data.map(p => (X(p.at(0)), Ye(p.at(1))))
  pl(rpts, stroke: st(redc, 1.0pt))
  for p in rpts { circle(p.at(0), p.at(1), 4, fill: redc, stroke: none) }

  // 图例
  rect(250, 42, 454, 104, fill: white, stroke: st(ink, 0.7pt))
  // 第一行：灰方块 Post Simulation，红圆点 Post Simulation
  draw.line(P(258, 54), P(282, 54), stroke: st(grayc, 0.8pt, dash: (4pt, 3pt)))
  rect(266, 50, 274, 58, fill: grayc, stroke: none)
  txt(288, 54, [仿真后], size: 8pt, anchor: "west")
  circle(356, 54, 4, fill: redc, stroke: none)
  txt(366, 54, [仿真后], size: 8pt, anchor: "west")
  // 第二行：黑圆点 Measurements
  draw.line(P(258, 84), P(282, 84), stroke: st(ink, 1pt))
  circle(266, 84, 4, fill: ink, stroke: none)
  txt(288, 84, [测量值], size: 8pt, anchor: "west")
})