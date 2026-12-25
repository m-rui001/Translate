// 图 11.1：两类观测点（蓝色加号 / 红色减号）及两组平行等值线（左 -0.56..-0.40，右 -0.9..-0.1）
#set page(width: 12cm, height: (12 * 338 / 822) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 822
#let H = 338
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 左面板（x1 横轴，x2 纵轴，均 -1..1）
#let XL(x) = 243.0 + x * 137.5
#let YL(y) = 131.0 - y * 109.8
// 右面板
#let XR(x) = 663.5 + x * 137.5
#let YR(y) = 131.0 - y * 109.8
// 蓝色加号点（两类散点由原图彩色像素定位）
#let pluspts = ((-0.95,0.97),(-0.57,0.94),(-0.48,0.93),(-0.15,0.9),(0.96,0.87),(-0.32,0.79),(-0.6,0.5),(0.01,0.49),(0.94,0.49),(0.85,0.43),(-0.13,0.33),(0.46,0.29),(0.82,0.18),(-0.59,0.11),(-0.49,-0.02),(0.65,-0.02),(0.19,-0.05),(0.11,-0.17),(-0.98,-0.23),(-0.97,-0.35),(-0.55,-0.43),(-0.76,-0.63),(0.05,-0.63),(-1.0,-0.78),(0.81,-0.84),(-0.93,-0.9),(-0.08,-0.96))
#let minuspts = ((0.24,0.8),(-0.59,0.77),(-0.63,0.71),(-0.6,0.59),(0.18,0.59),(-0.22,0.56),(0.32,0.54),(0.21,0.4),(0.86,0.3),(0.28,0.18),(0.49,0.18),(-0.24,0.16),(-0.96,0.04),(-0.18,-0.02),(-0.71,-0.12),(-0.65,-0.17),(0.32,-0.22),(-0.38,-0.41),(0.42,-0.48),(0.08,-0.54),(-0.66,-0.63))
// 绘制一个面板：散点 + 平行等值线（斜率≈1.55）+ 线标
#let panel(X, Y, xp, lines, labels) = {
  for (k, b) in lines.enumerate() {
    // 直线 y = 1.55x + b，截取在 [-1,1] 方形内
    let x1 = -1.0
    let x2 = 1.0
    let y1 = 1.55 * x1 + b
    let y2 = 1.55 * x2 + b
    if y1 < -1 { x1 = (-1 - b) / 1.55; y1 = -1.0 }
    if y2 > 1 { x2 = (1 - b) / 1.55; y2 = 1.0 }
    if y1 <= 1 and y2 >= -1 and x1 >= -1 and x2 <= 1 {
      draw.line(P(X(x1), Y(y1)), P(X(x2), Y(y2)), stroke: 0.6pt + luma(160))
      // 标签沿直线放置
      let lx = (x1 + x2) / 2
      let ly = 1.55 * lx + b
      let t = calc.max(0.1, calc.min(0.9, (lx + 1) / 2 + 0.08))
      let lx2 = -1 + 2 * t
      let ly2 = 1.55 * lx2 + b
      if ly2 > -0.95 and ly2 < 0.95 {
        draw.content(P(X(lx2), Y(ly2)), text(size: 5pt, fill: luma(100), rotate(-31deg, reflow: true, labels.at(k))), anchor: "center")
      }
    }
  }
  for (x, y) in pluspts { draw.content(P(X(x), Y(y)), text(size: 8pt, fill: rgb("#1f4fd8"), [+]), anchor: "center") }
  for (x, y) in minuspts { draw.content(P(X(x), Y(y)), text(size: 8pt, fill: rgb("#d62728"), [−]), anchor: "center") }
  xaxis(P, 250, ((105, [-1.0]), (174, [-0.5]), (243, [0.0]), (311.5, [0.5]), (380, [1.0])))
  yaxis(P, xp, ((21, [1.0]), (76, [0.5]), (131, [0.0]), (185.5, [-0.5]), (240.5, [-1.0])))
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 左面板外框
  draw.rect(P(94, 12), P(391, 250), stroke: 0.9pt + ink)
  panel(XL, YL, 94, (-1.30, -0.94, -0.58, -0.22, 0.14, 0.50, 0.86, 1.22, 1.58), ("-0.56", "-0.54", "-0.52", "-0.50", "-0.48", "-0.46", "-0.44", "-0.42", "-0.40"))
  draw.content(P(243, 305), text(size: 8pt)[x₁], anchor: "center")
  draw.content(P(38, 131), text(size: 8pt, rotate(-90deg, reflow: true)[x₂]), anchor: "center")
  // 右面板外框
  draw.rect(P(515, 12), P(812, 250), stroke: 0.9pt + ink)
  panel(XR, YR, 515, (-1.30, -0.94, -0.58, -0.22, 0.14, 0.50, 0.86, 1.22, 1.58), ("-0.9", "-0.8", "-0.7", "-0.6", "-0.5", "-0.4", "-0.3", "-0.2", "-0.1"))
  draw.content(P(663, 305), text(size: 8pt)[x₁], anchor: "center")
  draw.content(P(458, 131), text(size: 8pt, rotate(-90deg, reflow: true)[x₂]), anchor: "center")
})
