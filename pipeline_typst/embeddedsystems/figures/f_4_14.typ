// 图 4.14 实时操作系统软件栈（应用、系统库、内核功能与硬件）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 563 / 889, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(889, 563, wcm: 14)
  bg()
  let bl = rgb("#dbe8f7")
  let yl = rgb("#fdf3c8")
  // 顶部应用与系统库
  box(170, 10, 760, 50, [Applications], px: 22, fill: bl)
  box(170, 60, 760, 100, [System Libraries (e.g. libc)], px: 20, fill: bl)
  // 左侧内核模块/设备驱动
  box(20, 110, 150, 470, [Kernel\nModules\n\nDevice\nDrivers], px: 21, fill: yl)
  // 内核大框
  rect(170, 110, 840, 470, fill: rgb("#f4f4f4"), stroke: ink, lw: 0.9)
  box(190, 124, 820, 164, [System Call Interface], px: 21, fill: bl)
  // I/O Related 与 Process Related
  rect(230, 180, 500, 400, fill: white, stroke: ink, lw: 0.8)
  txt(365, 202, [I/O Related], px: 20)
  box(260, 220, 470, 254, [File Systems], px: 19, fill: bl)
  box(260, 264, 470, 298, [Networking], px: 19, fill: bl)
  box(260, 308, 470, 342, [Device Support], px: 19, fill: bl)
  rect(520, 180, 800, 400, fill: white, stroke: ink, lw: 0.8)
  txt(660, 202, [Process Related], px: 20)
  box(550, 220, 770, 254, [Scheduler], px: 19, fill: bl)
  box(550, 264, 770, 298, [Memory Mgmt.], px: 19, fill: bl)
  box(550, 308, 770, 342, [IPC], px: 19, fill: bl)
  // 体系结构相关代码与硬件
  box(190, 410, 820, 452, [Architecture-Dependent Code], px: 21, fill: bl)
  box(170, 490, 840, 540, [Hardware], px: 22, fill: bl)
  // 连接线
  arr(465, 100, 465, 122, lw: 0.8, scale: 0.3)
  arr(365, 164, 365, 178, lw: 0.8, scale: 0.3)
  arr(660, 164, 660, 178, lw: 0.8, scale: 0.3)
  arr(365, 400, 365, 408, lw: 0.8, scale: 0.3)
  arr(660, 400, 660, 408, lw: 0.8, scale: 0.3)
  arr(505, 452, 505, 488, lw: 0.8, scale: 0.3)
  ln(85, 470, 85, 490, lw: 0.8)
  pl(((85, 490), (170, 490)), lw: 0.8)
})
