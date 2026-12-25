// 图 3.31 big.LITTLE 系统：Cortex-A15/A7 与 CCI-400 一致性互连
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 320 / 542, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(542, 320, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let blue = rgb("#cfe2f3")
  let green = rgb("#d5e8d4")
  // 顶部中断控制
  rect(52, 12, 480, 48, fill: green, stroke: ink, lw: 0.9)
  txt(266, 30, [Interrupt control], px: 22)
  // 两个集群框
  rect(30, 64, 278, 228, fill: pink, stroke: ink, lw: 0.9)
  txt(154, 94, [Cortex-A15], px: 22)
  rect(46, 110, 150, 164, fill: white, stroke: ink, lw: 0.8)
  txt(98, 137, [Core], px: 19)
  rect(160, 110, 264, 164, fill: white, stroke: ink, lw: 0.8)
  txt(212, 137, [Core], px: 19)
  rect(48, 180, 262, 218, fill: blue, stroke: ink, lw: 0.8)
  txt(155, 199, [L1 Cache], px: 20)
  rect(292, 64, 540, 228, fill: pink, stroke: ink, lw: 0.9)
  txt(416, 94, [Cortex-A7], px: 22)
  rect(308, 110, 412, 164, fill: white, stroke: ink, lw: 0.8)
  txt(360, 137, [Core], px: 19)
  rect(422, 110, 526, 164, fill: white, stroke: ink, lw: 0.8)
  txt(474, 137, [Core], px: 19)
  rect(310, 180, 524, 218, fill: blue, stroke: ink, lw: 0.8)
  txt(417, 199, [L1 Cache], px: 20)
  // 底部互连
  rect(52, 260, 480, 306, fill: green, stroke: ink, lw: 0.9)
  txt(266, 283, [CCI-400  Coherent  Interconnect], px: 22)
  // 上下双向箭头
  arr(266, 48, 266, 62, lw: 0.9, scale: 0.32, both: true)
  arr(155, 228, 155, 258, lw: 0.9, scale: 0.32, both: true)
  arr(417, 228, 417, 258, lw: 0.9, scale: 0.32, both: true)
})
