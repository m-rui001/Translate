// 图 5.18 遗传算法驱动的功耗自动调优平台（Master PC + Odroid-XU3）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 325 / 752, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(752, 325, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let green = rgb("#d5e8d4")
  let yl = rgb("#fdf3c8")
  let bl = rgb("#cfe2f3")
  // 左侧 Master PC
  rect(20, 30, 230, 200, fill: pink, stroke: ink, lw: 0.9)
  txt(125, 54, [Master PC], px: 21)
  ell(125, 122, 72, 68, fill: green, stroke: ink, lw: 0.8)
  txt(125, 104, [Genetic], px: 18)
  txt(125, 128, [Algorithm], px: 18)
  // 右上 Odroid-XU3
  rect(290, 12, 570, 150, fill: pink, stroke: ink, lw: 0.9)
  txt(430, 36, [Odroid-XU3], px: 20)
  box(302, 50, 352, 82, [A7], px: 18, fill: yl)
  box(358, 50, 408, 82, [A15], px: 18, fill: yl)
  box(414, 50, 470, 82, [Mali\nT628], px: 16, fill: green)
  box(478, 50, 558, 82, [RAM], px: 18, fill: bl)
  // 右下 Odroid-XU3
  rect(290, 170, 570, 308, fill: pink, stroke: ink, lw: 0.9)
  txt(430, 194, [Odroid-XU3], px: 20)
  box(302, 208, 352, 240, [A7], px: 18, fill: yl)
  box(358, 208, 408, 240, [A15], px: 18, fill: yl)
  box(414, 208, 470, 240, [Mali\nT628], px: 16, fill: green)
  box(478, 208, 558, 240, [RAM], px: 18, fill: bl)
  // 右侧评测框
  box(620, 40, 740, 80, [Fitness Evaluation], px: 16, fill: bl)
  box(620, 110, 740, 150, [Energy Meter], px: 17, fill: green)
  box(620, 198, 740, 238, [Fitness Evaluation], px: 16, fill: bl)
  box(620, 268, 740, 308, [Energy Meter], px: 17, fill: green)
  // 双向连接
  arr(230, 100, 288, 60, lw: 0.8, scale: 0.3, both: true)
  arr(230, 140, 288, 220, lw: 0.8, scale: 0.3, both: true)
  arr(570, 60, 618, 60, lw: 0.8, scale: 0.3, both: true)
  arr(570, 130, 618, 130, lw: 0.8, scale: 0.3, both: true)
  arr(570, 220, 618, 220, lw: 0.8, scale: 0.3, both: true)
  arr(570, 290, 618, 290, lw: 0.8, scale: 0.3, both: true)
})
