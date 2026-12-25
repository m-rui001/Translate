// 图 2.33 System S 内部的三节点通信结构
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 166 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 166, wcm: 14)
  bg()
  rect(8, 8, 444, 158, fill: white, stroke: ink, lw: 0.8)
  txt(24, 32, [System S], px: 20, anchor: "west")
  rect(62, 42, 148, 72, fill: white, stroke: ink, lw: 0.7)
  txt(105, 57, [B], px: 18)
  rect(255, 42, 340, 72, fill: white, stroke: ink, lw: 0.7)
  txt(297, 57, [A], px: 18)
  rect(255, 102, 340, 132, fill: white, stroke: ink, lw: 0.7)
  txt(297, 117, [C], px: 18)
  // B -> A 与 B -> C
  arr(148, 57, 253, 57, lw: 0.8, scale: 0.35)
  txt(200, 44, [C'], px: 17)
  pl(((105, 72), (105, 90), (255, 117)), lw: 0.8)
  arr(251, 116, 257, 117, lw: 0.8, scale: 0.35)
  // A -> C 双向
  arr(297, 72, 297, 100, lw: 0.8, scale: 0.35)
})
