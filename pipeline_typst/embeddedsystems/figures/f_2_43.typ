// 图 2.43 一个源节点 A 到三个目标节点 B1/B2/B3 的数据流
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 262 / 440, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(440, 262, wcm: 14)
  bg()
  circ(78, 146, 38, fill: white, lw: 0.9)
  txt(78, 146, [A], px: 26)
  circ(340, 44, 30, fill: white, lw: 0.9)
  txt(340, 44, [B1], px: 22)
  circ(360, 138, 30, fill: white, lw: 0.9)
  txt(360, 138, [B2], px: 22)
  circ(340, 222, 30, fill: white, lw: 0.9)
  txt(340, 222, [B3], px: 22)
  // 输入箭头
  arr(0, 146, 40, 146, lw: 0.9, scale: 0.35)
  txt(8, 128, [1], px: 21)
  // 三条输出边，权重均为 1
  arr(116, 146, 310, 50, lw: 0.9, scale: 0.35)
  txt(160, 108, [1], px: 21)
  arr(116, 146, 330, 138, lw: 0.9, scale: 0.35)
  txt(205, 124, [1], px: 21)
  arr(116, 146, 310, 216, lw: 0.9, scale: 0.35)
  txt(165, 190, [1], px: 21)
})
