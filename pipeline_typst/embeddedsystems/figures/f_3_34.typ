// 图 3.34 Tegra K1 体系结构（Cortex-A57/A53、Mali-T760 GPU、CCI-400）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 654 / 1025, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1025, 654, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let yl = rgb("#fdf3c8")
  let blue = rgb("#cfe2f3")
  let green = rgb("#d5e8d4")
  // 顶部横条
  box(175, 22, 575, 58, [CoreLink™ GIC-400 Interrupt Control], px: 20, fill: green)
  box(600, 22, 1020, 58, [IO Coherent Masters], px: 20, fill: green)
  // 左侧显示子系统
  box(32, 22, 145, 275, [2k-4k\nDisplay\nand\nVideo\nSub-\nSystem], px: 21, fill: pink)
  // 三个大块
  rect(175, 80, 370, 275, fill: pink, stroke: ink, lw: 0.9)
  txt(272, 108, [Cortex®-A57], px: 22)
  for (x, y) in ((188, 125), (278, 125)) {
    box(x, y, x + 80, y + 80, [Core], px: 19, fill: white)
  }
  box(182, 222, 362, 258, [L2 Cache], px: 20, fill: blue)
  rect(390, 80, 585, 275, fill: pink, stroke: ink, lw: 0.9)
  txt(487, 108, [Cortex®-A53], px: 22)
  for (x, y) in ((402, 120), (492, 120), (402, 172), (492, 172)) {
    box(x, y, x + 80, y + 40, [Core], px: 18, fill: white)
  }
  box(396, 222, 578, 258, [L2 Cache], px: 20, fill: blue)
  rect(605, 80, 925, 275, fill: pink, stroke: ink, lw: 0.9)
  txt(765, 104, [Mali™-T760 GPU], px: 22)
  for i in range(3) {
    box(620 + i * 100, 116, 705 + i * 100, 154, [Shader], px: 17, fill: yl)
    box(620 + i * 100, 166, 705 + i * 100, 204, [Shader], px: 17, fill: yl)
  }
  box(615, 222, 915, 258, [L2 Cache], px: 20, fill: blue)
  // 中间桥接块
  let bridge(x, y, lab) = box(x, y, x + 95, y + 38, lab, px: 18, fill: yl)
  bridge(25, 305, [MMU-400])
  bridge(190, 305, [ADB-400])
  bridge(405, 305, [ADB-400])
  bridge(600, 305, [ADB-400])
  bridge(740, 305, [ADB-400])
  bridge(605, 350, [MMU-400])
  bridge(750, 350, [MMU-400])
  bridge(895, 350, [MMU-400])
  // 互连与底部
  box(135, 408, 1000, 448, [CoreLink™ CCI-400 Cache  Coherent Interconnect], px: 21, fill: green)
  box(20, 475, 555, 515, [TZC-400], px: 21, fill: green)
  box(20, 530, 555, 570, [DMC], px: 21, fill: green)
  box(575, 475, 1000, 640, [To peripheral devices], px: 23, fill: green)
  box(20, 600, 245, 635, [DDR/LPDDR], px: 19, fill: green)
  box(400, 600, 630, 635, [DDR/LPDDR], px: 19, fill: green)
  // 连接箭头
  for x in (85, 272, 487, 650, 815, 945) {
    arr(x, 275, x, 303, lw: 0.8, scale: 0.28)
  }
  arr(85, 343, 85, 404, lw: 0.8, scale: 0.28)
  arr(272, 343, 272, 404, lw: 0.8, scale: 0.28)
  arr(487, 343, 487, 404, lw: 0.8, scale: 0.28)
  arr(647, 388, 647, 404, lw: 0.8, scale: 0.28)
  arr(794, 388, 794, 404, lw: 0.8, scale: 0.28)
  arr(930, 388, 930, 404, lw: 0.8, scale: 0.28)
  // 顶部到互连的 IO 线
  pl(((930, 58), (930, 350)), lw: 0.8)
  // 互连向下
  for x in (230, 360, 800) {
    arr(x, 448, x, 473, lw: 0.8, scale: 0.28)
  }
  arr(230, 515, 230, 528, lw: 0.8, scale: 0.28)
  arr(130, 570, 130, 598, lw: 0.8, scale: 0.28)
  arr(500, 570, 500, 598, lw: 0.8, scale: 0.28)
})
