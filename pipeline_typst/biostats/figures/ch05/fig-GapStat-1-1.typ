// Gap 统计量随 k 的变化（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 13.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 120 + (v - 1) * 42
#let Y(v) = 580 - (v - 0.18) * 470 / 0.26
#context canvas({
  bg(u, 480, 640)
  gpanel(u, 100, 18, 462, 606, gx: (X(2), X(4), X(6), X(8)), gy: (Y(0.20), Y(0.25), Y(0.30), Y(0.35), Y(0.40)))
  gaxis(u, 100, 18, 462, 606,
    xticks: ((X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8")),
    yticks: ((Y(0.20), "0.20"), (Y(0.25), "0.25"), (Y(0.30), "0.30"), (Y(0.35), "0.35"), (Y(0.40), "0.40")),
    xlab: "k", ylab: "gap", xoff: 16, yoff: 8, xlab-off: 40, ylab-off: 42, tick: 15pt, lab: 18pt)
  let pts = ((1, 0.224), (2, 0.288), (3, 0.307), (4, 0.405), (5, 0.385), (6, 0.351), (7, 0.347), (8, 0.309))
  let errs = (0.017, 0.019, 0.015, 0.023, 0.021, 0.019, 0.017, 0.019)
  pl(u, pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: 1.8pt + black)
  for (i, (k, v)) in pts.enumerate() {
    let e = errs.at(i)
    ln(u, X(k), Y(v - e), X(k), Y(v + e), stroke: 1.6pt + black)
    ln(u, X(k) - 6, Y(v - e), X(k) + 6, Y(v - e), stroke: 1.6pt + black)
    ln(u, X(k) - 6, Y(v + e), X(k) + 6, Y(v + e), stroke: 1.6pt + black)
    dot(u, X(k), Y(v), r: 8, fill: rgb("#E41A1C"))
  }
})
