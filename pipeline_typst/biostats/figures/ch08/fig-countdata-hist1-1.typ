// p 值直方图：零假设下近似均匀，备择假设下向 1 堆积（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 720
#let X(v) = 82 + v * 560
#let Y(v) = 640 - v * 580 / 1050
#context canvas({
  bg(u, 720, 720)
  gpanel(u, 72, 22, 660, 650, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(250), Y(500), Y(750), Y(1000)))
  gaxis(u, 72, 22, 660, 650,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(250), "250"), (Y(500), "500"), (Y(750), "750"), (Y(1000), "1000")),
    xlab: "p 值", ylab: "计数", xoff: 16, yoff: 8, xlab-off: 42, ylab-off: 46, tick: 11pt, lab: 14pt)
  // 70 个分箱：均匀底噪 + 0 附近尖峰 + 0.85 附近鼓包
  let nb = 70
  let base = rgb("#3B6FD4")
  for i in range(nb) {
    let x0 = 82 + 560 * i / nb
    let x1 = 82 + 560 * (i + 1) / nb - 1.5
    let p = (i + 0.5) / nb
    let h = 88 + 12 * (rnd(i, seed: 3) - 0.5) + 5 * calc.sin(p * 23)
    h += 250 * calc.exp(-((p - 0.83) * (p - 0.83)) / 0.004)
    h += 150 * calc.exp(-((p - 0.93) * (p - 0.93)) / 0.0025)
    if i == 0 { h = 990 } else if i == 1 { h = 260 } else if i == 2 { h = 190 } else if i == 3 { h = 130 }
    draw.rect(P(u, x0, 650), P(u, x1, Y(h)), fill: base, stroke: none)
  }
})
