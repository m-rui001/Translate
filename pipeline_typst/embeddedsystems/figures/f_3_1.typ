// 图 3.1 嵌入式系统设计流程与设计知识库
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 307 / 886, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(886, 307, wcm: 14)
  bg()
  // 左侧竖条：application knowledge
  rect(4, 20, 34, 236, fill: white, stroke: ink, lw: 0.8, radius: 0.2cm)
  txt(19, 128, [application knowledge], px: 17, angle: -90deg)
  // 左侧三个候选框
  box(52, 22, 200, 52, [specification], px: 17)
  rect(52, 72, 200, 102, fill: white, stroke: red, lw: 1.2)
  txt(126, 87, [HW-components], px: 17)
  box(52, 118, 200, 152, [system software\n(RTOS, ...)], px: 15)
  // 上方 design repository
  box(248, 14, 500, 44, [design repository], px: 18)
  box(544, 14, 620, 44, [design], px: 17)
  box(548, 80, 602, 110, [test], px: 17)
  // 下方三个框
  box(236, 82, 470, 112, [application\nmapping], px: 16)
  box(236, 122, 470, 150, [optimization], px: 16)
  box(236, 180, 470, 250, [evaluation & validation], px: 16)
  // 连线与箭头
  arr(200, 37, 246, 30, lw: 0.8, scale: 0.3)
  arr(200, 87, 234, 96, lw: 0.8, scale: 0.3)
  arr(200, 135, 234, 135, lw: 0.8, scale: 0.3)
  // repository 下行到各阶段
  arr(270, 44, 270, 80, lw: 0.8, scale: 0.3)
  arr(430, 44, 430, 80, lw: 0.8, scale: 0.3)
  arr(470, 44, 548, 80, lw: 0.8, scale: 0.3)
  arr(500, 30, 542, 30, lw: 0.8, scale: 0.3)
  // 各阶段间箭头
  arr(260, 112, 260, 120, lw: 0.8, scale: 0.3)
  arr(430, 112, 430, 120, lw: 0.8, scale: 0.3)
  arr(260, 150, 260, 178, lw: 0.8, scale: 0.3)
  arr(430, 150, 430, 178, lw: 0.8, scale: 0.3)
  arr(470, 130, 548, 105, lw: 0.8, scale: 0.3)
  arr(470, 215, 560, 112, lw: 0.7, scale: 0.25)
})
