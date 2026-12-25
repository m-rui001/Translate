// 图 1.7：极向 l=4 准正态模（两支）随 M/r0 的变化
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
  let Xa(v) = 78 + (v - (-0.3)) / ((0.3) - (-0.3)) * (546 - 78)
  let Ya(v) = 25 + ((10.8) - v) / ((10.8) - (1)) * (300 - 25)
  axis-box(P, 78, 25, 546, 300, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (2, 4, 6, 8, 10), xlab: $M slash r_0$, ylab: $omega_R r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,9.8),(-0.2,8.6),(-0.1,6.6),(0,4.85),(0.1,3.45),(0.2,2.5),(0.25,2.15)), blue, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,9.55),(-0.2,8.35),(-0.1,6.45),(0,4.75),(0.1,3.4),(0.2,2.45),(0.25,2.08)), orange, mark: "x", mark-every: 3)
  let Xa(v) = 674 + (v - (-0.3)) / ((0.3) - (-0.3)) * (1132 - 674)
  let Ya(v) = 25 + ((-1.5) - v) / ((-1.5) - (0)) * (300 - 25)
  axis-box(P, 674, 25, 1132, 300, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (0, -0.5, -1, -1.5), xlab: $M slash r_0$, ylab: $omega_I r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,-1.45),(-0.2,-1.15),(-0.15,-0.88),(-0.1,-0.67),(-0.05,-0.5),(0,-0.37),(0.05,-0.31),(0.1,-0.25),(0.15,-0.21),(0.2,-0.18),(0.25,-0.15)), blue, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,-0.76),(-0.2,-0.62),(-0.15,-0.51),(-0.1,-0.43),(-0.05,-0.37),(0,-0.32),(0.05,-0.29),(0.1,-0.27),(0.15,-0.26),(0.2,-0.25),(0.25,-0.24)), orange, mark: "x", mark-every: 3)
  legend(P, 930, 35, (("$l=4$, branch 1", blue, none), ("$l=4$, branch 2", orange, none)), fs: 7pt, gap: 13)
  legend(P, 960, 255, (("$l=4$, branch 1", blue, none), ("$l=4$, branch 2", orange, none)), fs: 7pt, gap: 13)
})
