// 图 3.20 已用指令表与指令地址缓冲（缓存/存储器组织）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 351 / 753, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(753, 351, wcm: 14)
  bg()
  // 指令地址与缓冲
  txt(20, 64, [Instruction address], px: 21)
  arr(205, 66, 262, 66, lw: 0.9, scale: 0.35)
  rect(264, 36, 360, 94, fill: rgb("#dbe8f7"), stroke: ink, lw: 0.9)
  // 左侧凹口
  pl(((264, 52), (280, 65), (264, 78)), lw: 0.9)
  // 指针虚线
  pl(((360, 62), (570, 62)), lw: 0.8, dash: (4pt, 3pt))
  arr(572, 62, 590, 62, lw: 0.8, scale: 0.3)
  txt(470, 82, [Pointers to instructions], px: 20)
  // 向下小箭头与 32 bits
  arr(312, 94, 312, 164, lw: 0.8, scale: 0.3)
  txt(340, 132, [<< 32 bits], px: 20)
  // 已用指令表
  rect(200, 168, 500, 246, fill: rgb("#cfe2f3"), stroke: ink, lw: 0.9)
  txt(350, 207, [Table of used instructions], px: 22)
  pl(((500, 216), (620, 216)), lw: 0.8, dash: (4pt, 3pt))
  arr(622, 216, 636, 216, lw: 0.8, scale: 0.3)
  txt(570, 236, [Few entries], px: 20)
  // 32 bits 到 µP
  arr(350, 246, 350, 290, lw: 0.8, scale: 0.3)
  txt(390, 272, [32 bits], px: 20)
  rect(200, 294, 500, 334, fill: rgb("#fdf3c8"), stroke: ink, lw: 0.9)
  txt(350, 314, [µP], px: 22)
})
