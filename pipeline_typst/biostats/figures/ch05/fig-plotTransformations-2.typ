// CD3all 分布直方图与变换后曲线（log 尺度）（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
#let X(v) = 78 + v * 110
#let Y(v) = 400 - v * 340 / 360
#context canvas({
  bg(u, 640, 480)
  gpanel(u, 64, 18, 628, 420, gx: (X(0), X(1), X(2), X(3), X(4), X(5)), gy: (Y(0), Y(100), Y(200), Y(300)))
  gaxis(u, 64, 18, 628, 420,
    xticks: ((X(0), "0"), (X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5")),
    yticks: ((Y(0), "0"), (Y(100), "100"), (Y(200), "200"), (Y(300), "300")),
    xlab: "CD3all", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 40, ylab-off: 48, tick: 14pt, lab: 17pt)
  // 灰色直方图（宽箱，重叠双峰）
  let nb = 35
  for i in range(nb) {
    let xv = (i + 0.5) / nb * 5
    let h = 120 * calc.exp(-((xv - 1.2) * (xv - 1.2)) / 0.25) + 300 * calc.exp(-((xv - 2.2) * (xv - 2.2)) / 0.12) + 60 * calc.exp(-((xv - 3.4) * (xv - 3.4)) / 0.2)
    let x0 = 78 + 550 * i / nb + 0.4; let x1 = 78 + 550 * (i + 1) / nb - 0.4
    draw.rect(P(u, x0, 400), P(u, x1, Y(h)), fill: rgb("#8C8C8C"), stroke: none)
  }
  // 红色与蓝色核密度曲线
  let p1 = (); for k in range(0, 121) { let x = k / 120 * 5; p1.push((X(x), Y(330 * calc.exp(-((x - 2.1) * (x - 2.1)) / 0.11) + 90 * calc.exp(-((x - 1.1) * (x - 1.1)) / 0.2)))) }
  pl(u, p1, stroke: 1.8pt + rgb("#E41A1C"))
  let p2 = (); for k in range(0, 121) { let x = k / 120 * 5; p2.push((X(x), Y(300 * calc.exp(-((x - 2.35) * (x - 2.35)) / 0.06)))) }
  pl(u, p2, stroke: 1.8pt + rgb("#377EB8"))
})
