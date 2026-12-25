// 计数变换：log2 与方差稳定变换（VST）曲线对比（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.2cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.2 / 560
#let X(v) = 78 + v * 280 / 600
#let Y(v) = 382 - v * 350 / 9.6
#context canvas({
  bg(u, 560, 480)
  gpanel(u, 68, 12, 368, 392, gx: (X(0), X(200), X(400), X(600)), gy: (Y(0), Y(2.5), Y(5), Y(7.5)))
  gaxis(u, 68, 12, 368, 392,
    xticks: ((X(0), "0"), (X(200), "200"), (X(400), "400"), (X(600), "600")),
    yticks: ((Y(0), "0.0"), (Y(2.5), "2.5"), (Y(5), "5.0"), (Y(7.5), "7.5")),
    xlab: "计数", ylab: "transformed", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 42, tick: 11pt, lab: 13pt)
  // 红色 log2(x+1) 曲线
  let p1 = (); for k in range(0, 121) { let x = 520 * k / 120; p1.push((X(x), Y(calc.log(x + 1, base: 2)))) }
  pl(u, p1, stroke: 1.4pt + rgb("#F8766D"))
  // 青色 VST 曲线 ≈ log2(x + 70)
  let p2 = (); for k in range(0, 121) { let x = 520 * k / 120; p2.push((X(x), Y(calc.log(x + 70, base: 2)))) }
  pl(u, p2, stroke: 1.4pt + rgb("#00BFC4"))
  // 图例
  draw.rect(P(u, 382, 128), P(u, 554, 238), fill: rgb("#F2F2F2"), stroke: none)
  txt(u, 394, 146, "transformation", size: 12pt, anchor: "west")
  ln(u, 398, 174, 424, 174, stroke: 1.4pt + rgb("#F8766D")); txt(u, 436, 174, "log2", size: 12pt, anchor: "west")
  ln(u, 398, 200, 424, 200, stroke: 1.4pt + rgb("#00BFC4")); txt(u, 436, 200, "VST", size: 12pt, anchor: "west")
})
