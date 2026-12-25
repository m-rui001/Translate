// 图 3.27 双处理器与共享总线/系统存储器
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 387 / 897, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(897, 387, wcm: 14)
  bg()
  let pink = rgb("#f8c8c8")
  let blue = rgb("#cfe2f3")
  let green = rgb("#dff0d8")
  // 两个处理器框
  rect(20, 12, 425, 270, fill: pink, stroke: ink, lw: 0.9)
  txt(222, 44, [Processor 0], px: 22)
  rect(472, 12, 877, 270, fill: pink, stroke: ink, lw: 0.9)
  txt(674, 44, [Processor 1], px: 22)
  // 四个核
  for (x0, y0, x1, y1, lab) in (
    (55, 65, 205, 115, "Core 0"), (225, 65, 375, 115, "Core 1"),
    (508, 65, 658, 115, "Core 2"), (678, 65, 828, 115, "Core 3"),
  ) {
    rect(x0, y0, x1, y1, fill: rgb("#fdf3c8"), stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 20)
  }
  // CPU 小框
  for (x0, y0, x1, y1, lab) in (
    (85, 125, 175, 165, "CPU"), (255, 125, 345, 165, "CPU"),
    (538, 125, 628, 165, "CPU"), (708, 125, 798, 165, "CPU"),
  ) {
    rect(x0, y0, x1, y1, fill: rgb("#fdf3c8"), stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 19)
  }
  // L1 / L2
  for (x0, y0, x1, y1) in ((55, 178, 205, 212), (225, 178, 375, 212), (508, 178, 658, 212), (678, 178, 828, 212)) {
    rect(x0, y0, x1, y1, fill: blue, stroke: ink, lw: 0.8)
    txt((x0 + x1) / 2, (y0 + y1) / 2, [L1 Cache], px: 19)
  }
  rect(55, 228, 375, 264, fill: blue, stroke: ink, lw: 0.8)
  txt(215, 246, [L2 Cache], px: 20)
  rect(508, 228, 828, 264, fill: blue, stroke: ink, lw: 0.8)
  txt(668, 246, [L2 Cache], px: 20)
  // 系统总线与系统存储器
  rect(305, 326, 447, 358, fill: blue, stroke: ink, lw: 0.8)
  txt(376, 342, [system bus], px: 19)
  rect(505, 326, 655, 358, fill: blue, stroke: ink, lw: 0.8)
  txt(580, 342, [system memory], px: 19)
  arr(376, 264, 376, 324, lw: 0.9, scale: 0.35)
  arr(447, 342, 503, 342, lw: 0.9, scale: 0.35)
  arr(828, 342, 655, 342, lw: 0.9, scale: 0.35)
  pl(((376, 326), (376, 300), (828, 300), (828, 266)), lw: 0.8)
})
