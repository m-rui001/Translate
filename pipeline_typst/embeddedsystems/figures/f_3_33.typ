// 图 3.33 多核簇与硬件线程调度/算术流水线
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 509 / 1027, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1027, 509, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let blue = rgb("#cfe2f3")
  let green = rgb("#d5e8d4")
  // 左侧簇框架
  rect(20, 30, 570, 310, fill: pink, stroke: ink, lw: 0.9)
  txt(295, 56, [Inter-Core Task Management], px: 20)
  for i in range(6) {
    box(40 + i * 88, 72, 112 + i * 88, 108, [SC], px: 18, fill: green)
    box(40 + i * 88, 116, 112 + i * 88, 152, [SC], px: 18, fill: green)
  }
  box(40, 168, 550, 202, [Advanced Timing Unit], px: 20, fill: yl)
  box(40, 212, 550, 246, [Memory Management Unit], px: 20, fill: yl)
  box(40, 254, 285, 288, [L2 Cache], px: 19, fill: blue)
  box(300, 254, 550, 288, [L2 Cache], px: 19, fill: blue)
  box(40, 300, 285, 336, [AMBA 4 ACE - Lite], px: 17, fill: green)
  box(300, 300, 550, 336, [AMBA 4 ACE - Lite], px: 17, fill: green)

  // 右侧：线程发射、4 条算术流水线、线程完成
  let x0 = 680
  box(x0, 20, x0 + 210, 54, [Thread issue], px: 20, fill: yl)
  for i in range(4) {
    let x = x0 + 14 + i * 48
    box(x, 70, x + 34, 330, [Arithmetic\nPipeline], px: 14, fill: blue)
  }
  box(x0, 356, x0 + 210, 392, [Thread Completion], px: 20, fill: blue)
  for i in range(4) {
    arr(x0 + 31 + i * 48, 54, x0 + 31 + i * 48, 68, lw: 0.8, scale: 0.25)
    arr(x0 + 31 + i * 48, 330, x0 + 31 + i * 48, 354, lw: 0.8, scale: 0.25)
  }
  // 左右连接接口
  pl(((660, 80), (680, 80)), lw: 0.8)
  arr(680, 80, 676, 80, lw: 0.8, scale: 0.25)
  pl(((660, 374), (680, 374)), lw: 0.8)
  arr(678, 374, 682, 374, lw: 0.8, scale: 0.25)
  // 右侧其它寄存器阵列
  for (x, y, w, h) in ((760, 100, 90, 160), (870, 100, 110, 160), (760, 280, 220, 60)) {
    rect(x, y, x + w, y + h, fill: white, stroke: rgb("#999999"), lw: 0.6, dash: (2pt, 2pt))
  }
})
