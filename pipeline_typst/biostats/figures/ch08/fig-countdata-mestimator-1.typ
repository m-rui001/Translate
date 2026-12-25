// M 估计量：平方损失与 Huber 损失对比（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 8.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 210 + v * 30
#let Y(v) = 330 - v * 12.4
#context canvas({
  bg(u, 480, 400)
  gpanel(u, 70, 15, 465, 355, gx: (X(-4), X(-2), X(0), X(2), X(4)), gy: (Y(0), Y(5), Y(10), Y(15), Y(20), Y(25)))
  gaxis(u, 70, 15, 465, 355,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(0), "0"), (Y(5), "5"), (Y(10), "10"), (Y(15), "15"), (Y(20), "20"), (Y(25), "25")),
    xlab: "x", ylab: "y", xoff: 14, yoff: 8, xlab-off: 34, ylab-off: 34, tick: 9pt, lab: 11pt)
  // 红色平方损失 y = x^2
  let p1 = (); for k in range(0, 81) { let x = -4.6 + 9.2 * k / 80; p1.push((X(x), Y(x * x))) }
  pl(u, p1, stroke: 1.4pt + rgb("#D7301F"))
  // 青色 Huber 损失：|x|≤2 为 x^2，之外线性外推
  let p2 = (); for k in range(0, 81) { let x = -4.6 + 9.2 * k / 80; let y = if calc.abs(x) <= 2 { x * x } else { 4 * calc.abs(x) - 4 }; p2.push((X(x), Y(y))) }
  pl(u, p2, stroke: 1.4pt + rgb("#1B9E9E"))
  // 图例
  txt(u, 100, 40, "变量", size: 10pt, anchor: "west")
  ln(u, 100, 62, 132, 62, stroke: 1.4pt + rgb("#D7301F")); txt(u, 140, 62, "parabola", size: 10pt, anchor: "west")
  ln(u, 100, 84, 132, 84, stroke: 1.4pt + rgb("#1B9E9E")); txt(u, 140, 84, "Huber", size: 10pt, anchor: "west")
})
