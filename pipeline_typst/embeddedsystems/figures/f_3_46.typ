// 图 3.46 每 64 位访问能耗：暂存器与不同类型缓存的比较
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 287 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 287, wcm: 12)
  bg()
  // 坐标轴
  arr(60, 230, 500, 230, lw: 0.9, scale: 0.35)
  arr(60, 230, 60, 30, lw: 0.9, scale: 0.3)
  txt(170, 16, [Energy per 64bit access[nJ]], px: 20)
  txt(405, 252, [Size], px: 20)
  // 纵轴刻度
  for (y, lab) in ((206, "1"), (164, "3"), (122, "5"), (80, "7")) {
    txt(42, y, lab, px: 16)
  }
  // 横轴刻度
  for (x, lab) in ((90, "256"), (160, "1024"), (230, "4096"), (300, "16384")) {
    txt(x, 250, lab, px: 15)
  }
  // scratch pad 红线（低平缓）
  pl(((70, 206), (160, 194), (240, 182), (330, 166), (420, 146), (470, 132)), stroke: red, lw: 1.1)
  // 2-way set associative 蓝色虚线
  pl(((70, 166), (170, 150), (250, 130), (330, 104), (410, 74), (470, 54)), stroke: rgb("#2b6fa8"), lw: 1.0, dash: (5pt, 3pt))
  // 直接映射/另一条灰点线
  pl(((70, 142), (170, 128), (250, 112), (330, 90), (410, 64), (470, 42)), stroke: rgb("#777777"), lw: 0.9, dash: (2pt, 2pt))
  // 标注
  txt(470, 202, [4GB address space], px: 16, anchor: "west")
  txt(470, 180, [1MB address space], px: 16, anchor: "west")
  txt(470, 158, [0.5µ SRAM], px: 16, anchor: "west")
  txt(400, 154, [Caches, 2 way\nset associative], px: 16)
  txt(410, 126, [scratch pad], px: 16)
})
