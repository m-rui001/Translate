// Schweder–Spjøtvoll 估计：N(p_i) 对 1-p_i（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 96 + v * 300
#let Y(v) = 380 - v * 320 / 23000
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 82, 12, 440, 396, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(5000), Y(10000), Y(15000), Y(20000)))
  gaxis(u, 82, 12, 440, 396,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(5000), "5000"), (Y(10000), "10000"), (Y(15000), "15000"), (Y(20000), "20000")),
    xlab: "1 − p", ylab: "N(p)", xoff: 20, yoff: 8, xlab-off: 52, ylab-off: 60, tick: 10pt, lab: 13pt)
  // 红色参考直线
  ln(u, X(0), Y(-1000), X(1), Y(18500), stroke: 1.4pt + rgb("#E41A1C"))
  // 黑色曲线：低端贴近红线，接近 1 时陡直上升
  let pts = ()
  for k in range(0, 121) {
    let t = 0.001 + 0.999 * k / 120
    let y = 17302 * t - 300 + 2600 * calc.exp((t - 1) * 28)
    pts.push((X(t), Y(calc.min(21500, y))))
  }
  pl(u, pts, stroke: 1.5pt + black)
  // 虚线：y=17302 与 x=1
  pl(u, ((X(0), Y(17302)), (X(0.985), Y(17302))), stroke: (paint: black, thickness: 1pt, dash: "dotted"))
  pl(u, ((X(0.995), Y(0)), (X(0.995), Y(21000))), stroke: (paint: black, thickness: 1pt, dash: "dotted"))
  txt(u, 112, 196, "17302", size: 14pt)
})
