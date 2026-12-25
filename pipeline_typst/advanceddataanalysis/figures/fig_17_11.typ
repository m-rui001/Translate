// 图 17.11：Bootstrap 似然比统计量的直方图（3 个成分 vs 4 个成分），红线为观测统计量
#set page(width: 11cm, height: (11 * 462 / 387) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 387
#let H = 462
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// x 0..2800 → px91..350；y 0..90 → py342..60
#let X(v) = 91.0 + v * (259.0 / 2800.0)
#let Y(f) = 342.0 - f * (282.0 / 90.0)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 原图顶部被裁切残留的前一图标题文字
  draw.content(P(193, 8), text(size: 8pt)[自助似然], anchor: "center")
  draw.content(P(193, 22), text(size: 8pt)[比值统计量], anchor: "center")
  // 柱子：0–500 高 90；2500–2750 高 5
  draw.rect(P(X(0), Y(0)), P(X(500), Y(90)), fill: luma(210), stroke: 0.8pt + ink)
  draw.rect(P(X(2500), Y(0)), P(X(2750), Y(5)), fill: luma(210), stroke: 0.8pt + ink)
  // 坐标轴
  draw.line(P(91, 60), P(91, 342), stroke: 0.8pt + ink)
  draw.line(P(91, 342), P(355, 342), stroke: 0.8pt + ink)
  // y 轴刻度
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80])) {
    draw.line(P(91, Y(v)), P(79, Y(v)), stroke: 0.8pt + ink)
    draw.content(P(64, Y(v)), text(size: 8pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  draw.content(P(28, 200), text(size: 9pt, rotate(-90deg, reflow: true)[频率]), anchor: "center")
  // x 轴刻度（每 500 一格，标注 0, 500, 1500, 2500）
  for k in range(0, 7) {
    let v = k * 500
    let px = X(v)
    draw.line(P(px, 342), P(px, 354), stroke: 0.8pt + ink)
  }
  draw.content(P(X(0), 370), text(size: 8pt)[0], anchor: "center")
  draw.content(P(X(500), 370), text(size: 8pt)[500], anchor: "center")
  draw.content(P(X(1500), 370), text(size: 8pt)[1500], anchor: "center")
  draw.content(P(X(2500), 370), text(size: 8pt)[2500], anchor: "center")
  draw.content(P(200, 405), text(size: 9.5pt)[自助似然], anchor: "center")
  draw.content(P(200, 425), text(size: 9.5pt)[比值统计量], anchor: "center")
  // 标题与红色观测值竖线
  draw.content(P(200, 55), text(size: 12pt, weight: "bold")[3 个与 4 个成分], anchor: "center")
  draw.line(P(X(720), Y(0)), P(X(720), Y(92)), stroke: 1.2pt + rgb("#e05a6e"))
})
