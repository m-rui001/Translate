// 序列集合直径随抽样点数的变化（ggplot 散点 + 平滑曲线 + 置信带，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
#let X(k) = 90 + k / 2100 * 500
#let Y(v) = 370 - v / 6 * 320
#context canvas({
  bg(u, 640, 480)
  gpanel(u, 78, 16, 530, 405, gx: (X(0), X(500), X(1000), X(1500), X(2000)), gy: (Y(0), Y(2), Y(4), Y(6)))
  gaxis(u, 78, 16, 530, 405,
    xticks: ((X(0), "0"), (X(500), "500"), (X(1000), "1000"), (X(1500), "1500"), (X(2000), "2000")),
    yticks: ((Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6")),
    xlab: "k", ylab: "diameter", xoff: 12, yoff: 8, xlab-off: 30, ylab-off: 46, tick: 12pt, lab: 15pt)
  // 灰色置信带
  let up = (); let lo = ()
  for k in range(0, 101) {
    let kk = k / 100 * 2000
    let f = 4.05 * (1 - calc.exp(-kk / 90)) + 0.03
    let w = 0.15 + 1.6 * (1 - calc.exp(-kk / 400))
    up.push((X(kk), Y(f + w))); lo.push((X(kk), Y(f - w)))
  }
  draw.line(..up.map(p => P(u, p.at(0), p.at(1))), ..lo.rev().map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#BDBDBD55"), stroke: none)
  // 平滑曲线
  let sm = ()
  for k in range(0, 101) { let kk = k / 100 * 2000; sm.push((X(kk), Y(4.05 * (1 - calc.exp(-kk / 90)) + 0.03))) }
  pl(u, sm, stroke: 2.2pt + rgb("#3366FF"))
  // 散点
  for (k, v) in ((5, 0), (15, 2.2), (40, 3.0), (90, 3.9), (180, 4.05), (400, 4.0), (800, 3.95), (1500, 4.0), (2000, 3.98)) {
    dot(u, X(k), Y(v), r: 5, fill: rgb("#222222"))
  }
})
