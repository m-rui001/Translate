// 图 10.12：散点与一条非参数回归曲线（黑色实线）、另一拟合（灰色虚线）及置信带
#set page(width: 12cm, height: (12 * 736 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 736
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 160.0 + (x - 0.5) * 247.4
#let Y(y) = 610.0 - y * 65.5
// 从原图量取的观测点 (x, y)
#let pts = ((0.42,8.95),(0.46,8.88),(0.52,8.95),(0.68,9.02),(0.73,8.78),(0.75,8.72),(0.95,8.06),(0.97,7.95),(1.0,7.9),(1.28,7.56),(1.32,7.48),(1.34,7.6),(1.62,6.65),(1.64,6.58),(1.67,6.4),(1.73,6.25),(1.86,5.98),(1.88,5.45),(1.9,5.4),(2.18,4.3),(2.21,4.25),(2.29,3.76),(2.32,3.78),(2.35,3.55),(2.37,3.45),(2.62,2.3),(2.67,2.3),(2.72,1.8),(2.76,1.72),(2.92,0.78),(2.94,0.78),(2.98,0.06))
// 主曲线控制点
#let main = ((0.3,8.85),(0.5,8.92),(0.8,8.58),(1.0,8.2),(1.2,7.72),(1.4,7.12),(1.6,6.5),(1.8,5.82),(2.0,5.08),(2.15,4.42),(2.3,3.82),(2.5,3.02),(2.62,2.48),(2.72,1.98),(2.86,1.24),(2.95,0.62),(3.0,0.5))
#let smooth(curve, n: 12) = {
  let out = ()
  for i in range(0, curve.len() - 1) {
    let a = curve.at(i)
    let b = curve.at(i + 1)
    for j in range(0, n) {
      let t = j / n
      let tt = (1 - calc.cos(calc.pi * t)) / 2
      out.push((a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * tt))
    }
  }
  out.push(curve.at(-1))
  out
}
#let mainsm = smooth(main)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 9), P(800, 630), stroke: 1pt + ink)
  xaxis(P, 630, ((160, [0.5]), (283.5, [1.0]), (407, [1.5]), (531, [2.0]), (655, [2.5]), (778.5, [3.0])))
  yaxis(P, 107, ((86, [8]), (217, [6]), (348, [4]), (479, [2]), (610, [0])))
  draw.content(P(453, 700), text(size: 8pt)[x], anchor: "center")
  draw.content(P(38, 320), text(size: 8pt, rotate(-90deg, reflow: true)[y]), anchor: "center")
  // 置信带（灰色半透明）
  let up = mainsm.map(p => P(X(p.at(0)), Y(p.at(1) + 0.10)))
  let dn = mainsm.rev().map(p => P(X(p.at(0)), Y(p.at(1) - 0.10)))
  draw.line(..up, ..dn, close: true, fill: luma(210), stroke: none)
  // 灰色虚线拟合（在主曲线附近小幅摆动）
  let dsh = mainsm.map(p => P(X(p.at(0)), Y(p.at(1) - 0.16 + 0.10 * calc.sin(p.at(0) * 3.1))))
  draw.line(..dsh, stroke: (paint: gray, thickness: 0.8pt, dash: "dashed"))
  // 主曲线（黑实线）
  let mp = mainsm.map(p => P(X(p.at(0)), Y(p.at(1))))
  draw.line(..mp, stroke: 1pt + ink)
  // 观测点（空心圆）
  for (x, y) in pts {
    draw.circle(P(X(x), Y(y)), radius: 1.8pt, fill: white, stroke: 0.45pt + ink)
  }
  // 边缘 rug 刻度（灰色短竖线/横线）
  let rx = (0.42,0.46,0.52,0.68,0.73,0.75,0.95,0.97,1.0,1.28,1.32,1.34,1.62,1.64,1.67,1.73,1.86,1.88,1.9,2.18,2.21,2.29,2.32,2.35,2.37,2.62,2.67,2.72,2.76,2.92,2.94,2.98)
  for x in rx { draw.line(P(X(x), 9), P(X(x), 24), stroke: 0.5pt + luma(180)) }
  let ry = (0.06,0.25,0.45,0.8,1.0,1.4,1.8,2.3,2.8,3.2,3.6,4.0,4.3,4.8,5.2,5.6,5.8,6.6,7.2,7.4,7.8,8.1,8.4,8.6,8.9)
  for y in ry { draw.line(P(107, Y(y)), P(122, Y(y)), stroke: 0.5pt + luma(180)) }
})
