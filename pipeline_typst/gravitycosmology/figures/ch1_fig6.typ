// 图 1.6：极向 l=3 准正态模（两支）随 M/r0 的变化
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
  let Ya(v) = 26 + ((8.2) - v) / ((8.2) - (1)) * (301 - 26)
  axis-box(P, 67, 26, 546, 301, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (2, 4, 6, 8), xlab: $M slash r_0$, ylab: $omega_R r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,7.6),(-0.2,6.5),(-0.1,4.9),(0,3.5),(0.1,2.55),(0.2,1.95),(0.25,1.72)), blue, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,7.4),(-0.2,6.3),(-0.1,4.8),(0,3.45),(0.1,2.5),(0.2,1.88),(0.25,1.62)), orange, mark: "x", mark-every: 3)
  let Xa(v) = 674 + (v - (-0.3)) / ((0.3) - (-0.3)) * (1132 - 674)
  let Ya(v) = 26 + ((-1.5) - v) / ((-1.5) - (0)) * (301 - 26)
  axis-box(P, 674, 26, 1132, 301, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (0, -0.5, -1, -1.5), xlab: $M slash r_0$, ylab: $omega_I r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,-1.48),(-0.2,-1.15),(-0.15,-0.87),(-0.1,-0.65),(-0.05,-0.48),(0,-0.36),(0.05,-0.30),(0.1,-0.25),(0.15,-0.21),(0.2,-0.18),(0.25,-0.15)), blue, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,-0.85),(-0.2,-0.72),(-0.15,-0.61),(-0.1,-0.53),(-0.05,-0.46),(0,-0.41),(0.05,-0.38),(0.1,-0.36),(0.15,-0.35),(0.2,-0.34),(0.25,-0.33)), orange, mark: "x", mark-every: 3)
  legend(P, 930, 35, (("$l=3$, branch 1", blue, none), ("$l=3$, branch 2", orange, none)), fs: 7pt, gap: 13)
  legend(P, 960, 255, (("$l=3$, branch 1", blue, none), ("$l=3$, branch 2", orange, none)), fs: 7pt, gap: 13)
})
