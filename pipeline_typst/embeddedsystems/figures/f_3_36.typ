// 图 3.36 3G 移动终端芯片功能划分（BB、3D、MPEG、媒体与实时处理）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 353 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 353, wcm: 12)
  bg()
  let green = rgb("#d5e8d4")
  let blue = rgb("#cfe2f3")
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  // 顶部 DDR
  box(190, 6, 320, 32, [DDR], px: 19, fill: blue)
  // 左侧大框 3G mobile
  rect(8, 36, 250, 345, fill: green, stroke: ink, lw: 0.9)
  txt(50, 66, [3G], px: 22)
  txt(50, 94, [mobile], px: 22)
  box(28, 100, 150, 150, [BB-\nMisc], px: 19, fill: white)
  box(180, 42, 245, 150, [Misc], px: 20, fill: blue)
  box(28, 160, 90, 230, [CPU], px: 20, fill: yl)
  box(100, 160, 240, 310, [3D G], px: 21, fill: yl)
  box(28, 250, 90, 320, [GSM], px: 19, fill: white)
  box(100, 320, 240, 345, [real-time\nCPU], px: 15, fill: yl)
  // 右侧媒体模块
  box(255, 36, 360, 100, [Sound], px: 20, fill: pink)
  box(360, 60, 450, 110, [Sys-CPU], px: 19, fill: yl)
  box(255, 110, 360, 170, [MPEG], px: 20, fill: blue)
  box(365, 130, 450, 210, [JPEG], px: 20, fill: pink)
  box(255, 180, 360, 240, [Camera], px: 20, fill: pink)
  box(365, 240, 450, 330, [Media\nRAM], px: 20, fill: blue)
  box(255, 250, 355, 345, [SRAM], px: 20, fill: blue)
})
