// 图 1.8：极向 l=2,3,4 准正态模比较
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
  let Ya(v) = 26 + ((10.8) - v) / ((10.8) - (1)) * (301 - 26)
  axis-box(P, 78, 26, 546, 301, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (2, 4, 6, 8, 10), xlab: $M slash r_0$, ylab: $omega_R r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,2.72),(-0.2,2.62),(-0.1,2.42),(0,2.18),(0.1,1.88),(0.2,1.35),(0.25,0.95)), brown, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.2,3.88),(-0.15,3.4),(-0.1,2.95),(0,2.1),(0.1,1.35),(0.2,0.82),(0.25,0.55)), green, mark: "x", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,7.6),(-0.2,6.5),(-0.1,4.9),(0,3.5),(0.1,2.55),(0.2,1.95),(0.25,1.72)), blue, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,7.4),(-0.2,6.3),(-0.1,4.8),(0,3.45),(0.1,2.5),(0.2,1.88),(0.25,1.62)), orange, mark: "square", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,9.8),(-0.2,8.6),(-0.1,6.6),(0,4.85),(0.1,3.45),(0.2,2.5),(0.25,2.15)), purple, mark: "square", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,9.55),(-0.2,8.35),(-0.1,6.45),(0,4.75),(0.1,3.4),(0.2,2.45),(0.25,2.08)), green, mark: "circle", mark-every: 3)
  let Xa(v) = 674 + (v - (-0.3)) / ((0.3) - (-0.3)) * (1132 - 674)
  let Ya(v) = 26 + ((-1.5) - v) / ((-1.5) - (0)) * (301 - 26)
  axis-box(P, 674, 26, 1132, 301, (-0.3, -0.2, -0.1, 0, 0.1, 0.2, 0.3), (0, -0.5, -1, -1.5), xlab: $M slash r_0$, ylab: $omega_I r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((-0.25,-1.12),(-0.2,-0.98),(-0.1,-0.72),(0,-0.52),(0.1,-0.38),(0.2,-0.28),(0.25,-0.22)), brown, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.2,-0.54),(-0.15,-0.45),(-0.1,-0.38),(0,-0.30),(0.1,-0.30),(0.2,-0.29),(0.25,-0.26)), green, mark: "x", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,-1.48),(-0.2,-1.15),(-0.1,-0.65),(0,-0.36),(0.1,-0.25),(0.2,-0.18),(0.25,-0.15)), blue, mark: "cross", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,-0.85),(-0.2,-0.72),(-0.1,-0.53),(0,-0.41),(0.1,-0.36),(0.2,-0.34),(0.25,-0.33)), orange, mark: "square", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,-1.45),(-0.2,-1.15),(-0.1,-0.67),(0,-0.37),(0.1,-0.25),(0.2,-0.18),(0.25,-0.15)), purple, mark: "square", mark-every: 3)
  plot-line(Xa, Ya, P, ((-0.25,-0.76),(-0.2,-0.62),(-0.1,-0.43),(0,-0.32),(0.1,-0.27),(0.2,-0.25),(0.25,-0.24)), green, mark: "circle", mark-every: 3)
  legend(P, 780, 35, (("$l=2$, branch 1", brown, none), ("$l=2$, branch 2", green, none), ("$l=3$, branch 1", blue, none), ("$l=3$, branch 2", orange, none), ("$l=4$, branch 1", purple, none), ("$l=4$, branch 2", green, none)), fs: 7pt, gap: 13)
  legend(P, 960, 205, (("$l=2$, branch 1", brown, none), ("$l=2$, branch 2", green, none), ("$l=3$, branch 1", blue, none), ("$l=3$, branch 2", orange, none), ("$l=4$, branch 1", purple, none), ("$l=4$, branch 2", green, none)), fs: 7pt, gap: 13)
})
