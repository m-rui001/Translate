// 图 15.6：两类字母（红色 a / 蓝色 m）在 PC1–PC2 平面的文字散点
#set page(width: 11cm, height: (11 * 744 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 744
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 坐标映射：x -0.45..0.26，y -0.36..0.22
#let X(x) = 107.0 + (x + 0.45) * (692.0 / 0.71)
#let Y(y) = 678.0 - (y + 0.36) * (662.0 / 0.58)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 16), P(799, 678), stroke: 0.9pt + ink)
  xaxis(P, 678, ((136, [-0.4]), (331, [-0.3]), (526, [-0.2]), (722, [-0.1]), (789, [0.0])))
  yaxis(P, 107, ((50, [0.2]), (178, [0.1]), (306, [0.0]), (434, [-0.1]), (562, [-0.2]), (690, [-0.3])))
  draw.content(P(453, 720), text(size: 9pt)[PC1], anchor: "center")
  draw.content(P(32, 350), text(size: 9pt, rotate(-90deg, reflow: true)[PC2]), anchor: "center")
  // 红色 a 群（左上偏中）
  for i in range(0, 82) {
    let u1 = (rnd(i + 1) + rnd(i + 3) + rnd(i + 5) - 1.5) / 1.5
    let v1 = (rnd(i + 11) + rnd(i + 13) + rnd(i + 15) - 1.5) / 1.5
    let x = -0.05 + 0.17 * u1
    let y = 0.09 + 0.075 * v1
    if x < -0.42 { x = -0.42 + rnd(i + 21) * 0.05 }
    draw.content(P(X(x), Y(y)), text(size: 9pt, fill: red, [a]), anchor: "center")
  }
  // 蓝色 m 群（右下）
  for i in range(0, 78) {
    let u1 = (rnd(i + 101) + rnd(i + 103) + rnd(i + 105) - 1.5) / 1.5
    let v1 = (rnd(i + 111) + rnd(i + 113) + rnd(i + 115) - 1.5) / 1.5
    let x = 0.09 + 0.135 * u1
    let y = -0.08 + 0.11 * v1
    if x < -0.16 { x = -0.16 + rnd(i + 121) * 0.04 }
    draw.content(P(X(x), Y(y)), text(size: 9pt, fill: blue, [m]), anchor: "center")
  }
  // 少数离散点
  for (x, y, ch, col) in ((-0.40,-0.06,[a],red),(-0.30,-0.06,[a],red),(-0.26,-0.34,[m],blue),(-0.27,-0.30,[m],blue),(-0.25,-0.28,[m],blue),(-0.28,-0.31,[m],blue),(-0.13,-0.27,[m],blue),(-0.13,-0.25,[m],blue),(-0.11,-0.25,[m],blue)) {
    draw.content(P(X(x), Y(y)), text(size: 9pt, fill: col, ch), anchor: "center")
  }
})
