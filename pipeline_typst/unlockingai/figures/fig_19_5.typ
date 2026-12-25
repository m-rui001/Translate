// =====================================================================
// 图 19.5  三类分类器在 Accuracy–Energy 平面上的配置散点与 Pareto 前沿
// 原图：fig_19_5.png（1032×526 px）。蓝圆=xgbclassifier、橙圆=gaussiannb、
// 绿三角=logisticregression；黑折线为 Pareto 前沿；标注 A/B 最优点。
// 散点为按原图分布的确定性伪随机近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 526
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#2b6aa3")
#let orange = rgb("#f08a24")
#let green = rgb("#2f7a3a")

#let rnd(i, j) = calc.rem(calc.abs(i * 73 + j * 137 + i * j * 29), 101) / 101.0

#canvas({
  draw.rect(P(0, 0), P(1032, 526), fill: white, stroke: none)
  // 绘图区
  let x0 = 78; let pw = 900; let y0 = 20; let y1 = 490
  draw.rect(P(x0, y0), P(x0 + pw, y1), fill: rgb("#e9eef2"), stroke: 0.7pt + luma(180))
  let X(e) = x0 + (e + 8) / 292 * pw
  let Y(a) = y1 - (a - 74) / 21.5 * (y1 - y0)
  for a in (75, 80, 85, 90, 95) {
    draw.line(P(x0, Y(a)), P(x0 + pw, Y(a)), stroke: 0.6pt + white)
    draw.content(P(x0 - 10, Y(a)), text(size: 11pt)[#a], anchor: "east")
  }
  for e in (0, 50, 100, 150, 200, 250) {
    draw.line(P(X(e), y0), P(X(e), y1), stroke: 0.6pt + white)
    draw.content(P(X(e), y1 + 16), text(size: 11pt)[#e], anchor: "center")
  }
  draw.content(P(x0 + pw / 2, y1 + 40), text(size: 12pt, style: "italic")[Energy \[µJ\]], anchor: "center")
  draw.content(P(26, (y0 + y1) / 2), text(size: 12pt, style: "italic")[#rotate(-90deg)[Accuracy [%]]], anchor: "center")
  // 散点
  for i in range(0, 46) {
    let e = 4 + rnd(i, 1) * 260
    let a = 82 + rnd(i, 2) * 12
    draw.circle(P(X(e), Y(a)), radius: 5 * u, fill: blue, stroke: none)
  }
  for i in range(0, 44) {
    let e = 5 + rnd(i, 5) * 150
    let a = 80.5 + rnd(i, 6) * 9
    draw.circle(P(X(e), Y(a)), radius: 5.5 * u, fill: orange, stroke: none)
  }
  for i in range(0, 46) {
    let e = 8 + rnd(i, 9) * 250
    let a = 82 + rnd(i, 10) * 11.5
    let cx = X(e); let cy = Y(a)
    draw.line(P(cx, cy - 6), P(cx + 6, cy + 5), P(cx - 6, cy + 5), close: true, fill: green, stroke: none)
  }
  // Pareto 前沿
  let front = ((0.5, 75.2), (4.5, 83.4), (8, 88.2), (14, 88.7), (28, 89.3), (55, 92.0), (112, 92.6), (128, 92.9), (180, 93.6), (230, 94.0), (266, 94.6))
  for (i, pt) in front.enumerate() {
    if i > 0 {
      let prev = front.at(i - 1)
      draw.line(P(X(prev.at(0)), Y(prev.at(1))), P(X(pt.at(0)), Y(pt.at(1))), stroke: 1.6pt + black)
    }
    draw.circle(P(X(pt.at(0)), Y(pt.at(1))), radius: 8 * u, fill: blue, stroke: none)
  }
  // A / B 标注与绿色箭头
  draw.content(P(X(225), Y(94.7)), text(size: 11pt, fill: green, weight: "bold")[A (94.6% | 266 µJ)], anchor: "west")
  draw.line(P(X(240), Y(94.5)), P(X(232), Y(93.6)), stroke: 1.6pt + green, mark: (end: ">", fill: green, scale: 0.6))
  draw.content(P(X(52), Y(93.5)), text(size: 11pt, fill: green, weight: "bold")[B (92.0% | 55 µJ)], anchor: "east")
  draw.line(P(X(72), Y(93.3)), P(X(80), Y(92.8)), stroke: 1.6pt + green, mark: (end: ">", fill: green, scale: 0.6))
  // 图例
  draw.rect(P(X(180), Y(80.0)), P(X(270), Y(74.4)), fill: rgb("#ffffffcc"), stroke: 0.6pt + luma(140))
  let ly = Y(79.2)
  draw.circle(P(X(186), ly), radius: 5 * u, fill: blue, stroke: none)
  draw.content(P(X(192), ly), text(size: 10pt)[xgbclassifier], anchor: "west")
  draw.circle(P(X(186), Y(77.6)), radius: 5.5 * u, fill: orange, stroke: none)
  draw.content(P(X(192), Y(77.6)), text(size: 10pt)[gaussiannb], anchor: "west")
  draw.line(P(X(186), Y(76.2) - 6), P(X(186) + 6, Y(76.2) + 5), P(X(186) - 6, Y(76.2) + 5), close: true, fill: green, stroke: none)
  draw.content(P(X(192), Y(76.2)), text(size: 10pt)[logisticregression], anchor: "west")
})
