// 图 4.1 系统设计流程与设计知识库（应用知识、软硬件协同设计）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 308 / 886, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(886, 308, wcm: 14)
  bg()
  // 左侧竖条
  rect(4, 16, 34, 240, fill: white, stroke: ink, lw: 0.8, radius: 0.2cm)
  txt(19, 128, [application knowledge], px: 17, angle: -90deg)
  // 三个候选框
  box(52, 20, 210, 52, [specification], px: 17)
  rect(52, 72, 210, 104, fill: white, stroke: red, lw: 1.2)
  txt(131, 88, [HW-components], px: 17)
  box(52, 118, 210, 154, [system software\n(RTOS, ...)], px: 15)
  // 右侧设计库与阶段
  box(290, 14, 510, 44, [design repository], px: 18)
  box(556, 14, 630, 44, [design], px: 17)
  box(560, 84, 614, 114, [test], px: 17)
  box(278, 82, 510, 112, [application\nmapping], px: 16)
  box(278, 122, 510, 150, [optimization], px: 16)
  box(278, 180, 510, 250, [evaluation & validation], px: 16)
  // 连线
  arr(210, 36, 288, 30, lw: 0.8, scale: 0.3)
  arr(210, 88, 276, 96, lw: 0.8, scale: 0.3)
  arr(210, 136, 276, 136, lw: 0.8, scale: 0.3)
  arr(300, 44, 300, 80, lw: 0.8, scale: 0.3)
  arr(460, 44, 460, 80, lw: 0.8, scale: 0.3)
  arr(510, 44, 560, 82, lw: 0.8, scale: 0.3)
  arr(510, 30, 554, 30, lw: 0.8, scale: 0.3)
  arr(300, 112, 300, 120, lw: 0.8, scale: 0.3)
  arr(460, 112, 460, 120, lw: 0.8, scale: 0.3)
  arr(300, 150, 300, 178, lw: 0.8, scale: 0.3)
  arr(460, 150, 460, 178, lw: 0.8, scale: 0.3)
  arr(510, 130, 558, 108, lw: 0.8, scale: 0.3)
})
