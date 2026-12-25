// 图 8.3 指令寄存器、寄存器组与 ALU 的固定型故障（stuck-at-0）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 283 / 680, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(680, 283, wcm: 14)
  bg()
  // 顶部两个框
  box(20, 24, 260, 70, [Instruction register], px: 24)
  // 寄存器组（带立体顶面）
  pl(((410, 24), (620, 24), (636, 8), (426, 8)), close: true, fill: white, stroke: ink, lw: 0.9)
  rect(410, 24, 620, 66, fill: white, stroke: ink, lw: 0.9)
  txt(515, 45, [register bank], px: 24)
  // ALU 梯形
  pl(((180, 108), (390, 108), (355, 190), (215, 190)), close: true, fill: white, stroke: ink, lw: 0.9)
  txt(285, 150, [ALU], px: 24)
  // 蓝色箭头
  arr(155, 70, 245, 106, col: blue, lw: 1.0, scale: 0.35)
  arr(505, 66, 390, 106, col: blue, lw: 1.0, scale: 0.35)
  arr(285, 190, 285, 258, col: blue, lw: 1.0, scale: 0.35)
  // stuck-at-0? 红色虚线
  arr(470, 92, 390, 112, col: red, lw: 0.9, scale: 0.3, dash: (4pt, 2pt))
  txt(475, 106, [stuck-at-0?], px: 19, fill: red, style: "italic")
})
