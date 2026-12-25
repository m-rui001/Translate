// 图 6.36 进化算法驱动的映射/绑定/调度寻优
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 399 / 886, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(886, 399, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let green = rgb("#d5e8d4")
  let blue = rgb("#dbe8f7")
  // 左：Evolutionary algorithm
  rect(20, 22, 230, 170, fill: pink, stroke: ink, lw: 0.9)
  txt(125, 44, [Evolutionary algorithm], px: 18)
  box(34, 58, 216, 130, [1. selection\n2. recombination\n3. mutation], px: 17, fill: white)
  txt(40, 190, [chromosome = encoded], px: 16)
  txt(40, 214, [allocation + binding], px: 16)
  // 中间：individual 与 decoding
  rect(255, 20, 420, 140, fill: blue, stroke: ink, lw: 0.9)
  txt(337, 40, [individual], px: 18)
  box(268, 52, 407, 84, [allocation], px: 17, fill: white)
  box(268, 92, 407, 124, [binding], px: 17, fill: white)
  // 右侧解码链
  box(455, 40, 640, 74, [decode allocation], px: 17, fill: green)
  box(455, 92, 640, 126, [decode binding], px: 17, fill: green)
  box(455, 150, 640, 184, [scheduling], px: 17, fill: yl)
  txt(690, 46, [design point], px: 15)
  txt(690, 68, [(implementation)], px: 15)
  // 用户约束与适应度
  txt(290, 180, [user constraints], px: 16)
  pl(((290, 170), (440, 180)), lw: 0.8)
  box(455, 220, 640, 256, [fitness evaluation], px: 17, fill: green)
  // 连接线
  arr(230, 80, 266, 66, lw: 0.8, scale: 0.28, both: false)
  arr(230, 110, 266, 106, lw: 0.8, scale: 0.28)
  arr(407, 68, 453, 58, lw: 0.8, scale: 0.28)
  arr(407, 108, 453, 108, lw: 0.8, scale: 0.28)
  arr(548, 74, 548, 90, lw: 0.8, scale: 0.28)
  arr(548, 126, 548, 148, lw: 0.8, scale: 0.28)
  pl(((640, 167), (672, 167)), lw: 0.8)
  arr(670, 167, 674, 167, lw: 0.8, scale: 0.25)
  pl(((640, 101), (668, 101), (668, 60)), lw: 0.8)
  arr(668, 62, 668, 58, lw: 0.8, scale: 0.25)
  // 反馈：fitness -> evolutionary
  pl(((455, 238), (210, 238), (210, 173)), lw: 0.8)
  arr(210, 173, 210, 170, lw: 0.8, scale: 0.25)
  txt(240, 258, [fitness], px: 17)
  txt(540, 290, [chromosome], px: 16)
  pl(((455, 274), (400, 300), (240, 300), (240, 150)), lw: 0.7, dash: (3pt, 2pt))
})
