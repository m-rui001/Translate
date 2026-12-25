// 图 2.32 Block B 与 System S 之间的通信映射（二，含 C 节点）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 345 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 345, wcm: 14)
  bg()
  rect(8, 10, 420, 106, fill: white, stroke: ink, lw: 0.8)
  txt(24, 32, [Block B], px: 18, anchor: "west")
  rect(55, 42, 135, 68, fill: white, stroke: ink, lw: 0.7)
  txt(95, 55, [B1], px: 16)
  rect(235, 42, 315, 68, fill: white, stroke: ink, lw: 0.7)
  txt(275, 55, [B2], px: 16)
  arr(135, 55, 233, 55, lw: 0.7, scale: 0.3)
  txt(184, 44, [C2], px: 15)
  arr(95, 68, 95, 96, lw: 0.7, scale: 0.3)
  txt(110, 84, [C3], px: 15)
  arr(315, 55, 390, 55, lw: 0.7, scale: 0.3)
  txt(350, 44, [C4], px: 15)

  rect(122, 132, 605, 330, fill: white, stroke: ink, lw: 0.8)
  txt(140, 154, [System S], px: 18, anchor: "west")
  rect(200, 168, 278, 194, fill: white, stroke: ink, lw: 0.7)
  txt(239, 181, [B], px: 16)
  rect(420, 168, 498, 194, fill: white, stroke: ink, lw: 0.7)
  txt(459, 181, [A], px: 16)
  arr(278, 181, 418, 181, lw: 0.7, scale: 0.3)
  txt(348, 168, [C'], px: 15)
  // C 节点在下方
  rect(420, 262, 498, 288, fill: white, stroke: ink, lw: 0.7)
  txt(459, 275, [C], px: 16)
  arr(239, 194, 239, 240, lw: 0.7, scale: 0.3)
  pl(((239, 240), (420, 275)), lw: 0.7)
  arr(416, 274, 422, 275, lw: 0.7, scale: 0.3)
})
