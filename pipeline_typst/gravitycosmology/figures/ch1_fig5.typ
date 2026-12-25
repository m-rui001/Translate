// 图 1.5：极向 l=2 准正态模（两支）随 M/r0 的变化
#set page(width: 14cm, height: (14 * 376 / 1151) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1151
#let H = 376
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let Xa(v) = 67 + (v - (-0.3)) / ((0.3) - (-0.3)) * (546 - 67)
  let Ya(v) = 25 + ((4.4) - v) / ((4.4) - (0)) * (300 - 25)
  axis-box(P, 67, 25, 546, 300, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (1, 2, 3, 4), xlab: $M slash r_0$, ylab: $omega_R r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,2.72),(-0.2,2.62),(-0.1,2.42),(0,2.18),(0.1,1.88),(0.15,1.72),(0.2,1.35),(0.25,0.95)), red, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.2,3.88),(-0.15,3.4),(-0.1,2.95),(-0.05,2.5),(0,2.1),(0.05,1.7),(0.1,1.35),(0.15,1.12),(0.2,0.82),(0.25,0.55)), green, mark: "x", mark-every: 3)
  let Xa(v) = 674 + (v - (-0.3)) / ((0.3) - (-0.3)) * (1132 - 674)
  let Ya(v) = 25 + ((-1.5) - v) / ((-1.5) - (0)) * (300 - 25)
  axis-box(P, 674, 25, 1132, 300, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (0, -0.5, -1, -1.5), xlab: $M slash r_0$, ylab: $omega_I r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,-1.12),(-0.2,-0.98),(-0.15,-0.84),(-0.1,-0.72),(-0.05,-0.62),(0,-0.52),(0.05,-0.44),(0.1,-0.38),(0.15,-0.33),(0.2,-0.28),(0.25,-0.22)), red, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.2,-0.54),(-0.15,-0.45),(-0.1,-0.38),(-0.05,-0.33),(0,-0.30),(0.05,-0.29),(0.1,-0.30),(0.15,-0.31),(0.2,-0.29),(0.25,-0.26)), green, mark: "x", mark-every: 3)
  legend(P, 930, 35, (("$l=2$, branch 1", red, none), ("$l=2$, branch 2", green, none)), fs: 7pt, gap: 13)
  legend(P, 960, 255, (("$l=2$, branch 1", red, none), ("$l=2$, branch 2", green, none)), fs: 7pt, gap: 13)
})
