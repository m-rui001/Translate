// 图 1.4：轴向准正态模（l=2,3,4）频率与衰减率随 M/r0 的变化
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
  let Xa(v) = 88 + (v - (0)) / ((2) - (0)) * (546 - 88)
  let Ya(v) = 26 + ((5) - v) / ((5) - (0)) * (301 - 26)
  axis-box(P, 88, 26, 546, 301, (0, 0.5, 1.0, 1.5, 2.0), (0.5, 1.5, 2.5, 3.5, 4.5), xlab: $M slash r_0$, ylab: $omega_R r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((0,1.85),(0.2,1.3),(0.4,0.95),(0.6,0.73),(0.8,0.58),(1.0,0.47),(1.2,0.39),(1.5,0.31),(2.0,0.23)), orange, mark: "cross", mark-every: 2)
  plot-line(Xa, Ya, P, ((0,3.0),(0.2,2.25),(0.4,1.75),(0.6,1.4),(0.8,1.15),(1.0,0.96),(1.2,0.82),(1.5,0.66),(2.0,0.47)), blue, mark: "x", mark-every: 2)
  plot-line(Xa, Ya, P, ((0,4.15),(0.2,3.15),(0.4,2.35),(0.6,1.85),(0.8,1.5),(1.0,1.25),(1.2,1.06),(1.5,0.86),(2.0,0.64)), purple, mark: "star", mark-every: 2)
  let Xa(v) = 674 + (v - 0) / 2 * (1132 - 674)
  let Ya(v) = 26 + (0 - v) / 0.5 * (301 - 26)
  axis-box(P, 674, 26, 1132, 301, (0, 0.5, 1.0, 1.5, 2.0), (0, -0.1, -0.2, -0.3, -0.4, -0.5), xlab: $M slash r_0$, ylab: $omega_I r_0$, fs: 7pt)
  plot-line(Xa, Ya, P, ((0,-0.30),(0.2,-0.235),(0.4,-0.19),(0.6,-0.16),(0.8,-0.14),(1.0,-0.12),(1.2,-0.11),(1.5,-0.095),(2.0,-0.08)), orange, mark: "cross", mark-every: 2)
  plot-line(Xa, Ya, P, ((0,-0.41),(0.2,-0.305),(0.4,-0.24),(0.6,-0.195),(0.8,-0.16),(1.0,-0.14),(1.2,-0.12),(1.5,-0.10),(2.0,-0.08)), blue, mark: "x", mark-every: 2)
  plot-line(Xa, Ya, P, ((0,-0.46),(0.2,-0.345),(0.4,-0.27),(0.6,-0.21),(0.8,-0.17),(1.0,-0.145),(1.2,-0.125),(1.5,-0.10),(2.0,-0.08)), purple, mark: "star", mark-every: 2)
  legend(P, 960, 240, (($l=2$, orange, none), ($l=3$, blue, none), ($l=4$, purple, none)), fs: 7pt, gap: 13)
})
