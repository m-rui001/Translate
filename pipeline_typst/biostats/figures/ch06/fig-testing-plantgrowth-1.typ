// 三组植物干重散点（抖动条带图，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 8.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(i, j) = 110 + i * 120 + j
#let Y(v) = 380 - (v - 3.4) * 320 / 3.4
#context canvas({
  bg(u, 480, 440)
  gpanel(u, 58, 12, 460, 394, gx: (110, 230, 350), gy: (Y(4), Y(4.5), Y(5), Y(5.5), Y(6), Y(6.5)))
  gaxis(u, 58, 12, 460, 394,
    xticks: ((110, "ctrl"), (230, "trt1"), (350, "trt2")),
    yticks: ((Y(4), "4.0"), (Y(4.5), "4.5"), (Y(5), "5.0"), (Y(5.5), "5.5"), (Y(6), "6.0"), (Y(6.5), "6.5")),
    xlab: "treatment", ylab: "weight", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 40, tick: 10pt, lab: 12pt)
  let cols = (rgb("#F8766D"), rgb("#00BA38"), rgb("#619CFF"))
  let mu = (5.03, 4.66, 5.23); let sd = (0.58, 0.79, 0.44)
  for i in range(3) {
    for k in range(0, 10) {
      let v = mu.at(i) + gauss(k, seed: 11 + i * 7) * sd.at(i) * 0.7
      v = calc.max(3.6, calc.min(6.5, v))
      dot(u, X(i, (rnd(k, seed: 5 + i) - 0.5) * 70), Y(v), r: 3.4, fill: cols.at(i))
    }
  }
})
