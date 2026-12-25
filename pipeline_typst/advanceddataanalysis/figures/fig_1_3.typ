// 图 1.3：散点与三种“拟合”曲线（正弦、均值线、含噪正弦的最小二乘拟合）
#set page(width: 11cm, height: (11 * 378 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 378
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 70.8 + x * 320.4
#let Y(y) = 297.0 - y * 166.0
#let pts = ((0.03,0.44),(0.06,0.43),(0.08,0.50),(0.12,0.80),(0.13,0.89),(0.19,0.95),(0.25,1.27),(0.42,1.72),(0.45,1.38),(0.45,0.90),(0.57,0.91),(0.66,0.49),(0.67,0.08),(0.75,1.13),(0.78,0.00),(0.84,0.47),(0.93,1.13),(0.98,1.39),(0.98,0.59))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(58, 9), P(404, 319), stroke: 0.9pt + ink)
  xaxis(P, 319, ((71, [0.0]), (135, [0.2]), (199, [0.4]), (263, [0.6]), (327, [0.8]), (391, [1.0])), len: 5, size: 7pt)
  yaxis(P, 58, ((297, [0.0]), (214, [0.5]), (131, [1.0]), (48, [1.5])), len: 5, size: 7pt)
  draw.content(P(230, 358), text(size: 9pt)[x], anchor: "center")
  draw.content(P(20, 160), text(size: 9pt, rotate(-90deg, reflow: true)[y]), anchor: "center")
  // 1 + 0.1 sin(100x)（灰色实线）
  let pts2 = ()
  for i in range(0, 241) {
    let x = 0.02 + i * (0.96 / 240)
    pts2.push(P(X(x), Y(1.0 + 0.1 * calc.sin(100 * x))))
  }
  draw.line(..pts2, stroke: 0.7pt + luma(110))
  // 均值线 ȳ（红色虚线，约 0.8）
  draw.line(P(X(0.0), Y(0.80)), P(X(1.0), Y(0.80)), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"))
  // 最小二乘正弦拟合（蓝色点线）
  let pts3 = ()
  for i in range(0, 241) {
    let x = 0.02 + i * (0.96 / 240)
    pts3.push(P(X(x), Y(0.80 + 0.015 * calc.sin(100 * x))))
  }
  draw.line(..pts3, stroke: (paint: rgb("#1f4fd8"), thickness: 0.7pt, dash: "dotted"))
  // 散点
  for (x, y) in pts {
    draw.circle(P(X(x), Y(y)), radius: 2.0pt, fill: white, stroke: 0.5pt + ink)
  }
  // 图例框
  draw.rect(P(268, 9), P(404, 62), fill: white, stroke: 0.7pt + ink)
  draw.line(P(275, 21), P(301, 21), stroke: 0.7pt + luma(110))
  draw.content(P(306, 21), text(size: 6.5pt, fill: ink)[1 + 0.1sin(100x)], anchor: "west")
  draw.line(P(275, 37), P(301, 37), stroke: (paint: red, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(306, 37), text(size: 6.5pt, fill: ink)[ȳ], anchor: "west")
  draw.line(P(275, 53), P(301, 53), stroke: (paint: rgb("#1f4fd8"), thickness: 0.7pt, dash: "dotted"))
  draw.content(P(306, 53), text(size: 6.5pt, fill: ink)[â + b̂sin(100x)], anchor: "west")
})
