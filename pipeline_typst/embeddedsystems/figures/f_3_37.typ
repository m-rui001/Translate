// 图 3.37 神经网络加速器体系结构（片上/片外、DRAM、脉动阵列与归一化）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 842 / 1025, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1025, 842, wcm: 14)
  bg()
  let green = rgb("#d5e8d4")
  let yl = rgb("#fdf3c8")
  let blue = rgb("#dbe8f7")
  let pink = rgb("#f8c8c8")
  // 左侧说明框
  box(20, 16, 250, 50, [Off-Chip I/O], px: 16, fill: green)
  box(20, 60, 250, 94, [Computation], px: 16, fill: yl)
  box(560, 16, 700, 50, [Data Buffer], px: 16, fill: blue)
  box(560, 60, 700, 94, [Control], px: 16, fill: pink)
  // 左侧 PCIe 与 Host
  rect(20, 110, 60, 560, fill: green, stroke: ink, lw: 0.8)
  txt(40, 335, [PCIe Interface], px: 18, angle: 90deg)
  rect(76, 110, 130, 560, fill: green, stroke: ink, lw: 0.8)
  txt(103, 335, [Host Interface], px: 18, angle: 90deg)
  // 上半：DRAM / Memory interfaces / Weight FIFO
  box(200, 110, 360, 160, [DRAM\nmemory], px: 18, fill: green)
  box(200, 200, 360, 250, [Memory\ninterfaces], px: 17, fill: green)
  box(430, 170, 700, 216, [Weight FIFO\n(Weight Fetcher)], px: 17, fill: blue)
  // 中间计算块
  rect(200, 310, 360, 470, fill: blue, stroke: ink, lw: 0.8)
  txt(280, 360, [Unified Buffer], px: 17)
  txt(280, 388, [(Local Activation], px: 16)
  txt(280, 412, [Storage)], px: 16)
  box(430, 310, 700, 470, [Matrix Multiply\nUnit\n(256x256x8b\nMACs per cycle)], px: 17, fill: yl)
  box(200, 510, 360, 570, [Systolic\nData Setup], px: 17, fill: yl)
  box(430, 510, 700, 570, [Accumulators], px: 18, fill: blue)
  box(700, 590, 960, 640, [Activation], px: 18, fill: yl)
  box(700, 690, 960, 750, [Normalize/Pool], px: 18, fill: yl)
  // Control 小框
  box(180, 260, 320, 300, [Control], px: 16, fill: pink)
  box(360, 260, 520, 300, [Control], px: 16, fill: pink)
  box(200, 600, 360, 640, [Control], px: 16, fill: pink)
  box(660, 660, 699, 710, [Control], px: 15, fill: pink)
  // 底部 interconnect
  box(200, 770, 560, 820, [Interconnect], px: 18, fill: green)
  // 连接线
  arr(360, 135, 428, 185, lw: 0.8, scale: 0.28)
  arr(280, 160, 280, 198, lw: 0.8, scale: 0.28)
  arr(280, 250, 280, 308, lw: 0.8, scale: 0.28)
  arr(430, 193, 360, 250, lw: 0.8, scale: 0.28)
  arr(360, 390, 428, 390, lw: 0.8, scale: 0.28)
  arr(280, 470, 280, 508, lw: 0.8, scale: 0.28)
  arr(430, 540, 360, 540, lw: 0.8, scale: 0.28)
  arr(565, 570, 565, 588, lw: 0.8, scale: 0.28)
  pl(((565, 590), (700, 615)), lw: 0.8)
  arr(698, 614, 704, 616, lw: 0.8, scale: 0.28)
  arr(830, 640, 830, 688, lw: 0.8, scale: 0.28)
  arr(700, 720, 560, 790, lw: 0.8, scale: 0.28)
  // 主机接口连接
  pl(((130, 330), (178, 330)), lw: 0.8)
  pl(((130, 540), (200, 540)), lw: 0.8)
  // 顶部文字
  txt(850, 100, $(256 times 256 times 8b)$, px: 16)
  txt(850, 140, [MACs per cycle], px: 16)
})
