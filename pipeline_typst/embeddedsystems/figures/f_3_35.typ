// 图 3.35 多核 DSP+ARM SoC（C66x、Cortex-A15、TeraNet 与系统服务）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 600 / 1029, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1029, 600, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let blue = rgb("#cfe2f3")
  let green = rgb("#d5e8d4")
  // 顶部导航器
  box(20, 14, 1010, 56, [Multicore Navigator], px: 23, fill: pink)
  // 左上 ARM 核栈
  for i in range(4) {
    rect(30 + i * 22, 76 - i * 16, 180 + i * 22, 130 - i * 16, fill: pink, stroke: ink, lw: 0.8)
  }
  txt(135, 96, [ARM\nCortex A-15], px: 21)
  // DSP
  box(290, 64, 495, 170, [$"DSP C66x"$\nup to\n1.4GHz], px: 21, fill: pink)
  // L2 缓存
  box(30, 182, 240, 238, [4 MB ARM\nShared L2], px: 20, fill: blue)
  box(290, 182, 495, 238, [515 kB L2], px: 20, fill: blue)
  // 共享存储与 DDR
  box(20, 260, 520, 290, [Multicore Shared Memory Contr.], px: 20, fill: yl)
  box(20, 300, 520, 340, [2 MB MSMC SRAM], px: 20, fill: blue)
  box(20, 350, 520, 430, [DDR3/3L\n72bit – 1600 MHz], px: 21, fill: yl)
  // TeraNet 竖条
  rect(540, 64, 592, 470, fill: pink, stroke: ink, lw: 0.9)
  txt(566, 270, [TeraNet], px: 23, angle: 90deg)
  // 右侧 System Services 等
  rect(610, 64, 1010, 240, fill: pink, stroke: ink, lw: 0.9)
  txt(810, 92, [System Services], px: 21)
  box(630, 108, 990, 136, [Power Manager], px: 19, fill: yl)
  box(630, 146, 990, 174, [System-Monitor], px: 19, fill: yl)
  box(630, 186, 790, 218, [Debug], px: 19, fill: yl)
  box(810, 186, 990, 218, [EDMA PktDMA], px: 19, fill: yl)
  rect(610, 252, 1010, 368, fill: pink, stroke: ink, lw: 0.9)
  txt(810, 276, [Accelerators], px: 21)
  box(630, 294, 790, 332, [Security], px: 19, fill: yl)
  box(810, 294, 990, 332, [Packet Processing], px: 19, fill: yl)
  rect(610, 380, 1010, 500, fill: pink, stroke: ink, lw: 0.9)
  txt(810, 404, [Switches], px: 21)
  box(630, 424, 790, 462, [8-Port x 1 GbE], px: 19, fill: yl)
  box(810, 424, 990, 462, [2-Port x 10 Gb], px: 19, fill: yl)
  // 底部 EMIF 与 SerDes
  box(20, 470, 520, 520, [EMIF and I/O], px: 21, fill: green)
  let io = ("EMIF16", "USB3 x2", "SPI x3", "IC x3", "UART x2", "TSIP")
  for i in range(6) {
    let x = 30 + calc.rem(i, 3) * 165
    let y = 526 + calc.quo(i, 3) * 34
    box(x, y, x + 150, y + 28, io.at(i), px: 17, fill: white)
  }
  box(610, 520, 1010, 570, [High Speed SerDesLanes], px: 21, fill: green)
  box(620, 576, 805, 598, [Hyperlink x4], px: 17, fill: white)
  box(820, 576, 1000, 598, [1 GbE x8], px: 17, fill: white)
  // 双向箭头
  arr(270, 430, 270, 468, lw: 0.9, scale: 0.32, both: true)
  arr(810, 500, 810, 518, lw: 0.9, scale: 0.32, both: true)
})
