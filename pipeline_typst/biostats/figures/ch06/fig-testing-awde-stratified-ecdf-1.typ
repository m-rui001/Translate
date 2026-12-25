// 按基础均值分层的 p 值经验分布函数（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12.8cm, height: 10.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.8 / 640
#let X(v) = 86 + v * 480
#let Y(v) = 430 - v * 340
#context canvas({
  bg(u, 640, 544)
  gpanel(u, 72, 12, 614, 444, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(0.25), Y(0.5), Y(0.75), Y(1)))
  gaxis(u, 72, 12, 614, 444,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0.00"), (Y(0.25), "0.25"), (Y(0.5), "0.50"), (Y(0.75), "0.75"), (Y(1), "1.00")),
    xlab: "p 值", ylab: "ecdf", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 44, tick: 10pt, lab: 12pt)
  // 六条分层 ECDF：颜色与图例顺序对应
  let cols = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BF7D"), rgb("#00BFC4"), rgb("#619CFF"), rgb("#F564E3"))
  let labs = ("[0.089,0.26]", "(0.26,1.2]", "(1.2,7.3]", "(7.3,100]", "(100,610]", "(610,3.3e+05]")
  // 各曲线：用分段幂函数近似
  for s in range(6) {
    let pts = ()
    for k in range(0, 201) {
      let p = k / 200
      let yv = if s == 0 { if p < 0.70 { 0.005 } else if p < 0.82 { 0.36 } else if p < 0.86 { 0.76 } else if p < 0.90 { 0.96 } else { 1.0 } } else if s == 1 { calc.pow(p, 1.35) } else if s == 2 { p } else if s == 3 { calc.pow(p, 0.72) } else if s == 4 { calc.pow(p, 0.54) } else { calc.pow(p, 0.75) * (0.55 + 0.45 * calc.pow(p, 0.15)) }
      pts.push((X(p), Y(yv)))
    }
    pl(u, pts, stroke: 1.3pt + cols.at(s))
  }
  // 图例（3 列 × 2 行，底部）
  for i in range(6) {
    let lx = 150 + calc.rem(i, 3) * 150
    let ly = 488 + calc.floor(i / 3) * 24
    draw.rect(P(u, lx, ly - 7), P(u, lx + 20, ly + 7), fill: cols.at(i), stroke: none)
    txt(u, lx + 26, ly, labs.at(i), size: 10pt, anchor: "west")
  }
})
