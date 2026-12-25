// 图 2.49 简单的数据流网络（圆节点与方框进程）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 123 / 259, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(259, 123, wcm: 14)
  bg()
  let c = rgb("#2b4fa8")
  // 上方自环
  circ(140, 26, 16, fill: white, stroke: c, lw: 0.9)
  pl(((124, 36), (70, 74), (112, 78)), stroke: c, lw: 0.8)
  arr(108, 78, 114, 78, col: c, lw: 0.8, scale: 0.3)
  pl(((156, 36), (200, 74), (166, 78)), stroke: c, lw: 0.8)
  arr(170, 78, 164, 78, col: c, lw: 0.8, scale: 0.3)
  // 下方链
  circ(36, 96, 17, fill: white, stroke: c, lw: 0.9)
  rect(112, 76, 166, 116, fill: white, stroke: c, lw: 0.9)
  circ(222, 96, 17, fill: white, stroke: c, lw: 0.9)
  arr(53, 96, 110, 96, col: c, lw: 0.8, scale: 0.3)
  arr(168, 96, 203, 96, col: c, lw: 0.8, scale: 0.3)
})
