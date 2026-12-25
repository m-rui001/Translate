// 图 5.11 存储层次访问的控制流图（start/main/L1–L6/exit）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 355 / 629, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(629, 355, wcm: 12)
  bg()
  // 节点框
  box(40, 22, 100, 54, [start], px: 19)
  box(170, 22, 240, 54, [main], px: 19)
  box(30, 92, 100, 124, [L2], px: 19)
  box(130, 92, 200, 124, [L1], px: 19)
  box(240, 92, 310, 124, [L3], px: 19)
  box(230, 162, 300, 194, [L4], px: 19)
  box(400, 140, 470, 172, [L5], px: 19)
  box(250, 222, 320, 254, [L6], px: 19)
  box(30, 222, 100, 254, [exit], px: 19)
  // 边与条件标注
  let edge(x1, y1, x2, y2, lab, lx, ly) = {
    arr(x1, y1, x2, y2, lw: 0.8, scale: 0.3)
    if lab != "" { txt(lx, ly, lab, px: 17, style: "italic") }
  }
  edge(70, 54, 70, 90, "", 0, 0)
  edge(100, 38, 168, 38, [x0], 130, 30)
  edge(205, 54, 205, 30, [x2], 220, 42)
  edge(70, 76, 70, 90, "", 0, 0)
  edge(70, 124, 70, 150, [x3], 80, 140)
  edge(100, 108, 128, 108, [x7], 114, 98)
  edge(100, 124, 130, 140, [x8], 100, 150)
  edge(200, 108, 238, 108, [x9], 220, 98)
  edge(310, 108, 270, 96, [x10], 305, 70)
  edge(270, 124, 260, 160, [x11], 290, 146)
  edge(310, 108, 400, 140, [x11], 360, 100)
  edge(255, 194, 250, 220, [x14], 235, 208)
  edge(300, 194, 400, 172, [x16], 360, 180)
  edge(270, 254, 330, 254, [x18], 310, 266)
  edge(320, 254, 400, 190, [x8], 380, 228)
  edge(250, 238, 100, 238, [x1], 180, 246)
  edge(100, 238, 300, 238, [x3], 200, 208)
  edge(30, 238, 30, 130, [x20], 12, 180)
  edge(70, 124, 100, 222, [x20], 80, 176)
  edge(130, 124, 70, 222, [x8], 90, 190)
  edge(200, 124, 250, 222, [x19], 180, 186)
})
