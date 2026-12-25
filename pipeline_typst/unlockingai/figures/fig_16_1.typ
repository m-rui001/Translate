// =====================================================================
// 图 16.1  直流牵引供电的电压—功率特性：限流/再生限制、线路消耗与制动
// 原图：fig_16_1.png（1087×540 px）。横轴 Voltage [V] 0–1500，
// 纵轴 Power [kW] -2000–2000；多条彩色折线与曲线按原图语义重绘近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1087
#let H = 540
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(1087, 540), fill: white, stroke: none)
  let x0 = 340; let pw = 670
  let Y(v) = 300 - v / 2000 * 240
  let X(v) = x0 + v / 1500 * pw
  // 网格
  for v in (-2000, -1000, 0, 1000, 2000) {
    draw.line(P(x0, Y(v)), P(x0 + pw, Y(v)), stroke: 0.5pt + luma(210))
    draw.content(P(x0 - 10, Y(v)), text(size: 5.5pt)[#v], anchor: "east")
  }
  for v in (0, 500, 1000, 1500) {
    draw.line(P(X(v), Y(-2000)), P(X(v), Y(2000)), stroke: 0.5pt + luma(210))
    draw.content(P(X(v), 520), text(size: 5.5pt)[#v], anchor: "center")
  }
  // 坐标轴
  draw.line(P(x0, Y(-2000)), P(x0, Y(2000)), stroke: 1pt + black)
  draw.line(P(x0, Y(0)), P(x0 + pw, Y(0)), stroke: 1pt + black)
  // 黄色梯形：max. Current（低速区限流）
  let yellow = rgb("#e8c81a")
  draw.line(P(X(0), Y(0)), P(X(250), Y(2000)), P(X(650), Y(2000)), P(X(900), Y(0)), close: true, stroke: 1.4pt + yellow)
  // 蓝色梯形：max. Regen（向下）
  let bluec = rgb("#3a6fd8")
  draw.line(P(X(300), Y(0)), P(X(650), Y(-2000)), P(X(1050), Y(-2000)), P(X(1500), Y(0)), close: true, stroke: 1.4pt + bluec)
  // 紫色恒功率曲线（约 560 kW）
  let purple = rgb("#7a3a9a")
  let pp = ()
  for i in range(0, 61) {
    let v = 300 + i * 20
    pp.push(P(X(v), Y(calc.min(2000, 560000 / v))))
  }
  draw.line(..pp, stroke: 1.6pt + purple)
  // 黑色线路消耗曲线
  draw.line(P(X(0), Y(0)), P(X(150), Y(-120)), P(X(400), Y(-420)), P(X(1500), Y(-1600)), stroke: 2pt + black)
  // 棕色制动加速度线
  let brown = rgb("#8a5a2a")
  draw.line(P(X(900), Y(-2000)), P(X(1250), Y(-300)), P(X(1500), Y(0)), stroke: 1.6pt + brown)
  // 绿色恒功率制动曲线
  let green = rgb("#3a9a4a")
  draw.line(P(X(1080), Y(-2000)), P(X(1300), Y(-900)), P(X(1500), Y(-500)), stroke: 1.6pt + green)
  // 左侧旋转文字标注（各曲线名称，小字号）
  let labs = (
    (yellow, [最大电流], 40), (purple, [恒功率], 104),
    (black, [线路消耗], 150), (bluec, [最大回馈], 210),
    (brown, [制动加速度], 262), (green, [制动恒功率], 314),
  )
  for l in labs {
    draw.content(P(l.at(2), 180), text(size: 5.5pt, fill: l.at(0))[#rotate(-90deg, reflow: true, l.at(1))], anchor: "center")
  }
  // 关键拐点竖直虚线
  for v in (0, 360, 900, 1500) {
    draw.line(P(X(v), Y(-2000)), P(X(v), Y(2000)), stroke: (paint: luma(170), thickness: 0.5pt, dash: "dashed"))
  }
  draw.content(P(x0 + pw / 2, 508), text(size: 8pt)[Voltage [V]], anchor: "center")
  draw.content(P(30, 290), text(size: 10pt)[#rotate(-90deg)[Power \[kW\]]], anchor: "center")
})
